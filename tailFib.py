def tailFib(n: int, a: int, b: int) -> int:
    while n > 0:
        temp = a
        a = b
        b = temp + b
        n = n - 1
    return a

def fib(n: int) -> int:
    a = 0
    b = 1
    while n > 0:
        temp = a
        a = b
        b = temp + b
        n = n - 1
    return a