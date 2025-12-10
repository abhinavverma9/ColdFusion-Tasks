component {

    public void function initDB() {
        try {
            var sql = "
                CREATE TABLE IF NOT EXISTS Employment (
                    ID SERIAL PRIMARY KEY,
                    Position TEXT,
                    Relocate TEXT,
                    StartDate TEXT,
                    Portfolio TEXT,
                    ResumeFile TEXT,
                    SalaryDollars INTEGER,
                    SalaryCents INTEGER,
                    FirstName TEXT,
                    LastName TEXT,
                    Email TEXT,
                    Phone TEXT
                )
            ";
            queryExecute(sql, [], {datasource="cf_task23"});
        } catch (any e) {
            writeDump(e); abort;
        }
    }

    public boolean function saveApplication(
        required string position,
        required string relocate,
        required string startDate,
        required string portfolio,
        required string resumeFile,
        required numeric salaryDollars,
        required numeric salaryCents,
        required string firstName,
        required string lastName,
        required string email,
        required string phone
    ) {
        try {
            var sql = "
                INSERT INTO Employment (
                    Position, Relocate, StartDate, Portfolio, ResumeFile, 
                    SalaryDollars, SalaryCents, FirstName, LastName, Email, Phone
                ) VALUES (
                    :position, :relocate, :startDate, :portfolio, :resumeFile,
                    :salaryDollars, :salaryCents, :firstName, :lastName, :email, :phone
                )
            ";
            
            var params = {
                position = {value=arguments.position, cfsqltype="cf_sql_varchar"},
                relocate = {value=arguments.relocate, cfsqltype="cf_sql_varchar"},
                startDate = {value=arguments.startDate, cfsqltype="cf_sql_varchar"},
                portfolio = {value=arguments.portfolio, cfsqltype="cf_sql_varchar"},
                resumeFile = {value=arguments.resumeFile, cfsqltype="cf_sql_varchar"},
                salaryDollars = {value=arguments.salaryDollars, cfsqltype="cf_sql_integer"},
                salaryCents = {value=arguments.salaryCents, cfsqltype="cf_sql_integer"},
                firstName = {value=arguments.firstName, cfsqltype="cf_sql_varchar"},
                lastName = {value=arguments.lastName, cfsqltype="cf_sql_varchar"},
                email = {value=arguments.email, cfsqltype="cf_sql_varchar"},
                phone = {value=arguments.phone, cfsqltype="cf_sql_varchar"}
            };

            queryExecute(sql, params, {datasource="cf_task23"});
            return true;
        } catch (any e) {
            writeDump(e); abort;
            return false;
        }
    }
}