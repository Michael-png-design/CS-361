public class Fibonacci {

    public static int tailFib(int n, int a, int b) {
        while (n > 0) {
            int temp = a;
            a = b;
            b = temp + b;
            n = n - 1;
        }
        return a;
    }

    public static int fib(int n) {
        int a = 0;
        int b = 1;
        while (n > 0) {
            int temp = a;
            a = b;
            b = temp + b;
            n = n - 1;
        }
        return a;
    }
}