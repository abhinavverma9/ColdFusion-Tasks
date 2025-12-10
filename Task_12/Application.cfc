component {
    this.name = "Task12App_SQLite";
    this.sessionManagement = true;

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
}