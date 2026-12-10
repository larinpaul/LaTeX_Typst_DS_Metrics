import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class Main {
    public static void main(String[] args) {

        List<String> words = List.of("cat", "car", "dog");
        Map<Character, List<String>> grouped = new HashMap<>();

        for (String word : words) {
            char firstLetter = word.charAt(0);
            grouped.computeIfAbsent(firstLetter, k -> new ArrayList<>()).add(word);
        }

    }
}

