
package main

import (
	"net/http"
	"strconv"

	"github.com/gin-gonic/gin"
)

func RegisterRoutes(router *gin.Engine) {
	api := router.Group("/api")
	{
		// Пользователи
		api.GET("/users/:id", getUser)
		api.PUT("/users/:id", updateUser)

		// Достижения пользователей
		api.GET("/users/:id/achievements", getUserAchievements)
		api.POST("/users/:id/achievements", createUserAchievement)
		api.DELETE("/achievements/:id", deleteUserAchievement)

		// KPI пользователей
		api.GET("/users/:id/kpi", getUserKPI)
		api.PUT("/users/:id/kpi", updateUserKPI)

		// Справочники
		api.GET("/achievements", getAllAchievements)
		api.GET("/levels", getLevels)
		api.GET("/types", getTypesOfAchievements)
		api.GET("/activities", getActivities)
		api.GET("/courses", getCourses)
		api.GET("/competencies", getCompetencies)
		api.GET("/projects", getProjects)

		// Образовательные данные
		api.GET("/users/:id/courses", getUserCourses)
		api.GET("/users/:id/assessments", getAssessmentData)
		api.GET("/users/:id/diagnostics", getDiagnosticData)
		api.GET("/users/:id/projects", getUserProjects)
		api.GET("/users/:id/participation", getParticipationData)
	}

	// Тестовый маршрут
	router.GET("/test", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{"message": "Go server is working!"})
	})
}

func getUser(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	user, err := GetUserByID(id)
	if err != nil {
		c.JSON(http.StatusNotFound, gin.H{"error": "User not found"})
		return
	}

	c.JSON(http.StatusOK, user)
}

func updateUser(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	var userData User
	if err := c.ShouldBindJSON(&userData); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	updatedUser, err := UpdateUser(id, userData)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to update user"})
		return
	}

	c.JSON(http.StatusOK, updatedUser)
}

func getUserAchievements(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	achievements, err := GetUserAchievements(id)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get achievements"})
		return
	}

	c.JSON(http.StatusOK, achievements)
}

func createUserAchievement(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	var achievementData UserAchievement
	if err := c.ShouldBindJSON(&achievementData); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	achievementData.UserID = id
	createdAchievement, err := CreateUserAchievement(achievementData)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to create achievement"})
		return
	}

	c.JSON(http.StatusCreated, createdAchievement)
}

func deleteUserAchievement(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid achievement ID"})
		return
	}

	err = DeleteUserAchievement(id)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to delete achievement"})
		return
	}

	c.Status(http.StatusNoContent)
}

func getUserKPI(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	kpi, err := GetUserKPI(id)
	if err != nil {
		c.JSON(http.StatusOK, gin.H{})
		return
	}

	c.JSON(http.StatusOK, kpi)
}

func updateUserKPI(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	var kpiData KPI
	if err := c.ShouldBindJSON(&kpiData); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	updatedKPI, err := UpdateUserKPI(id, kpiData)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to update KPI"})
		return
	}

	c.JSON(http.StatusOK, updatedKPI)
}

func getAllAchievements(c *gin.Context) {
	achievements, err := GetAllAchievements()
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get achievements"})
		return
	}
	c.JSON(http.StatusOK, achievements)
}

func getLevels(c *gin.Context) {
	levels, err := GetLevels()
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get levels"})
		return
	}
	c.JSON(http.StatusOK, levels)
}

func getTypesOfAchievements(c *gin.Context) {
	types, err := GetTypesOfAchievements()
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get types"})
		return
	}
	c.JSON(http.StatusOK, types)
}

func getActivities(c *gin.Context) {
	activities, err := GetActivities()
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get activities"})
		return
	}
	c.JSON(http.StatusOK, activities)
}

func getCourses(c *gin.Context) {
	courses, err := GetCourses()
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get courses"})
		return
	}
	c.JSON(http.StatusOK, courses)
}

func getCompetencies(c *gin.Context) {
	competencies, err := GetCompetencies()
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get competencies"})
		return
	}
	c.JSON(http.StatusOK, competencies)
}

func getProjects(c *gin.Context) {
	projects, err := GetProjects()
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get projects"})
		return
	}
	c.JSON(http.StatusOK, projects)
}

func getUserCourses(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	courses, err := GetUserCourses(id)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get user courses"})
		return
	}
	c.JSON(http.StatusOK, courses)
}

func getAssessmentData(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	assessments, err := GetAssessmentData(id)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get assessment data"})
		return
	}
	c.JSON(http.StatusOK, assessments)
}

func getDiagnosticData(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	diagnostics, err := GetDiagnosticData(id)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get diagnostic data"})
		return
	}
	c.JSON(http.StatusOK, diagnostics)
}

func getUserProjects(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	projects, err := GetUserProjects(id)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get user projects"})
		return
	}
	c.JSON(http.StatusOK, projects)
}

func getParticipationData(c *gin.Context) {
	id, err := strconv.Atoi(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
		return
	}

	participation, err := GetParticipationData(id)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get participation data"})
		return
	}
	c.JSON(http.StatusOK, participation)
}
