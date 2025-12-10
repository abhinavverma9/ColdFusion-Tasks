component {
    this.name = "Task25App";
    this.sessionManagement = true;

    // Load PostgreSQL Driver
    this.javaSettings = {
        LoadPaths = [expandPath("./lib")],
        reloadOnChange = true,
        watchInterval = 10
    };

    // Define Datasource for PostgreSQL
    this.datasources["cf_task25"] = {
        driver: "Other",
        class: "org.postgresql.Driver",
        url: "",
        username: "postgres",
        password: ""
    };

    this.datasource = "cf_task25";

    function onApplicationStart() {
        queryExecute("
            CREATE TABLE IF NOT EXISTS tags (
                word VARCHAR(255)
            )
        ");
        return true;
    }
}