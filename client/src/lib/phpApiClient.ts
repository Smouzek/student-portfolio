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

export const goApiClient = new GoApiClient();

// Для обратной совместимости
export const phpApiClient = goApiClient;