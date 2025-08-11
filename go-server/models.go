
package main

import (
	"time"
)

type User struct {
	ID               int       `json:"id"`
	FirstName        string    `json:"firstname"`
	LastName         string    `json:"lastname"`
	Email            string    `json:"email"`
	Phone            string    `json:"phone"`
	RegistrationDate time.Time `json:"registrationdate"`
}

type Achievement struct {
	ID          int    `json:"id"`
	Title       string `json:"title"`
	Description string `json:"description"`
	Category    string `json:"category"`
	LevelID     int    `json:"levelid"`
	TypeID      int    `json:"typeid"`
	LevelName   string `json:"level_name"`
	TypeName    string `json:"type_name"`
}

type UserAchievement struct {
	ID            int       `json:"id"`
	UserID        int       `json:"userid"`
	AchievementID int       `json:"achievementid"`
	DateEarned    time.Time `json:"dateearned"`
	Points        int       `json:"points"`
	Status        string    `json:"status"`
	Description   string    `json:"description"`
	DocumentPath  string    `json:"documentpath"`
	Title         string    `json:"title"`
	Category      string    `json:"category"`
	LevelName     string    `json:"level_name"`
	TypeName      string    `json:"type_name"`
}

type Level struct {
	ID   int    `json:"id"`
	Name string `json:"name"`
}

type TypeOfAchievement struct {
	ID   int    `json:"id"`
	Name string `json:"name"`
}

type Activity struct {
	ID   int    `json:"id"`
	Name string `json:"name"`
}

type Course struct {
	ID   int    `json:"id"`
	Name string `json:"name"`
}

type Competency struct {
	ID   int    `json:"id"`
	Name string `json:"name"`
}

type Project struct {
	ID   int    `json:"id"`
	Name string `json:"name"`
}

type KPI struct {
	ID                     int       `json:"id"`
	UserID                 int       `json:"userid"`
	AcademicAchievements   int       `json:"academicachievements"`
	ScientificAchievements int       `json:"scientificachievements"`
	SportsAchievements     int       `json:"sportsachievements"`
	CulturalAchievements   int       `json:"culturalachievements"`
	TotalPoints            int       `json:"totalpoints"`
	LastUpdated            time.Time `json:"lastupdated"`
}
