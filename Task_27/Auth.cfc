component {

    // Constructor - can be used for dependency injection or initialization
    function init() {
        return this;
    }

    /**
     * Authenticates a user based on username and password.
     * In a real application, this would involve database lookup and password hashing.
     * For this task, it uses hardcoded values.
     *
     * @param username The submitted username.
     * @param password The submitted password.
     * @return true if authentication is successful, false otherwise.
     */
    public boolean function login(required string username, required string password) {
        if (arguments.username eq "admin" AND arguments.password eq "admin") {
            session.username = arguments.username; // Set username to indicate login
            return true;
        }
        return false;
    }

    /**
     * Logs out the current user by clearing session variables.
     */
    public void function logout() {
        structClear(session);
    }

    /**
     * Checks if a user is currently logged in.
     *
     * @return true if a user is logged in, false otherwise.
     */
    public boolean function isLoggedIn() {
        return structKeyExists(session, "username") AND len(session.username);
    }

    /**
     * Retrieves the username of the logged-in user.
     *
     * @return The username if logged in, empty string otherwise.
     */
    public string function getUsername() {
        if (isLoggedIn()) {
            return session.username;
        }
        return "";
    }
}