import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.beans.factory.annotation.Value;

@RestController
public class RandomController {

    @Value("${app.message:Hello from Spring Boot!}")
    private String message;

    @GetMapping("/hello")
    public String getHello() {
        return message;
    }
    
    @GetMapping("/api/greeting")
    public Greeting getGreeting() {
        return new Greeting("Hello, World!", System.currentTimeMillis());
    }
    
    static class Greeting {
        private String message;
        private long timestamp;
        
        public Greeting(String message, long timestamp) {
            this.message = message;
            this.timestamp = timestamp;
        }
        
        public String getMessage() {
            return message;
        }
        
        public void setMessage(String message) {
            this.message = message;
        }
        
        public long getTimestamp() {
            return timestamp;
        }
        
        public void setTimestamp(long timestamp) {
            this.timestamp = timestamp;
        }
    }
}