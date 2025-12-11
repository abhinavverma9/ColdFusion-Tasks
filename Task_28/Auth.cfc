component {

    /**
     * Authenticate a user and populate the session when valid.
     * @param username
     * @param pwd
     * @return struct with success flag and user info when successful
     */
    public struct function login(required string username, required string pwd) {
        var result = { success: false, user: {} };

        var qryUser = queryExecute(
            'SELECT userid, username, role FROM "user" WHERE username = ? AND pwd = ?',
            [
                { value: arguments.username, cfsqltype: "cf_sql_varchar" },
                { value: arguments.pwd, cfsqltype: "cf_sql_varchar" }
            ],
            { datasource: application.datasource }
        );

        if (qryUser.recordCount EQ 1) {
            session.userid = qryUser.userid;
            session.username = qryUser.username;
            session.role = qryUser.role;

            result.success = true;
            result.user = {
                userid: qryUser.userid,
                username: qryUser.username,
                role: qryUser.role
            };
        }

        return result;
    }

    /** Clear the current session */
    public void function logout() {
        structClear(session);
    }

    /** True when a user is signed in */
    public boolean function isLoggedIn() {
        return structKeyExists(session, "username") AND len(session.username);
    }

    /** True when the user has one of the supplied roles */
    public boolean function hasRole(required array roles) {
        if (!structKeyExists(session, "role")) {
            return false;
        }

        for (var role in arguments.roles) {
            if (lcase(role) EQ lcase(session.role)) {
                return true;
            }
        }

        return false;
    }

    /**
     * Get the current user details from session
     * @return struct with userid/username/role or empty struct
     */
    public struct function getCurrentUser() {
        if (isLoggedIn()) {
            return {
                userid: structKeyExists(session, "userid") ? session.userid : 0,
                username: session.username,
                role: structKeyExists(session, "role") ? session.role : ""
            };
        }
        return {};
    }
}

