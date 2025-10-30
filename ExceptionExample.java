import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        // Gerar um nome de arquivo aleatório
        String fileName = generateRandomFileName();
        
        try {
            // Forçar uma exceção para demonstração
            throw new RuntimeException("Esta é uma exceção de exemplo!");
        } catch (RuntimeException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Escrever a exceção em um arquivo com nome aleatório
            try (FileWriter writer = new FileWriter(fileName)) {
                writer.write("Exceção capturada: " + e.getClass().getName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                
                // Escrever o stack trace no arquivo
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write("  at " + element.toString() + "\n");
                }
                
                System.out.println("Exceção salva no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.err.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
    
    // Método para gerar um nome de arquivo aleatório
    private static String generateRandomFileName() {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder sb = new StringBuilder();
        Random random = new Random();
        
        // Nome com 10 caracteres aleatórios + extensão .txt
        for (int i = 0; i < 10; i++) {
            sb.append(chars.charAt(random.nextInt(chars.length())));
        }
        sb.append(".txt");
        
        return sb.toString();
    }
}