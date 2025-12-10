component {

    public void function initDB() {
        try {
            var sql = "
                CREATE TABLE IF NOT EXISTS Subscribers (
                    ID SERIAL PRIMARY KEY,
                    FirstName VARCHAR(255),
                    Email VARCHAR(255) UNIQUE
                )
            ";
            queryExecute(sql, [], {datasource="cf_task24"});
        } catch (any e) {
            writeDump(e); abort;
        }
    }

    remote any function checkEmail(required string email) returnformat="json" {
        try {
            var sql = "SELECT COUNT(*) as count FROM Subscribers WHERE Email = :email";
            var params = {email={value=arguments.email, cfsqltype="cf_sql_varchar"}};
            var result = queryExecute(sql, params, {datasource="cf_task24"});
            
            return result.count > 0;
        } catch (any e) {
            return false;
        }
    }

    public boolean function addSubscriber(required string firstName, required string email) {
        try {
            var sql = "INSERT INTO Subscribers (FirstName, Email) VALUES (:firstName, :email)";
            var params = {
                firstName={value=arguments.firstName, cfsqltype="cf_sql_varchar"},
                email={value=arguments.email, cfsqltype="cf_sql_varchar"}
            };
            queryExecute(sql, params, {datasource="cf_task24"});
            return true;
        } catch (any e) {
            return false;
        }
    }
}