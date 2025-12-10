component {
    this.name = "Task28App";
    this.sessionManagement = true;
    this.sessionTimeout = createTimeSpan(0, 0, 30, 0);

    this.javaSettings = {
        LoadPaths = [expandPath("./lib")],
        reloadOnChange = true,
        watchInterval = 10
    };

    this.datasources["cf_task28"] = {
        driver: "Other",
        class: "org.postgresql.Driver",
        url: "",
        username: "postgres",
        password: ""
    };

    this.datasource = "cf_task28";
}