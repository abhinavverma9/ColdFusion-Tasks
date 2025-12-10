component {
    this.name = "Task27App";
    this.sessionManagement = true;
    this.sessionTimeout = createTimeSpan(0, 0, 30, 0); // 30 minutes

    function onApplicationStart() {
        return true;
    }

    function onRequestStart(targetPage) {
        // Check if the user is trying to access the welcome page
        // Get the current file name from the path
        var currentPage = listLast(arguments.targetPage, "/");

        // If accessing welcome.cfm and NOT logged in, redirect to login (index.cfm)
        if (currentPage eq "welcome.cfm" && !structKeyExists(session, "isLoggedIn")) {
            location("index.cfm", false);
        }

        // Optional: If accessing login (index.cfm) and ALREADY logged in, redirect to welcome
        if (currentPage eq "index.cfm" && structKeyExists(session, "isLoggedIn")) {
            location("welcome.cfm", false);
        }
        
        return true;
    }
}