import java.util.ArrayList;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

public class part1 {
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

	int count = 0;
	for (int r = 0; r < rows; r++) {
	    for (int c = 0; c < cols; c++) {
			if (map.get(r).charAt(c) != '#') { continue; }

			for (int size = 1; r + size < rows && c + size < cols; size++) {
		    	if (map.get(r).charAt(c + size) == '#' &&
				map.get(r + size).charAt(c) == '#' &&
				map.get(r + size).charAt(c + size) == '#') {
			    	count++;
				}
			}
	    }
	}
	System.out.println(count);
    }
}
