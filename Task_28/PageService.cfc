component {

    /** List all pages for admin view */
    public query function listPages() {
        return queryExecute(
            'SELECT pageid, pagename, pagedescs FROM "page" ORDER BY pageid DESC',
            [],
            { datasource: application.datasource }
        );
    }

    /** List pages for public view (ordered alphabetically) */
    public query function listPagesForPublic() {
        return queryExecute(
            'SELECT pageid, pagename FROM "page" ORDER BY pagename ASC',
            [],
            { datasource: application.datasource }
        );
    }

    /** Fetch a single page by id */
    public query function getPageById(required numeric pageid) {
        return queryExecute(
            'SELECT pageid, pagename, pagedescs FROM "page" WHERE pageid = ?',
            [
                { value: arguments.pageid, cfsqltype: "cf_sql_integer" }
            ],
            { datasource: application.datasource }
        );
    }

    /**
     * Create or update a page and return its id.
     * @param pageid defaults to 0 for insert
     */
    public numeric function savePage(
        required string pagename,
        required string pagedescs,
        numeric pageid = 0
    ) {
        if (arguments.pageid EQ 0) {
            var insertResult = queryExecute(
                'INSERT INTO "page" (pagename, pagedescs) VALUES (?, ?) RETURNING pageid',
                [
                    { value: arguments.pagename, cfsqltype: "cf_sql_varchar" },
                    { value: arguments.pagedescs, cfsqltype: "cf_sql_longvarchar" }
                ],
                { datasource: application.datasource }
            );
            return insertResult.pageid;
        }

        queryExecute(
            'UPDATE "page" SET pagename = ?, pagedescs = ? WHERE pageid = ?',
            [
                { value: arguments.pagename, cfsqltype: "cf_sql_varchar" },
                { value: arguments.pagedescs, cfsqltype: "cf_sql_longvarchar" },
                { value: arguments.pageid, cfsqltype: "cf_sql_integer" }
            ],
            { datasource: application.datasource }
        );

        return arguments.pageid;
    }

    /** Delete a page by id */
    public void function deletePage(required numeric pageid) {
        queryExecute(
            'DELETE FROM "page" WHERE pageid = ?',
            [
                { value: arguments.pageid, cfsqltype: "cf_sql_integer" }
            ],
            { datasource: application.datasource }
        );
    }
}

