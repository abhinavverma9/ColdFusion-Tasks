component {

    function init() {
        return this;
    }

    // Function to process text
    struct function processText(required string inputText) {
        var result = {
            words = []
        };

        var cleanedText = replaceList(arguments.inputText, ".,!?;:()[]{}", "           ");
        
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