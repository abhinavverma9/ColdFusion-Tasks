component {

    // Constructor - can be used for dependency injection or initialization
    function init() {
        return this;
    }

    // Function to initialize the database table
    public void function initDB() {
        var sql = "
            CREATE TABLE IF NOT EXISTS tags (
                id SERIAL PRIMARY KEY,
                word VARCHAR(255) NOT NULL
            )
        ";
        queryExecute(sql, [], {datasource="cf_task26"});
    }

    // Function to process text and extract words
    public struct function processText(required string inputText) {
        var result = {
            words = []
        };

        // Clean text: Replace anything that is NOT a letter, number, or whitespace with a space
        var cleanedText = reReplace(arguments.inputText, "[^a-zA-Z0-9\s]", " ", "all");
        
        var rawWords = listToArray(cleanedText, " ");

        for (var i = 1; i <= arrayLen(rawWords); i++) {
            var word = trim(rawWords[i]);
            if (len(word) >= 3 && !isNumeric(word)) {
                arrayAppend(result.words, LCase(word)); // Store in lowercase for consistency
            }
        }

        return result;
    }

    // Function to save processed words to the database
    public void function saveWords(required array words) {
        cftransaction {
            for (var word in arguments.words) {
                var sql = "INSERT INTO tags (word) VALUES (:word)";
                var params = {word={value=word, cfsqltype="cf_sql_varchar"}};
                queryExecute(sql, params, {datasource="cf_task26"});
            }
        }
    }

    // Function to get word statistics for the tag cloud
    public query function getWordStats() {
        var sql = "
            SELECT word, COUNT(*) as wordCount
            FROM tags
            WHERE LENGTH(word) >= 3
            GROUP BY word
            ORDER BY wordCount DESC, LENGTH(word) DESC, word ASC
        ";
        var result = queryExecute(sql, [], {datasource="cf_task26"});
        return result;
    }
}