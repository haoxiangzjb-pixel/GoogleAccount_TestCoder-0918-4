import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@SpringBootApplication
@RestController
public class SpringBootController_12345 {

    public static void main(String[] args) {
        SpringApplication.run(SpringBootController_12345.class, args);
    }

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello from Spring Boot REST Controller!";
    }
    
    @GetMapping("/greet")
    public String greetUser() {
        return "Greetings from Spring Boot!";
    }
}