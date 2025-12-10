<cfquery>
    CREATE TABLE IF NOT EXISTS "user" (
        userid SERIAL PRIMARY KEY,
        username VARCHAR(50) NOT NULL UNIQUE,
        pwd VARCHAR(50) NOT NULL,
        role VARCHAR(20) NOT NULL
    );
</cfquery>

<cfquery>
    CREATE TABLE IF NOT EXISTS "page" (
        pageid SERIAL PRIMARY KEY,
        pagename VARCHAR(100) NOT NULL,
        pagedescs TEXT
    );
</cfquery>

<cfquery>
    INSERT INTO "user" (username, pwd, role)
    VALUES ('admin', 'admin', 'admin')
    ON CONFLICT (username) DO NOTHING;
</cfquery>

<cfquery>
    INSERT INTO "user" (username, pwd, role)
    VALUES ('editor', 'editor', 'editor')
    ON CONFLICT (username) DO NOTHING;
</cfquery>

<cfquery>
    INSERT INTO "user" (username, pwd, role)
    VALUES ('user', 'user', 'user')
    ON CONFLICT (username) DO NOTHING;
</cfquery>

<cfoutput>Database setup complete. <a href="index.cfm">Go to Home</a></cfoutput>