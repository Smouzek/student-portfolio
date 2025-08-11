https://supabase.com/dashboard/project/ypahgbzlatigjgykvccb 
package main

import (
	"database/sql"
	"fmt"
	"log"
	"os"

	_ "github.com/lib/pq"
)

var db *sql.DB

func InitDatabase() error {
	var err error
	
	// Получение URL базы данных из переменной окружения
	databaseURL := os.Getenv("SUPABASE_DB_URL")
	if databaseURL == "" {
		return fmt.Errorf("SUPABASE_DB_URL environment variable is not set")
	}

	// Подключение к базе данных
	db, err = sql.Open("postgres", databaseURL)
	if err != nil {
		return fmt.Errorf("failed to open database connection: %w", err)
	}

	// Проверка подключения
	if err = db.Ping(); err != nil {
		return fmt.Errorf("failed to ping database: %w", err)
	}

	log.Println("Successfully connected to Supabase database")
	return nil
}

func GetDB() *sql.DB {
	return db
}

func CloseDatabase() error {
	if db != nil {
		return db.Close()
	}
	return nil
}
