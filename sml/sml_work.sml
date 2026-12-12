fun f_poly(x, y) = x * x + y + 1.5;

val ex1 = 3;
val ex2 = 3 + 2;
val ex3 = Math.sqrt(2.0);
val ex4 = not(true);
val ex5 = true andalso false;
val neg_real = ~1.2;
val sci_real = 1.5e12;
val neg_int = ~12;
val str_nine = "nine";
val str_empty = "";

val three = 3;
val five = 3 + 2;
val eight = three + five;

fun double(x) = 2 * x;
val double_res = double(222);

fun max(x:int, y:int, z:int) =
    if ((x > y) andalso (x > z)) then x
    else (if (y > z) then y else z);
val max_res = max(3, 2, 2);

fun factorial(x) = 
    if x = 0 then 1
    else x * factorial(x - 1);

val fact_5 = factorial(5);
val fact_10 = factorial(10);

fun gcd(m, n):int = 
    if m = n then n
    else if m > n then gcd(m - n, n)
    else gcd(m, n - m);

val gcd_1 = gcd(12, 30);
val gcd_2 = gcd(1, 20);
val gcd_3 = gcd(126, 2357);
val gcd_4 = gcd(125, 56345);

val t1 = (1, 2, 3);
val t2 = (4, (5.0, 6));
val t3 = (7, 8.0, "nine");

val t1_1 = #1(t1);
val t2_1 = #1(t2);
val t2_2 = #2(t2);
val t2_2_2 = #2(#2(t2));
val t3_3 = #3(t3);

val list_ints = [1, 2, 3];
val list_bools = [true, false, true];
val list_nested = [[1, 2, 3], [4, 5], [6]];
val empty_list = [];
val nil_list = nil;

val hd_1 = hd[1, 2, 3];
val hd_2 = hd[[1, 2], [3]];
val tl_1 = tl[1, 2, 3];
val tl_2 = tl[[1, 2], [3]];

val cons_1 = 5 :: [];
val cons_2 = 1 :: [2, 3];
val cons_3 = [1, 2] :: [[3], [4, 5, 6, 7]];

val eq_1 = ([1, 2, 3] = [1, 2, 3]);
val eq_2 = ([1, 2] = [2, 1]);
val eq_3 = (tl[1] = []);

fun concat(x, y) = 
    if x = [] then y
    else hd(x) :: concat(tl(x), y);

val concat_1 = concat([1, 2], [3, 4, 5]);
val concat_2 = concat([], [1, 2]);
val concat_3 = concat([1, 2], []);

fun length(L) =
    if (L = nil) then 0
    else 1 + length(tl(L));

val len_1 = length[1, 2, 3];
val len_2 = length[[5], [4], [3], [2, 1]];
val len_3 = length[];

fun doubleall(L) =
    if L = [] then []
    else (2 * hd(L)) :: doubleall(tl(L));

val doubleall_res = doubleall[1, 3, 5, 7];

fun reverse(L) =
    if L = nil then nil
    else reverse(tl(L)) @ [hd(L)];

val rev_1 = reverse [1, 2, 3];

val tuple_eq = ((1, 2) = (2, 3));
val list_eq = ([1, 2] = [1, 2, 3]);
val list_neq = ([1, 2] <> [1, 2, 3]);

fun reverse_pm(nil) = nil
  | reverse_pm(x::xs) = reverse_pm(xs) @ [x];

fun fact(0) = 1
  | fact(n) = n * fact(n - 1);

fun reverse1(nil) = nil
  | reverse1(x::L) = reverse1(L) @ [x];

fun apply(f, L) =
    if (L = []) then []
    else f(hd(L)) :: (apply(f, tl(L)));

fun square(x) = (x:int) * x;

val apply_sq = apply(square, [2, 3, 4]);
val apply_dbl = apply(double, [1, 3, 5, 7]);

fun exp(x, 0) = 1
  | exp(x, y) = x * exp(x, y - 1);

fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y - 1);

val pow3 = exp1 3;
val pow10 = exp1 10;

f_poly(2.0, 3.0);
double(5);
double(~4);
max(3, 2, 2);
max(1, 10, 5);
factorial(0);
factorial(5);
gcd(12, 30);
gcd(7, 7);
#1(t1);
#2(#2(t2));
#3(t3);
concat([1, 2], [3, 4]);
concat([], [1, 2]);
length([1, 2, 3]);
length([]);
doubleall([1, 2, 3]);
reverse([1, 2, 3]);
reverse_pm([1, 2, 3]);
fact(5);
reverse1([1.1, 2.2, 3.3]);
apply(square, [2, 3, 4]);
apply(double, [1, 2, 3]);
exp(2, 3);
exp1 2 3;
pow3 2;
pow10 2;
