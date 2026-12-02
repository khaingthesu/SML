
3;
3+2;
(**-------------------------------------------------------------------------------------------------------**)
open Math;
sqrt(2.0);
(**-------------------------------------------------------------------------------------------------------**)
not(true);
true andalso false;
val three = 3;
 three;
val five = 3+2;
three + five;
(**-------------------------------------------------------------------------------------------------------**)
fun f(x,y) = x*x+y+1.5;
fun double(x) = x*2.0;
double (3.0);

fun min(x: int,y: int) = if (x<y) then x else y; 
min(1000,100);

fun fact(x) = if x =0 then 1 
else x*fact(x-1);


fun fibo(a) = if a = 0 orelse a =1 then a
else fibo(a-1) + fibo(a-2);
fibo(10);

(** Write a function that computes the sum of the first n numbers in a recursive way 
 Type of sum : T1 -> T2  T1 is n, the count of the first n numbers (int) T2 is the type of the result (int) **)

fun sum(n:int) = if n = 0 then 0 else n + sum(n - 1);
sum(5);

hd;

fun gcd(m:int, n:int) = if m = n then m
    else if m < n then gcd(n, m)
    else gcd(m - n, n);

gcd(1,20);
gcd(12,30);

 fun concat(x,y) = if x=[] then y
       else hd(x)::concat(tl(x),y);

concat ([], [1,2,3]);
concat ([],[]);
concat ([1,2],[]);


fun length(L) =
if L = nil then 0
else 1 + length(tl(L));

length([1,2,3]);

(* doubleall *)

fun doubleall(L) = if L = [] then []
else (2*hd(L)) :: doubleall (tl(L));

doubleall([1,2,3]);

(* filter_even - function that keep only the even numbers in a list *)
fun even(L) =
if L = [] then []
else 
  if hd(L) mod 2 = 0 
  then hd(L) :: even(tl(L))
else even(tl(L));

even ([1,2,3,4]);


(* sum_list - function that sum the elements of a list *)
open Math;
fun sum(L) =
    if L = [] then 0
    else hd(L) + sum(tl(L));
sum([1,2,3]);

(* reverse *)
fun reverse(L)= if L = nil then nil
else reverse(tl(L)) @ [hd(L)];

reverse([1,2,3]);


(* pattern matching *)
fun fact(0) = 1
  | fact(n) = n* fact(n-1);

fact(10);

fun length(nil) = 0
  | length (h::t) = 1+ length(t);

length([1,2,3]);

fun concat([],L) = L
  | concat(h::t, L) = h :: concat(t,L);
(* concat (h::t, L) = [h] @ concat(t,L);*)
concat ([1,2], [3,4,5]);

fun f(m,n) = if m =0 then nil else [n]::[n]::nil;

(1.2, 7);

true orelse false;

fun f(n) = if n = true then 0 else 1;

fun sum([]) = 0 | sum(h::t) = h + sum(t); 
fun sum(L) = if L = [] then 0 else hd(L) + sum(tl(L));


map;
fun f(x) = if x = 0 then 1 else 5;
map f[1,2,4];
map f;


datatype 'a BinaryTree = btempty
| bt of 'a * 'a BinaryTree * 'a BinaryTree ;
btempty;
val t1 = bt (1, btempty, btempty);
val t2 = bt (2, bt(3, btempty, btempty), bt(4, btempty, btempty));
