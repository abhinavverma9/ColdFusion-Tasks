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
        url: "j",
        username: "postgres",
        password: "KDVMq1nZ8XJ2gXK9"
    };

    this.datasource = "cf_task28";

    // Make datasource available via application scope for CFCs
    function onApplicationStart() {
        application.datasource = this.datasource;
    }

    // Safety net: ensure datasource is available even if onApplicationStart did not fire
    function onRequestStart(string targetPage) {
        if (!structKeyExists(application, "datasource")) {
            application.datasource = this.datasource;
        }
    }
}