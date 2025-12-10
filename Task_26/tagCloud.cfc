component {

    function init() {
        return this;
    }

    // Function to process text
    struct function processText(required string inputText) {
        var result = {
            words = []
        };

        // Clean text: Replace anything that is NOT a letter, number, or whitespace with a space
        var cleanedText = reReplace(arguments.inputText, "[^a-zA-Z0-9\s]", " ", "all");
        
        var rawWords = listToArray(cleanedText, " ");

        for (var word in rawWords) {
            word = trim(word);

            if (len(word) >= 3 && !isNumeric(word)) {
                arrayAppend(result.words, word);
            }
        }

        return result;
    }

}