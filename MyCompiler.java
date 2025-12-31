import java.io.*;

public class MyCompiler {

    public static void main(String[] args) {

        System.out.println("=== Mini Java Compiler ===");
        System.out.println("Type 'exit' to quit");
        System.out.println("==========================");

        try {
            BufferedReader br = new BufferedReader(new InputStreamReader(System.in));
            String line;

            while (true) {
                System.out.print(">> ");
                line = br.readLine();

                if (line == null || line.equalsIgnoreCase("exit")) break;
                if (line.trim().isEmpty()) continue;

                try {
                    Lexer lexer = new Lexer(new StringReader(line));
                    parser p = new parser(lexer);
                    p.parse();
                } catch (Exception e) {
                    System.out.println("Error: " + e.getMessage());
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
