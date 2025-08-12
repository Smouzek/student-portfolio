// Клиент для работы с Go API системы ИрГУПС
const GO_API_BASE_URL = "http://localhost:5001";

export class GoApiClient {
  private baseUrl: string;

  constructor(baseUrl: string = GO_API_BASE_URL) {
    this.baseUrl = baseUrl;
  }

  private async request<T>(
    endpoint: string,
    options: RequestInit = {},
  ): Promise<T> {
    const url = `${this.baseUrl}${endpoint}`;

    const defaultOptions: RequestInit = {
      headers: {
        "Content-Type": "application/json",
        ...options.headers,
      },
      ...options,
    };

    try {
      const response = await fetch(url, defaultOptions);

      if (!response.ok) {
        throw new Error(`HTTP error! status: ${response.status}`);
      }

      return await response.json();
    } catch (error) {
      console.error("Go API request failed:", error);
      throw error;
    }
  }

  // Тестовый метод для проверки работы Go API
  async testConnection() {
    return this.request("/test");
  }

  }

export const goApiClient = new GoApiClient();ents`, {
      method: "POST",
      body: JSON.stringify(achievementData),
    });
  }

  async deleteUserAchievement(achievementId: number) {
    return this.request(`/achievements/${achievementId}`, {
      method: "DELETE",
    });
  }

  async getAllAchievements() {
    return this.request("/achievements");
  }

  // Методы для работы с справочниками
  async getLevels() {
    return this.request("/levels");
  }

  async getTypesOfAchievements() {
    return this.request("/types");
  }

  async getActivities() {
    return this.request("/activities");
  }

  async getCourses() {
    return this.request("/courses");
  }

  async getCompetencies() {
    return this.request("/competencies");
  }

  async getProjects() {
    return this.request("/projects");
  }

  // Методы для работы с KPI
  async getUserKPI(userId: number) {
    return this.request(`/users/${userId}/kpi`);
  }

  async updateUserKPI(userId: number, kpiData: any) {
    return this.request(`/users/${userId}/kpi`, {
      method: "PUT",
      body: JSON.stringify(kpiData),
    });
  }

  // Методы для работы с образовательными данными
  async getUserCourses(userId: number) {
    return this.request(`/users/${userId}/courses`);
  }

  async getAssessmentData(userId: number) {
    return this.request(`/users/${userId}/assessments`);
  }

  async getDiagnosticData(userId: number) {
    return this.request(`/users/${userId}/diagnostics`);
  }

  async getUserProjects(userId: number) {
    return this.request(`/users/${userId}/projects`);
  }

  async getParticipationData(userId: number) {
    return this.request(`/users/${userId}/participation`);
  }

  // Тестовый метод для проверки работы API
  async testConnection() {
    return this.request("/test.php");
  }
}

// Экспорт экземпляра клиента
export const goApiClient = new GoApiClient();

// Для обратной совместимости
export const phpApiClient = goApiClient;
