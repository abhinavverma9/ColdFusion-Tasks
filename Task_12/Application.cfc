component {
    this.name = "Task12App_SQLite";
    this.sessionManagement = true;
    this.applicationTimeout = createTimeSpan(0, 0, 60, 0); // 60 minutes
    this.sessionTimeout = createTimeSpan(0, 0, 30, 0);     // 30 minutes

    this.javaSettings = {
        LoadPaths = [expandPath("./lib")],
        reloadOnChange = true,
        watchInterval = 10
    };

    dbPath = replace(expandPath("./employee_data.db"), "\", "/", "all");

    this.datasources["cf_tasks"] = {
        driver: "Other",
        class: "org.sqlite.JDBC",
        url: "jdbc:sqlite:" & dbPath
    };

    this.datasource = "cf_tasks";

    public boolean function onApplicationStart() {
        application.objEmployeeService = new EmployeeService();
        application.objEmployeeService.initDB();
        return true;
    }

    public boolean function onSessionStart() {
        // Any session-specific initialization can go here
        return true;
    }
}