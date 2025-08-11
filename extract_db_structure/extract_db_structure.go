
package main

import (
	"database/sql"
	"fmt"
	"log"
	"os"
	"strings"

	_ "github.com/lib/pq"
)

type TableInfo struct {
	TableName string
	Columns   []ColumnInfo
}

type ColumnInfo struct {
	ColumnName    string
	DataType      string
	IsNullable    string
	ColumnDefault sql.NullString
}

func main() {
	fmt.Println("=== Извлечение структуры базы данных Supabase ===")

	// Подключение к базе данных
	databaseURL := os.Getenv("SUPABASE_DB_URL")
	if databaseURL == "" {
		log.Fatal("SUPABASE_DB_URL не установлена. Проверьте переменные окружения.")
	}

	db, err := sql.Open("postgres", databaseURL)
	if err != nil {
		log.Fatalf("Ошибка открытия соединения с БД: %v", err)
	}
	defer db.Close()

	err = db.Ping()
	if err != nil {
		log.Fatalf("Ошибка подключения к БД: %v", err)
	}

	fmt.Println("✅ Подключение к Supabase успешно!")

	// Получение списка таблиц (исключая системные)
	tables, err := getTables(db)
	if err != nil {
		log.Fatalf("Ошибка получения списка таблиц: %v", err)
	}

	fmt.Printf("\n📊 Найдено таблиц: %d\n", len(tables))

	// Получение структуры каждой таблицы
	var allTables []TableInfo

	for _, tableName := range tables {
		columns, err := getTableColumns(db, tableName)
		if err != nil {
			log.Printf("Ошибка получения колонок для таблицы %s: %v", tableName, err)
			continue
		}

		table := TableInfo{
			TableName: tableName,
			Columns:   columns,
		}
		allTables = append(allTables, table)
	}

	// Вывод структуры
	printDatabaseStructure(allTables)

	// Генерация Go моделей
	generateGoModels(allTables)
}

func getTables(db *sql.DB) ([]string, error) {
	query := `
		SELECT table_name 
		FROM information_schema.tables 
		WHERE table_schema = 'public' 
		AND table_type = 'BASE TABLE'
		ORDER BY table_name;
	`

	rows, err := db.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var tables []string
	for rows.Next() {
		var tableName string
		if err := rows.Scan(&tableName); err != nil {
			return nil, err
		}
		tables = append(tables, tableName)
	}

	return tables, nil
}

func getTableColumns(db *sql.DB, tableName string) ([]ColumnInfo, error) {
	query := `
		SELECT 
			column_name,
			data_type,
			is_nullable,
			column_default
		FROM information_schema.columns 
		WHERE table_name = $1 
		AND table_schema = 'public'
		ORDER BY ordinal_position;
	`

	rows, err := db.Query(query, tableName)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var columns []ColumnInfo
	for rows.Next() {
		var col ColumnInfo
		if err := rows.Scan(&col.ColumnName, &col.DataType, &col.IsNullable, &col.ColumnDefault); err != nil {
			return nil, err
		}
		columns = append(columns, col)
	}

	return columns, nil
}

func printDatabaseStructure(tables []TableInfo) {
	fmt.Println("\n" + strings.Repeat("=", 60))
	fmt.Println("СТРУКТУРА БАЗЫ ДАННЫХ")
	fmt.Println(strings.Repeat("=", 60))

	for _, table := range tables {
		fmt.Printf("\n📋 Таблица: %s\n", table.TableName)
		fmt.Println(strings.Repeat("-", 40))

		for _, col := range table.Columns {
			nullable := "NOT NULL"
			if col.IsNullable == "YES" {
				nullable = "NULL"
			}

			defaultVal := ""
			if col.ColumnDefault.Valid {
				defaultVal = fmt.Sprintf(" DEFAULT %s", col.ColumnDefault.String)
			}

			fmt.Printf("  %-20s %-15s %-8s%s\n", 
				col.ColumnName, col.DataType, nullable, defaultVal)
		}
	}
}

func generateGoModels(tables []TableInfo) {
	fmt.Println("\n" + strings.Repeat("=", 60))
	fmt.Println("GO СТРУКТУРЫ ДЛЯ МОДЕЛЕЙ")
	fmt.Println(strings.Repeat("=", 60))

	for _, table := range tables {
		fmt.Printf("\n// Структура для таблицы %s\n", table.TableName)
		structName := toCamelCase(table.TableName)
		fmt.Printf("type %s struct {\n", structName)

		for _, col := range table.Columns {
			fieldName := toCamelCase(col.ColumnName)
			goType := postgresTypeToGoType(col.DataType, col.IsNullable == "YES")
			
			fmt.Printf("\t%-15s %s `json:\"%s\"`\n", 
				fieldName, goType, col.ColumnName)
		}

		fmt.Println("}")
	}
}

func toCamelCase(s string) string {
	words := strings.Split(s, "_")
	for i := range words {
		if len(words[i]) > 0 {
			words[i] = strings.ToUpper(string(words[i][0])) + words[i][1:]
		}
	}
	return strings.Join(words, "")
}

func postgresTypeToGoType(pgType string, nullable bool) string {
	var baseType string

	switch pgType {
	case "integer", "int4":
		baseType = "int"
	case "bigint", "int8":
		baseType = "int64"
	case "smallint", "int2":
		baseType = "int16"
	case "serial", "serial4":
		baseType = "int"
	case "bigserial", "serial8":
		baseType = "int64"
	case "boolean", "bool":
		baseType = "bool"
	case "varchar", "character varying", "text", "char", "character":
		baseType = "string"
	case "timestamp", "timestamp without time zone", "timestamp with time zone":
		baseType = "time.Time"
	case "date":
		baseType = "time.Time"
	case "numeric", "decimal":
		baseType = "float64"
	case "real", "float4":
		baseType = "float32"
	case "double precision", "float8":
		baseType = "float64"
	case "bytea":
		baseType = "[]byte"
	case "json", "jsonb":
		baseType = "interface{}"
	case "uuid":
		baseType = "string"
	default:
		baseType = "interface{}"
	}

	if nullable && baseType != "interface{}" {
		if baseType == "string" {
			return "sql.NullString"
		} else if baseType == "int" || baseType == "int64" || baseType == "int16" {
			return "sql.NullInt64"
		} else if baseType == "bool" {
			return "sql.NullBool"
		} else if baseType == "float64" || baseType == "float32" {
			return "sql.NullFloat64"
		} else if baseType == "time.Time" {
			return "sql.NullTime"
		} else {
			return "*" + baseType
		}
	}

	return baseType
}
