
package main

import (
	"database/sql"
	"fmt"
	"time"
)

func GetUserByID(id int) (*User, error) {
	user := &User{}
	query := "SELECT id, firstname, lastname, email, phone, registrationdate FROM users WHERE id = $1"
	
	err := db.QueryRow(query, id).Scan(
		&user.ID,
		&user.FirstName,
		&user.LastName,
		&user.Email,
		&user.Phone,
		&user.RegistrationDate,
	)
	
	if err != nil {
		return nil, err
	}
	
	return user, nil
}

func UpdateUser(id int, userData User) (*User, error) {
	query := `UPDATE users SET 
		firstname = COALESCE(NULLIF($2, ''), firstname),
		lastname = COALESCE(NULLIF($3, ''), lastname),
		email = COALESCE(NULLIF($4, ''), email),
		phone = COALESCE(NULLIF($5, ''), phone)
		WHERE id = $1 
		RETURNING id, firstname, lastname, email, phone, registrationdate`
	
	user := &User{}
	err := db.QueryRow(query, id, userData.FirstName, userData.LastName, userData.Email, userData.Phone).Scan(
		&user.ID,
		&user.FirstName,
		&user.LastName,
		&user.Email,
		&user.Phone,
		&user.RegistrationDate,
	)
	
	if err != nil {
		return nil, err
	}
	
	return user, nil
}

func GetUserAchievements(userID int) ([]UserAchievement, error) {
	query := `
		SELECT ua.id, ua.userid, ua.achievementid, ua.dateearned, ua.points, ua.status, 
		       ua.description, ua.documentpath, a.title, a.category, 
		       l.name as level_name, t.name as type_name
		FROM userachievements ua
		JOIN achievements a ON ua.achievementid = a.id
		LEFT JOIN levels l ON a.levelid = l.id
		LEFT JOIN typesofachievements t ON a.typeid = t.id
		WHERE ua.userid = $1
		ORDER BY ua.dateearned DESC`
	
	rows, err := db.Query(query, userID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	var achievements []UserAchievement
	for rows.Next() {
		var ua UserAchievement
		err := rows.Scan(
			&ua.ID,
			&ua.UserID,
			&ua.AchievementID,
			&ua.DateEarned,
			&ua.Points,
			&ua.Status,
			&ua.Description,
			&ua.DocumentPath,
			&ua.Title,
			&ua.Category,
			&ua.LevelName,
			&ua.TypeName,
		)
		if err != nil {
			return nil, err
		}
		achievements = append(achievements, ua)
	}
	
	return achievements, nil
}

func CreateUserAchievement(ua UserAchievement) (*UserAchievement, error) {
	query := `
		INSERT INTO userachievements (userid, achievementid, dateearned, points, status, description, documentpath)
		VALUES ($1, $2, $3, $4, $5, $6, $7)
		RETURNING id, userid, achievementid, dateearned, points, status, description, documentpath`
	
	result := &UserAchievement{}
	err := db.QueryRow(query, 
		ua.UserID, 
		ua.AchievementID, 
		ua.DateEarned, 
		ua.Points, 
		ua.Status, 
		ua.Description, 
		ua.DocumentPath).Scan(
		&result.ID,
		&result.UserID,
		&result.AchievementID,
		&result.DateEarned,
		&result.Points,
		&result.Status,
		&result.Description,
		&result.DocumentPath,
	)
	
	if err != nil {
		return nil, err
	}
	
	return result, nil
}

func DeleteUserAchievement(id int) error {
	query := "DELETE FROM userachievements WHERE id = $1"
	_, err := db.Exec(query, id)
	return err
}

func GetAllAchievements() ([]Achievement, error) {
	query := `
		SELECT a.id, a.title, a.description, a.category, a.levelid, a.typeid,
		       l.name as level_name, t.name as type_name
		FROM achievements a
		LEFT JOIN levels l ON a.levelid = l.id
		LEFT JOIN typesofachievements t ON a.typeid = t.id
		ORDER BY a.title`
	
	rows, err := db.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	var achievements []Achievement
	for rows.Next() {
		var a Achievement
		err := rows.Scan(
			&a.ID,
			&a.Title,
			&a.Description,
			&a.Category,
			&a.LevelID,
			&a.TypeID,
			&a.LevelName,
			&a.TypeName,
		)
		if err != nil {
			return nil, err
		}
		achievements = append(achievements, a)
	}
	
	return achievements, nil
}

func GetLevels() ([]Level, error) {
	query := "SELECT id, name FROM levels ORDER BY id"
	return queryLevels(query)
}

func GetTypesOfAchievements() ([]TypeOfAchievement, error) {
	query := "SELECT id, name FROM typesofachievements ORDER BY id"
	return queryTypes(query)
}

func GetActivities() ([]Activity, error) {
	query := "SELECT id, name FROM activities ORDER BY name"
	return queryActivities(query)
}

func GetCourses() ([]Course, error) {
	query := "SELECT id, name FROM courses ORDER BY name"
	return queryCourses(query)
}

func GetCompetencies() ([]Competency, error) {
	query := "SELECT id, name FROM competencies ORDER BY name"
	return queryCompetencies(query)
}

func GetProjects() ([]Project, error) {
	query := "SELECT id, name FROM projects ORDER BY name"
	return queryProjects(query)
}

func GetUserKPI(userID int) (*KPI, error) {
	kpi := &KPI{}
	query := "SELECT id, userid, academicachievements, scientificachievements, sportsachievements, culturalachievements, totalpoints, lastupdated FROM kpi WHERE userid = $1"
	
	err := db.QueryRow(query, userID).Scan(
		&kpi.ID,
		&kpi.UserID,
		&kpi.AcademicAchievements,
		&kpi.ScientificAchievements,
		&kpi.SportsAchievements,
		&kpi.CulturalAchievements,
		&kpi.TotalPoints,
		&kpi.LastUpdated,
	)
	
	if err == sql.ErrNoRows {
		return nil, fmt.Errorf("KPI not found for user %d", userID)
	}
	
	if err != nil {
		return nil, err
	}
	
	return kpi, nil
}

func UpdateUserKPI(userID int, kpiData KPI) (*KPI, error) {
	// Проверяем, есть ли уже запись KPI для пользователя
	_, err := GetUserKPI(userID)
	
	var query string
	var result *KPI = &KPI{}
	
	if err != nil {
		// Создаем новую запись
		query = `
			INSERT INTO kpi (userid, academicachievements, scientificachievements, sportsachievements, culturalachievements, totalpoints, lastupdated)
			VALUES ($1, $2, $3, $4, $5, $6, NOW())
			RETURNING id, userid, academicachievements, scientificachievements, sportsachievements, culturalachievements, totalpoints, lastupdated`
		
		err = db.QueryRow(query,
			userID,
			kpiData.AcademicAchievements,
			kpiData.ScientificAchievements,
			kpiData.SportsAchievements,
			kpiData.CulturalAchievements,
			kpiData.TotalPoints).Scan(
			&result.ID,
			&result.UserID,
			&result.AcademicAchievements,
			&result.ScientificAchievements,
			&result.SportsAchievements,
			&result.CulturalAchievements,
			&result.TotalPoints,
			&result.LastUpdated,
		)
	} else {
		// Обновляем существующую запись
		query = `
			UPDATE kpi SET 
				academicachievements = $2, 
				scientificachievements = $3, 
				sportsachievements = $4, 
				culturalachievements = $5, 
				totalpoints = $6,
				lastupdated = NOW()
			WHERE userid = $1
			RETURNING id, userid, academicachievements, scientificachievements, sportsachievements, culturalachievements, totalpoints, lastupdated`
		
		err = db.QueryRow(query,
			userID,
			kpiData.AcademicAchievements,
			kpiData.ScientificAchievements,
			kpiData.SportsAchievements,
			kpiData.CulturalAchievements,
			kpiData.TotalPoints).Scan(
			&result.ID,
			&result.UserID,
			&result.AcademicAchievements,
			&result.ScientificAchievements,
			&result.SportsAchievements,
			&result.CulturalAchievements,
			&result.TotalPoints,
			&result.LastUpdated,
		)
	}
	
	if err != nil {
		return nil, err
	}
	
	return result, nil
}

// Функции для получения курсов пользователя и других данных
func GetUserCourses(userID int) ([]map[string]interface{}, error) {
	query := `
		SELECT c.id, c.name, uc.enrollmentdate, uc.completiondate, uc.grade
		FROM courses c
		INNER JOIN usercourses uc ON c.id = uc.courseid
		WHERE uc.userid = $1
		ORDER BY uc.enrollmentdate DESC`
	
	rows, err := db.Query(query, userID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	var courses []map[string]interface{}
	for rows.Next() {
		var course = make(map[string]interface{})
		var id int
		var name string
		var enrollmentDate, completionDate sql.NullTime
		var grade sql.NullString
		
		err := rows.Scan(&id, &name, &enrollmentDate, &completionDate, &grade)
		if err != nil {
			return nil, err
		}
		
		course["id"] = id
		course["name"] = name
		if enrollmentDate.Valid {
			course["enrollmentdate"] = enrollmentDate.Time
		}
		if completionDate.Valid {
			course["completiondate"] = completionDate.Time
		}
		if grade.Valid {
			course["grade"] = grade.String
		}
		
		courses = append(courses, course)
	}
	
	return courses, nil
}

func GetAssessmentData(userID int) ([]map[string]interface{}, error) {
	query := `
		SELECT ad.id, ad.userid, ad.assessmenttypeid, ad.courseid, ad.assessmentdate, ad.score,
		       at.name as assessment_type, c.name as course_name
		FROM assessmentdata ad
		LEFT JOIN assessmenttypes at ON ad.assessmenttypeid = at.id
		LEFT JOIN courses c ON ad.courseid = c.id
		WHERE ad.userid = $1
		ORDER BY ad.assessmentdate DESC`
	
	return queryGenericData(query, userID)
}

func GetDiagnosticData(userID int) ([]map[string]interface{}, error) {
	query := `
		SELECT dd.id, dd.userid, dd.toolid, dd.testdate, dd.result,
		       dt.name as tool_name
		FROM diagnosticdata dd
		LEFT JOIN diagnostictools dt ON dd.toolid = dt.id
		WHERE dd.userid = $1
		ORDER BY dd.testdate DESC`
	
	return queryGenericData(query, userID)
}

func GetUserProjects(userID int) ([]map[string]interface{}, error) {
	query := `
		SELECT p.id, p.name, up.participationdate, up.role, up.status
		FROM projects p
		INNER JOIN userprojects up ON p.id = up.projectid
		WHERE up.userid = $1
		ORDER BY up.participationdate DESC`
	
	return queryGenericData(query, userID)
}

func GetParticipationData(userID int) ([]map[string]interface{}, error) {
	query := `
		SELECT pd.id, pd.userid, pd.activityid, pd.participationdate,
		       a.name as activity_name
		FROM participationdata pd
		LEFT JOIN activities a ON pd.activityid = a.id
		WHERE pd.userid = $1
		ORDER BY pd.participationdate DESC`
	
	return queryGenericData(query, userID)
}

// Вспомогательные функции
func queryLevels(query string) ([]Level, error) {
	rows, err := db.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	var levels []Level
	for rows.Next() {
		var l Level
		err := rows.Scan(&l.ID, &l.Name)
		if err != nil {
			return nil, err
		}
		levels = append(levels, l)
	}
	
	return levels, nil
}

func queryTypes(query string) ([]TypeOfAchievement, error) {
	rows, err := db.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	var types []TypeOfAchievement
	for rows.Next() {
		var t TypeOfAchievement
		err := rows.Scan(&t.ID, &t.Name)
		if err != nil {
			return nil, err
		}
		types = append(types, t)
	}
	
	return types, nil
}

func queryActivities(query string) ([]Activity, error) {
	rows, err := db.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	var activities []Activity
	for rows.Next() {
		var a Activity
		err := rows.Scan(&a.ID, &a.Name)
		if err != nil {
			return nil, err
		}
		activities = append(activities, a)
	}
	
	return activities, nil
}

func queryCourses(query string) ([]Course, error) {
	rows, err := db.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	var courses []Course
	for rows.Next() {
		var c Course
		err := rows.Scan(&c.ID, &c.Name)
		if err != nil {
			return nil, err
		}
		courses = append(courses, c)
	}
	
	return courses, nil
}

func queryCompetencies(query string) ([]Competency, error) {
	rows, err := db.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	var competencies []Competency
	for rows.Next() {
		var c Competency
		err := rows.Scan(&c.ID, &c.Name)
		if err != nil {
			return nil, err
		}
		competencies = append(competencies, c)
	}
	
	return competencies, nil
}

func queryProjects(query string) ([]Project, error) {
	rows, err := db.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	var projects []Project
	for rows.Next() {
		var p Project
		err := rows.Scan(&p.ID, &p.Name)
		if err != nil {
			return nil, err
		}
		projects = append(projects, p)
	}
	
	return projects, nil
}

func queryGenericData(query string, userID int) ([]map[string]interface{}, error) {
	rows, err := db.Query(query, userID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	columns, err := rows.Columns()
	if err != nil {
		return nil, err
	}
	
	var result []map[string]interface{}
	for rows.Next() {
		values := make([]interface{}, len(columns))
		valuePtrs := make([]interface{}, len(columns))
		
		for i := range columns {
			valuePtrs[i] = &values[i]
		}
		
		err := rows.Scan(valuePtrs...)
		if err != nil {
			return nil, err
		}
		
		row := make(map[string]interface{})
		for i, col := range columns {
			val := values[i]
			
			if b, ok := val.([]byte); ok {
				row[col] = string(b)
			} else {
				row[col] = val
			}
		}
		
		result = append(result, row)
	}
	
	return result, nil
}
