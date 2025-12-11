component {
    this.name = "Task23App";
    this.sessionManagement = true;

    // Load PostgreSQL Driver
    this.javaSettings = {
        LoadPaths = [expandPath("./lib")],
        reloadOnChange = true,
        watchInterval = 10
    };

    // Define Datasource for PostgreSQL
    this.datasources["cf_task23"] = {
        driver: "Other",
        class: "org.postgresql.Driver",
        url: "",
        username: "postgres",
        password: "KDVMq1nZ8XJ2gXK9"
    };

    this.datasource = "cf_task23";
}