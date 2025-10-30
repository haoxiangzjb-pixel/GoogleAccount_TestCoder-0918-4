import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Lançando uma exceção de exemplo
            throw new IllegalArgumentException("Esta é uma exceção de exemplo");
        } catch (IllegalArgumentException e) {
            // Capturando a exceção e salvando em um arquivo com nome aleatório
            String randomFileName = generateRandomFileName();
            
            try (FileWriter writer = new FileWriter(randomFileName)) {
                writer.write("Exceção capturada: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                
                System.out.println("Exceção capturada e salva no arquivo: " + randomFileName);
            } catch (IOException ioException) {
                System.err.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
    
    private static String generateRandomFileName() {
        String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder fileName = new StringBuilder();
        Random random = new Random();
        
        // Gerar um nome aleatório com 10 caracteres
        for (int i = 0; i < 10; i++) {
            fileName.append(characters.charAt(random.nextInt(characters.length())));
        }
        
        return fileName.toString() + ".txt";
    }
}