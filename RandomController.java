import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class RandomController {

    @GetMapping("/api/hello")
    public String sayHello() {
        return "Hello from Spring Boot REST Controller!";
    }
    
    @GetMapping("/api/greeting")
    public String getGreeting() {
        return "Welcome to our API!";
    }
}