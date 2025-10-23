import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;

// Simple Calculator class for demonstration
class Calculator {
    public int add(int a, int b) {
        return a + b;
    }
}

public class dtowldofux {
    
    @Test
    public void testAddMethod() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3), "2 + 3 should equal 5");
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-2, 1), "-2 + 1 should equal -1");
        
        // Test with zero
        assertEquals(7, calculator.add(7, 0), "7 + 0 should equal 7");
        assertEquals(0, calculator.add(0, 0), "0 + 0 should equal 0");
        
        // Test negative + negative
        assertEquals(-8, calculator.add(-3, -5), "-3 + (-5) should equal -8");
    }
}