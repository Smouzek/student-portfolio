
package main

import (
	"database/sql"
	"fmt"
	"log"
	"os"

	_ "github.com/lib/pq"
)

func main() {
	fmt.Println("=== Тест подключения к Supabase ===")

	// Проверяем наличие переменных окружения
	supabaseURL := os.Getenv("SUPABASE_URL")
	supabaseKey := os.Getenv("SUPABASE_ANON_KEY")
	supabaseDBURL := os.Getenv("SUPABASE_DB_URL")

	fmt.Printf("SUPABASE_URL: %s\n", maskString(supabaseURL))
	fmt.Printf("SUPABASE_ANON_KEY: %s\n", maskString(supabaseKey))
	fmt.Printf("SUPABASE_DB_URL: %s\n", maskString(supabaseDBURL))

	if supabaseDBURL == "" {
		log.Fatal("SUPABASE_DB_URL не установлена. Проверьте переменные окружения.")
	}

	// Тестируем подключение к базе данных
	fmt.Println("\n=== Тестирование подключения к PostgreSQL ===")
	
	db, err := sql.Open("postgres", supabaseDBURL)
	if err != nil {
		log.Fatalf("Ошибка открытия соединения с БД: %v", err)
	}
	defer db.Close()

	// Проверяем подключение
	err = db.Ping()
	if err != nil {
		log.Fatalf("Ошибка подключения к БД: %v", err)
	}

	fmt.Println("✅ Подключение к Supabase PostgreSQL успешно!")

	// Тестируем простой запрос
	fmt.Println("\n=== Тестирование простого запроса ===")
	var version string
	err = db.QueryRow("SELECT version()").Scan(&version)
	if err != nil {
		log.Fatalf("Ошибка выполнения запроса: %v", err)
	}

	fmt.Printf("✅ Версия PostgreSQL: %s\n", version)

	// Проверяем существующие таблицы
	fmt.Println("\n=== Проверка существующих таблиц ===")
	rows, err := db.Query(`
		SELECT table_name 
		FROM information_schema.tables 
		WHERE table_schema = 'public'
		ORDER BY table_name
	`)
	if err != nil {
		log.Printf("Ошибка получения списка таблиц: %v", err)
	} else {
		defer rows.Close()
		
		fmt.Println("Найденные таблицы:")
		tableCount := 0
		for rows.Next() {
			var tableName string
			if err := rows.Scan(&tableName); err != nil {
				log.Printf("Ошибка сканирования: %v", err)
				continue
			}
			fmt.Printf("  - %s\n", tableName)
			tableCount++
		}
		
		if tableCount == 0 {
			fmt.Println("  Таблицы не найдены (возможно, база данных пустая)")
		}
	}

	fmt.Println("\n=== Тест завершен успешно! ===")
}

// Функция для маскировки конфиденциальных данных
func maskString(s string) string {
	if s == "" {
		return "НЕ УСТАНОВЛЕНА"
	}
	if len(s) <= 8 {
		return "***"
	}
	return s[:4] + "..." + s[len(s)-4:]
}
