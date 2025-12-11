component {

    // Constructor - can be used for dependency injection or initialization
    function init() {
        // You might want to pass in the datasource name here, or set it as a property
        // this.datasource = arguments.datasource;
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
        queryExecute(sql, [], {datasource="cf_task25"});
    }

    // Function to process text and extract words
    public struct function processText(required string inputText) {
        var result = {
            words = []
        };

        // Clean text: replace punctuation with spaces
        var cleanedText = replaceList(arguments.inputText, ".,!?;:()[]{}<>-", "                 ");
        
        // Convert to array of words, filtering out empty strings
        var rawWords = listToArray(cleanedText, " ");
        
        for (var i = 1; i <= arrayLen(rawWords); i++) {
            var word = trim(rawWords[i]);
            // Filter words: length >= 3 and not purely numeric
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
                // Check if word already exists to avoid duplicates (optional, depending on requirements)
                // For this task, we will just insert, assuming duplicates are handled by database or later aggregation
                var sql = "INSERT INTO tags (word) VALUES (:word)";
                var params = {word={value=word, cfsqltype="cf_sql_varchar"}};
                queryExecute(sql, params, {datasource="cf_task25"});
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
        var result = queryExecute(sql, [], {datasource="cf_task25"});
        return result;
    }
}