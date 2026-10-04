def factorial(n: int) -> int:
    if not isinstance(n, int):
        raise TypeError("Input must be an integer.")
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    
    result = 1
    for i in range(1, n + 1):
        result *= i
    return result


# Backward-compatible alias for the original function name.
pythonfactorialandFibonacci = factorial


def fibonacci(n: int) -> int:
    if not isinstance(n, int):
        raise TypeError("Input must be an integer.")
    if n < 0:
        raise ValueError("Fibonacci is not defined for negative indices.")
    
    if n == 0:
        return 0
    if n == 1:
        return 1
        
    a, b = 0, 1
    for _ in range(2, n + 1):
        a, b = b, a + b
    return b

if __name__ == "__main__":
    test_inputs = [5, 0, -5, 100] 

    print("--- Testing Factorial ---")
    for n in test_inputs:
        try:
            print(f"factorial({n}) = {pythonfactorialandFibonacci(n)}")
        except Exception as e:
            print(f"factorial({n}) failed: {type(e).__name__} - {e}")

    print("\n--- Testing Fibonacci ---")
    for n in test_inputs:
        try:
            print(f"fibonacci({n}) = {pythonfactorialandFibonacci(n)}")
        except Exception as e:
            print(f"fibonacci({n}) failed: {type(e).__name__} - {e}")