public class TestCalculatorAddition {
    
    public static void main(String[] args) {
        TestCalculatorAddition test = new TestCalculatorAddition();
        test.testAddPositiveNumbers();
        test.testAddNegativeNumbers();
        test.testAddPositiveAndNegativeNumber();
        test.testAddWithZero();
        test.testAddTwoZeros();
        System.out.println("All tests passed!");
    }
    
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(2, 3);
        assert result == 5 : "2 + 3 should equal 5";
        System.out.println("testAddPositiveNumbers passed");
    }
    
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-2, -3);
        assert result == -5 : "-2 + (-3) should equal -5";
        System.out.println("testAddNegativeNumbers passed");
    }
    
    public void testAddPositiveAndNegativeNumber() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, -3);
        assert result == 2 : "5 + (-3) should equal 2";
        System.out.println("testAddPositiveAndNegativeNumber passed");
    }
    
    public void testAddWithZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 5);
        assert result == 5 : "0 + 5 should equal 5";
        System.out.println("testAddWithZero passed");
    }
    
    public void testAddTwoZeros() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 0);
        assert result == 0 : "0 + 0 should equal 0";
        System.out.println("testAddTwoZeros passed");
    }
}