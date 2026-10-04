public class javaFactorialandFibonacci{
    public static int factorial(int n) {
        if (n < 0) {
            throw new IllegalArgumentException("Factorial is not defined for negative numbers: " + n);
        }
        int result = 1;
        for (int i = 1; i <= n; i++) {
            // Check for integer overflow before multiplying
            if (result > Integer.MAX_VALUE / i) {
                throw new ArithmeticException("Overflow: Factorial result exceeds maximum integer limit at n = " + n);
            }
            result *= i;
        }
        return result;
    }

    // Fibonacci implementation
    public static int fibonacci(int n) {
        if (n < 0) {
            throw new IllegalArgumentException("Fibonacci is not defined for negative indices: " + n);
        }
        if (n == 0) return 0;
        if (n == 1) return 1;
        int a = 0;
        int b = 1;
        int current = 0;

        for (int i = 2; i <= n; i++) {
            // Check for integer overflow before adding
            if (a > Integer.MAX_VALUE - b) {
                throw new ArithmeticException("Overflow: Fibonacci result exceeds maximum integer limit at n = " + n);
            }
            current = a + b;
            a = b;
            b = current;
        }
        return current;
    }

    // Test cases
    public static void main(String[] args) {
        int[] testInputs = {5, 0, -3, 20};

        System.out.println("--- Testing Factorial ---");
        for (int n : testInputs) {
            try {
                System.out.println("factorial(" + n + ") = " + factorial(n));
            } catch (Exception e) {
                System.out.println("factorial(" + n + ") failed: " + e.getMessage());
            }
        }
        System.out.println("\n--- Testing Fibonacci ---");
        for (int n : testInputs) {
            try {
                System.out.println("fibonacci(" + n + ") = " + fibonacci(n));
            } catch (Exception e) {
                System.out.println("fibonacci(" + n + ") failed: " + e.getMessage());
            }
        }
    }
}