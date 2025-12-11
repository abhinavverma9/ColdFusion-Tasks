component {

    // Constructor
    function init() {
        return this;
    }

    // Initializes the database table for EmployeeNames
    public void function initDB() {
        var create_table_sql = "
            CREATE TABLE IF NOT EXISTS EmployeeNames (
                ID INTEGER PRIMARY KEY AUTOINCREMENT,
                FirstName VARCHAR(50) NOT NULL,
                LastName VARCHAR(50) NOT NULL
            );
        ";
        queryExecute(create_table_sql, [], {datasource="cf_tasks"}); // Assuming cf_tasks is the datasource name

        // Check if there's data, if not, insert some dummy data
        var count_sql = "SELECT COUNT(*) as count FROM EmployeeNames";
        var result = queryExecute(count_sql, [], {datasource="cf_tasks"});

        if (result.count EQ 0) {
            var insert_sql = "
                INSERT INTO EmployeeNames (FirstName, LastName) VALUES
                ('John', 'Doe'),
                ('Jane', 'Smith'),
                ('Peter', 'Jones'),
                ('Alice', 'Williams'),
                ('Bob', 'Brown'),
                ('Charlie', 'Davis'),
                ('Diana', 'Miller'),
                ('Eve', 'Wilson'),
                ('Frank', 'Moore')
            ";
            queryExecute(insert_sql, [], {datasource="cf_tasks"});
        }
    }

    // Retrieves all employees
    public query function getAllEmployees() {
        var sql = "SELECT FirstName, LastName FROM EmployeeNames ORDER BY ID ASC";
        return queryExecute(sql, [], {datasource="cf_tasks"});
    }

    // Executes an SQL script from a file
    public struct function executeSqlScript(required string filePath) {
        var result = {
            success = true,
            message = ""
        };
        try {
            var sqlScript = fileRead(arguments.filePath, "utf-8");
            var statements = listToArray(sqlScript, ";");
            
            for (var statement in statements) {
                var cleanStmt = trim(statement);
                if (len(cleanStmt)) {
                    queryExecute(cleanStmt, [], {datasource="cf_tasks"});
                }
            }
            result.message = "Database script executed successfully.";
        } catch (any e) {
            result.success = false;
            result.message = "Error executing SQL script: " & e.message & " - " & e.detail;
        }
        return result;
    }
}