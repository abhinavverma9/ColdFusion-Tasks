component {
    this.name = "Task27App";
    this.sessionManagement = true;
    this.applicationTimeout = createTimeSpan(0, 0, 30, 0); // 30 minutes
    this.sessionTimeout = createTimeSpan(0, 0, 20, 0);     // 20 minutes

    function onApplicationStart() {
        // Instantiate the Auth CFC and store it in application scope
        application.objAuth = new Auth();
        return true;
    }

    function onSessionStart() {
        // Initialize session variables for authentication
        session.username = ""; // Initialize username to empty string
    }
}