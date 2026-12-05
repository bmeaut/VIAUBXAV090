use std::fmt::Debug;

fn main() {
    let lgst = a_or_b("a", "bb");

    let _ = f::<1>(); // Literal.
    let _ = f::<-1>(); // Negative literal.
    let _ = f::<{ 1 + 2 }>(); // Constant expression.
    let _ = f::<C>(); // Single segment path.
    let _ = f::<{ C + 1 }>(); // Constant expression.
    let _: S<1> = f::<_>(); // Inferred const.
    //let _: S<1> = f::<{ (((_))) }>(); // Inferred const.
    println!("Hello, world! {lgst}");


    let ainst = A{ x: 42};
    gen1a(ainst);
    let ainst = A{ x: 42};
    gen1b(ainst);
    let ainst = A{ x: 42};
    gen1c(ainst);


}

fn a_or_b<'a>(x: &'a str, y: &'a str) -> &'a str {
    if x.len() > y.len() { x } else { y }
}

#[derive(Debug)]
struct A {
    x: i32,
}

trait T1 {
    fn print_x(&self);
}

impl T1 for A {
    fn print_x(&self) {
        println!("x: {}", self.x);
    }
}

fn gen1a<T: T1>(p1: T) {
    p1.print_x();
}

fn gen1b<T>(p1: T) where T: T1, Option<T>: Debug {
    p1.print_x();
}

fn gen1c(p1: impl T1){
    p1.print_x();
}



struct S<const N: i64>;
const C: i64 = 1;
fn f<const N: i64>() -> S<N> {
    S
}
