import java.util.ArrayList;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

public class part2 {
    public static void main(String[] args) throws IOException {
        BufferedReader reader = new BufferedReader(new FileReader("input.txt"));
        ArrayList<String> map = new ArrayList<>();

        String line;
        while ((line = reader.readLine()) != null) {
            map.add(line);
        }

        reader.close();

        int rows = map.size();
        int cols = map.get(0).length();

        long count = 0;
        for (int r = 0; r < rows; r++) {
            for (int c = 0; c < cols; c++) {
                if (map.get(r).charAt(c) != '#') { continue; }

                for (int dc = 1; c + dc < cols; dc++) {
                    for (int dr = 0; dr <= c && r + dr + dc < rows; dr++) {
                        if (map.get(r + dr).charAt(c + dc) == '#' &&
                            map.get(r + dc).charAt(c - dr) == '#' &&
                            map.get(r + dr + dc).charAt(c + dc - dr) == '#') {
                            count++;
                        }
                    }
                }
            }
        }
        System.out.println(count);
    }
}
