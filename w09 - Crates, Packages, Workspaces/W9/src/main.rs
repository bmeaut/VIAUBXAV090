use std::{fmt::Error};

use axum::{Router, body::{Body, to_bytes}, http::Request, routing::{Route, get, post}};
use tokio::{io::{self, AsyncReadExt, AsyncWriteExt}, sync::oneshot};


#[tokio::main]
async fn main() -> Result<(), Error> {
    println!("Hello, world!");

    // let rt = tokio::runtime::Runtime::new().unwrap();

    // //rt.block_on(async1());
    // rt.block_on(async move{
    //     async1().await;
    // });


    async1().await;


    _ = tokio::spawn(async move{
        let app = Router::<()>::new()
            .route("/", post(|req: Request<Body>| async {
                let body = req.into_body();
                let bytes = to_bytes(body, 2048).await.unwrap();
                let as_string = String::from_utf8(bytes.to_vec()).unwrap();
                as_string
            }))
            .route("/", get(|| async{
                "Hello world!"
            }));
        
        let listener = tokio::net::TcpListener::bind("0.0.0.0:3000").await.unwrap();

        axum::serve(listener, app).await.unwrap();
    }).await;
    

    //race().await;

    //tokio::spawn(listener());

    //client().await;


    Ok(())

}

async fn listener(){
    let ls1 = tokio::net::TcpListener::bind("0.0.0.0:4242").await.unwrap();
    loop {
        let (mut socket, _) = ls1.accept().await.unwrap();

        tokio::spawn(async move{
            let (mut read, mut write) = socket.split();

            if tokio::io::copy(&mut read, &mut write).await.is_err(){
                print!("Failed to copy stream!");
            };
        });
    }
}

async fn client(){
    let s1 = tokio::net::TcpStream::connect("127.0.0.1:4242").await.unwrap();
    let (mut rd, mut wr) = io::split(s1);

    tokio::spawn(async move{
        wr.write_all(b"Msg1").await.unwrap();
        wr.write_all(b"Msg2").await.unwrap();
        wr.write_all(b"Hello!").await.unwrap();
        wr.write_all(b"Bye!").await.unwrap();

        wr.shutdown().await.unwrap();
    });

    let mut buf = vec![0;128];

    loop {
        let n = rd.read(&mut buf).await.unwrap();

        if n == 0 {
            break;
        }


        print!("Received {:?}", &buf[0..n]);
    }
}


async fn race() -> Result<(), Error>{
    let (tx1, rx1) = oneshot::channel();
    let (tx2, rx2) = oneshot::channel();

    let t1jh = tokio::spawn(async move{
        _ = tx1.send("Hello T1");
    });

    let t2jh = tokio::spawn(async move{
        _ = tx2.send("Hello T2");
    });

    tokio::select! {
        val = rx1 => {
            println!("RX1 received {}!", val.unwrap());
        }
        val = rx2 =>{
            println!("RX2 received {}!", val.unwrap());
        }
    }

    t1jh.await;
    t2jh.await;

    Ok(())

}



async fn async1(){
    let a1 = async move{
        println!("Hello from async block!");
    };
    

    a1.await;
}
