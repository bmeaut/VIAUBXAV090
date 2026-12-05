use std::{cell::RefCell, rc::{Rc, Weak}};

fn main() {    

    let b1 = Box::new(42);

    let rc1 = Rc::new(1);
    println!("rc1 ref count {}", Rc::strong_count(&rc1));
    {
        println!("rc1 weak ref count {}", Rc::weak_count(&rc1));
        let rc2 =  Rc::downgrade(&rc1);
        println!("rc1 ref count {}", Rc::strong_count(&rc1));
        println!("rc1 weak ref count {}", Rc::weak_count(&rc1));

        let rc2upg = Weak::upgrade(&rc2);
    }

    println!("rc1 ref count {}", Rc::strong_count(&rc1));


    let im1 = RefCell::new(42);
    *im1.borrow_mut() += 42;

    println!("RefCell value {}", im1.borrow());

    let inrc = Rc::new(RefCell::new(42));
    *inrc.borrow_mut() += 42;


    let mut map1 = HashMap::new();

    map1.insert(String::from("J"), 42);
    map1.insert(String::from("J2"), 84);

    for(key, value) in &map1 {
        println!("key: {}, value: {}", key, value);
    }

    let ref1 = map1.entry(String::from("J")).or_insert(42);
    //let ref2 = map1.entry(String::from("J")).or_insert(42);
    *ref1 += 42;


    println!("Hello, world!");
}
