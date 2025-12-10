component {
    this.name = "Task24App";
    this.sessionManagement = true;

    // Load PostgreSQL Driver
    this.javaSettings = {
        LoadPaths = [expandPath("./lib")],
        reloadOnChange = true,
        watchInterval = 10
    };

    // Define Datasource for PostgreSQL
    this.datasources["cf_task24"] = {
        driver: "Other",
        class: "org.postgresql.Driver",
        url: "",
        username: "postgres",
        password: ""
    };

    this.datasource = "cf_task24";
}