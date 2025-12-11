component {
    this.name = "Task25App";
    this.sessionManagement = true;
    this.applicationTimeout = createTimeSpan(0, 0, 30, 0); // 30 minutes
    this.sessionTimeout = createTimeSpan(0, 0, 20, 0);     // 20 minutes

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
        url: "jdbc:postgresql://db.mlgeoalrucfodcxvprls.supabase.co:5432/postgres",
        username: "postgres",
        password: "KDVMq1nZ8XJ2gXK9"
    };

    this.datasource = "cf_task25";

    function onApplicationStart() {
        // Instantiate the TagCloud CFC and store it in application scope
        application.objTagCloud = new tagCloud();
        // Call its initDB method to ensure the table exists
        application.objTagCloud.initDB();
        return true;
    }
}