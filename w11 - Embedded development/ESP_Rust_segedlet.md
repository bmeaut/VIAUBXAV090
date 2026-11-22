# Embedded Rust ESP32-C3 labor v0.1.0

## 0. Előkészítés, bevezető

Ez a labor a Rust-alapú beágyazott fejlesztésbe kísérel meg betekintést nyújtani. A labor során telepítjük a fejlesztéshez szükséges eszközöket, elérjük, hogy tudjunk soros porton a host felé üzeneteket küldeni, majd [Embassy](https://embassy.dev/) segítségével async taskokkal egy a mikrokontrolleren futó webszerveren keresztül vezéreljük a board beépített LED-jét.

Ez a segédlet kifejezetten ESP32-C3 boardokhoz készült, viszont a koncepció azonos más gyártók és architektúrák beágyazott eszközei esetén is.

A felhasznált board az ESP32-C3 Super Mini, a lábainak kiosztása a következő:

![ESP32-C3-SM pinout](./ESP32-C3-Super-Mini-Pinout.png "Pinout")
(forrás: [lastminuteengineers.com](https://lastminuteengineers.com/esp32-c3-super-mini-pinout-reference/) )

A mai laboron számunkra leginkább a `LED_BUILTIN` (tehát a `GPIO8`) láb releváns, mivel a board beépített LED-je erre van kötve.

### Toolchain

_Kiegészítés: Az ESP32 mikrokontrollerek családjai közt változó, hogy az adott MCU család milyen architektúrával rendelkezik. Az ESP32-C\* család tagjai mind RISC-V architektúrájú magokat használnak, míg pl. az S család Xtensa alapú._

_Kiegészítés 2: Az Xtensa support egyelőre nincs mainline Rust fordítóban mivel LLVM-oldali upstreamre vár a támogatás, ezért választottam a C sorozatot._

Szükséges lesz a Rust forráskódja is, ezt a
`rustup toolchain install stable --component rust-src`
paranccsal telepíthetjük fel.

ESP32-C3 boardokat tervezünk programozni, melyek egy RISC-V maggal rendelkeznek, ezért telepítsük fel a RISC-V targetet:

`rustup target add riscv32imc-unknown-none-elf`

### Tooling

Projektek generálásához telepítsük fel az`esp-generate` eszközt:
`cargo install esp-generate --locked`

A programok feltöltéséhez az `espflash`-t:
`cargo install espflash --locked`

A debugolás támogatásához használhatnánk a `probe-rs`-t, de erre ma nem lesz szükségünk.

A konfigurációkezeléshez pedig tegyük fel az esp-config-ot:
`cargo install esp-config --features=tui --locked`

### A projekt létrehozása

Az eddigiekkel szemben a projektet most az `esp-generate` paranccsal generáljuk.
Ennek felületén az ESP32-C3 kiválasztása után válasszuk ki az `ESP32-C3-MINI-1` boardot, és kapcsoljuk be az

- `Enable unstable HAL features.`
- `Enable allocations via the esp-alloc crate.`
- `Enable Wi-Fi via the esp-radio crate.`
- `Add embassy framework support.`
lehetőségeket, majd az `s` lenyomásával generáljuk le a projektet.

Győződjünk meg róla, hogy a projekt fordítható (`cargo build`).

### A generált projekt felépítése

A generált projekt a modulra vonatkozó attribútumokkal jelzi, hogy sem standard könyvtárat, sem a Rust által biztosított main függvényt nem tudjuk/fogjuk használni. `#[panic_handler]` attribútummal szerepel a generált kódban egy függvény, amely akkor kerül végrehajtásra, ha a kód végrehajtása során pánik keletkezne.

Mivel a konfigurációs felületen kértük a Wi-Fi periféria támogatását, a projekt váza inicializálja a kontrollert. Ez még nem jelent csatlakozást/a kapcsolatok kezelését, mindössze a kontroller inicializálását.

Végül (mivel a beágyazott rendszerek jellemzően az áramforrás elvételéig futtatják a programunkat) a main task 1 másodperces intervallumokra vár (hatékonyan, a várakozások során más feladatok futhatnak).

A projekt számos clippy-hez tartozó attribútumot tartalmaz, ezek a mellékelt magyarázat alapján többnyire érthetőek, a labornak nem célja ezek bemutatása vagy kiegészítése.

A generált kódba másoljuk be az alábbi makrót:

```rust
macro_rules! mk_static {
    ($t:ty,$val:expr) => {{
        static STATIC_CELL: static_cell::StaticCell<$t> = static_cell::StaticCell::new();
        #[deny(unused_attributes)]
        let x = STATIC_CELL.uninit().write(($val));
        x
    }};
}
```

A projekt összeállítása során a következő `use` direktívák lehetnek szükségesek:
```rust
use core::sync::atomic::{AtomicBool, Ordering};
use embassy_executor::Spawner;
use embassy_net::{DhcpConfig, Runner, Stack, StackResources};
use embassy_time::{Duration, Timer};
use esp_hal::clock::CpuClock;
use esp_hal::gpio::{Level, Output, OutputConfig};
use esp_hal::peripherals::GPIO8;
use esp_hal::rng::Rng;
use esp_hal::timer::timg::TimerGroup;
use esp_println::println;
use esp_radio::wifi::{sta::StationConfig, AuthenticationMethodConfig, Config, Interface, WifiController};
use picoserve::response::File;
use picoserve::routing;
use picoserve::routing::post;
```
A picoserve-re hivatkozó sorok hozzáadásával érdemes a 4. lépésig várni.

## 1. Hello World

A részfeladat célja a soros portos kommunikáció beállítása, és kipróbálása a fejlesztésre használt gép és a mikrokontroller közt.

A legtöbb MCU-hoz megvásárolható fejlesztői készlet USB-n programozható, és a futó kód egy USB felett emulált soros porton képes a hosttal rendkívül egyszerűen kommunikálni. Ezen a laboron az [esp-println](https://docs.rs/esp-println/latest/esp_println/) használata mellett döntöttem annak egyszerűsége miatt.

Adjuk hozzá a projekthez a függőséget:

```toml
esp-println = { version = "0.18.0", features = ["esp32c3"] }
```

És egészítsük ki a main függvényünket, hogy az a korábbi, csak várakozásokat tartalmazó loop helyett ezt tartalmazza:

```rust
let mut counter = 0;

loop {
    Timer::after(Duration::from_secs(1)).await;
    println!("Hello, world! {counter}");
    counter += 1;
}
```

Végül töltsük fel a kódot: `cargo run`

Ha minden jól ment, lefordul a kód, az espflash feltölti, és átáll monitor módba, ahol láthatjuk a println!-jeink kimenetét.

Ebben az esetben a rengeteg automatizáció elrejti a soros port inicializációját, a baud-rate beállítását, és egy monitor elindítását a hoston. 

## 2. Villogjon a beépített LED

A cél rendkívül egyszerű, készítsünk egy olyan taskot, amely felváltva képes le- és felkapcsolni a beépített LED-et.

Ehhez hozzunk létre egy új embassy taskot:

```rust
#[embassy_executor::task]
async fn led_blink(pin: GPIO8::<'static>) {
    let mut led_state = 1;
    let mut led_pin = Output::new(pin, Level::Low, OutputConfig::default());
    loop {
        Timer::after(Duration::from_secs(1)).await;
        if led_state == 1 {
            led_pin.set_low();
            led_state = 0;
        } else {
            led_pin.set_high();
            led_state = 1;
        }
    }
}
```
Majd használjuk a main függvényben rendelkezésre álló spawnert, és indítsuk el:
```rust
spawner.spawn(led_blink(peripherals.GPIO8).expect("Failed to spawn led_blink!"));
```

Ekkor a másodpercenkénti kiírás, és a led villogtatása látszólag egyszerre fog futni (kooperatív ütemezés történik).

## 3. Csatlakozzunk Wi-Fi-re

Csatlakozzunk a Wi-Fi hálóra a `GG-Dev` SSID-val, és `lloollooll` jelszóval (vegyünk fel két konstanst ezeknek).

A csatlakozáshoz szükségünk lesz egy konfigurációra, ami tartalmazza az SSID-t, jelszót, és alapbeállításokat (jelen esetben pl. azt, hogy állomás (station) módban (tehát nem AP-ként), IPv4-et tervezünk használni, és DHCP-vel szeretnénk IP-t és hálózati beállításokat kapni).
Ezt a későbbiekben kiszervezhetjük függvénybe, de jelenleg a legegyszerűbb módot választva ez kerülhet rögtön a Wi-Fi kontroller inicializálása alá. Az `_wifi_interface`, és minden egyéb eddig nem, de mostantól használt változó nevéből eltávolíthatjuk a kezdeti `_`-t.

```rust
let rng = Rng::new();
let net_seed = rng.random() as u64 | ((rng.random() as u64) << 32);

let net_config = embassy_net::Config::dhcpv4(DhcpConfig::default());

println!("Configuring Wi-Fi station for SSID \"{}\"", SSID);
let station_config = Config::Station(
    StationConfig::default()
        .with_ssid(SSID.try_into().unwrap())
        .with_authentication(AuthenticationMethodConfig::Wpa2Personal(
            PASSWORD.try_into().expect("Password length is valid"),
        ))
);
wifi_controller
    .set_config(&station_config)
    .expect("Failed to set Wi-Fi config");

let (stack, runner) = embassy_net::new(
    _wifi_interface,
    net_config,
    mk_static!(StackResources<3>, StackResources::<3>::new()),
    net_seed,
);
```

Ahhoz, hogy a hálózat szempontjából számunkra _érdektelen_ (tehát alapvetőnek tekintett) funkciói (pl. dhcp, hálózati események kezelése) működjenek, a háttérben futtatnunk kell a hálózati stack `run` függvényét. Ehhez (mivel az Embassy nem használ heap allokációt, így nem is képes az inline async blokkok spawn-olására), létre kell hoznunk az alábbi rendkívül rövid taskot:

```rust
#[embassy_executor::task]
async fn net_task(mut runner: Runner<'static, Interface>) {
    runner.run().await
}
```


Szükségünk lesz egy olyan taskra is, ami újra tud csatlakozni, ha elvesztenénk a kapcsolatot:
```rust
#[embassy_executor::task]
async fn connection(mut controller: WifiController<'static>) {

    loop {
        println!("Connecting to Wi-Fi...");
        match controller.connect_async().await {
            Ok(info) => {
                println!("Wi-Fi connected: {:?}", info);
                let reason = controller.wait_for_disconnect_async().await;
                println!("Wi-Fi disconnected: {:?}", reason);
            }
            Err(e) => {
                println!("Failed to connect to Wi-Fi: {:?}", e);
            }
        }
        Timer::after(Duration::from_secs(5)).await;
    }
}
```
És célszerű, ha meg tudjuk várni a csatlakozást:

```rust
async fn wait_for_connection(stack: Stack<'_>) {
    println!("Waiting for link to be up");
    loop {
        if stack.is_link_up() {
            break;
        }
        Timer::after(Duration::from_millis(500)).await;
    }

    println!("Waiting to get IP address...");
    loop {
        if let Some(config) = stack.config_v4() {
            println!("Got IP: {}", config.address);
            break;
        }
        Timer::after(Duration::from_millis(500)).await;
    }
}
```

Végül ha megvannak a kapcsolat fenntartásáért felelős taskok, indítsuk el őket.

```rust
spawner.spawn(connection(wifi_controller).unwrap());
spawner.spawn(net_task(runner).unwrap());

wait_for_connection(stack).await;
```

Ha a program fordítható, töltsük is fel, és várjuk meg a csatlakozással kapcsolatos üzeneteket.

A megoldás az egyszerűség kedvéért nem kezel minden edge case-t. Ha valaki szeretne teljes képet a Wi-Fi kapcsolat fenntartásához szükséges feladatokról, ajánlom a következő guide-ot: [impl Rust for ESP32 | Connecting Wi-Fi](https://esp32.implrust.com/wifi/embassy/connecting-wifi.html)


## 4. Webszerver

Mivel webes felületről szeretnénk vezérelni a beépített LED-et, szükségünk lesz egy webszerverre. Az eddigiekben már használt `axum` sajnos nem támogatja a `#![no_std]` környezeteket, viszont a `picoserve` pont erre készült, erős `axum` inspirációval.

Adjuk hozzá a függőségeinkhez:
`picoserve = { version = "0.21.0", features = ["embassy"] }`

Majd készítsük el a future-t, ami futtathatja majd a szervert. Mivel jellemzően több példányt is célszerű futtatni (pl. ikon/scriptek/css együttes kiszolgálásához), a pool_size paraméterben adjuk meg a maximális párhuzamosan futó példányok számát ([docs](https://docs.rs/embassy-executor/latest/embassy_executor/attr.task.html)). Hozzunk létre egy konstanst, amely tárolja, hány párhuzamos webszerver task futhat egyszerre: 
```rust
const WEB_TASK_POOL_SIZE: usize = 2;

```

```rust
#[embassy_executor::task(pool_size = WEB_TASK_POOL_SIZE)]
async fn web_task(
    task_id: usize,
    stack: embassy_net::Stack<'static>) -> ! {    

    let app = picoserve::Router::new().route("/", picoserve::routing::get(|| async move { "Hello World" }));

    let port = 80;
    let mut tcp_rx_buffer = [0; 1024];
    let mut tcp_tx_buffer = [0; 1024];
    let mut http_buffer = [0; 2048];

    picoserve::Server::new(&app, &picoserve::Config::const_default(), &mut http_buffer)
        .listen_and_serve(task_id, stack, port, &mut tcp_rx_buffer, &mut tcp_tx_buffer)
        .await
        .into_never()
}
```
Majd indítsunk is el ennyi példányt a main-ben:

```rust
for task_id in 0..WEB_TASK_POOL_SIZE {
    spawner.spawn(web_task(task_id, stack).unwrap());
}
```

A picoserve dokumentációjában nem találtok taskonként létrehozott router példányokat (statikus terület+referencia a javasolt megoldás), viszont mivel a megfelelő segédstruktúrákhoz szükség lenne nightly Rust-ra, ezt a megoldást választottam, mert jóval egyszerűbb, és az ezzel járó extra memóriahasználat minimális.

Ezek után már tudunk csatlakozni a Wi-Fi-hez, és (ha azok is ugyanahhoz a Wi-Fi-hez vannak csatlakoztatva) a telefonunkkal/laptopunkkal ki tudjuk próbálni a Hello World-öt visszaadó endpointot.

## 5. A LED kapcsolása a webszerver segítségével

A be- és kikapcsoláshoz szükségünk lesz egy-egy új route-ra (lehetne közös is paraméterrel, viszont így egyszerűbb). 

Mivel a periféria megosztása a taskok közt nehézkes lenne, a LED állapotát egy atomikus bool értékben célszerű tárolni, a két handler ezeket állítja:

Globálisan:
```rust
static LED_STATE: AtomicBool = AtomicBool::new(false);
```
A két új handler:
```rust
.route("/on", post(|| async move {
    LED_STATE.store(true, Ordering::Relaxed);
}))
.route("/off", post(|| async move {
    LED_STATE.store(false, Ordering::Relaxed);
}));
```

Valahogyan a LED_STATE-et kénytelenek leszünk a pin állapotára varázsolni. Szerencsére már van egy olyan taskunk, ami a LED pin-jét állítja. Nevezzük át, majd módosítsuk a `led_blink` taskot:
```rust
#[embassy_executor::task]
async fn led_update(pin: GPIO8::<'static>) {
    let mut led_pin = Output::new(pin, Level::Low, OutputConfig::default());
    loop {
        Timer::after(Duration::from_millis(50)).await;
        let led_state = LED_STATE.load(Ordering::Relaxed);
        if led_state {
            led_pin.set_low();
        }else{
            led_pin.set_high();
        }
    }
}

```
A bool értékéhez képest fordítva állítunk be high és low értéket, mert a LED alacsony aktív vezérlést igényel.

Ezen a ponton a LED-et lehet kapcsolni a mikrokontroller API-járól, viszont szebb lenne, ha lennének erre gombjaink. Ehhez már csak egy olyan weboldalra lenne szükség, amiről tudjuk hívogatni az imént hozzáadott végpontokat.

Ha a "/" route-on egy HTML oldalt szolgálunk ki, ez egészen egyszerűen lehetséges is. A gyakorlat dokumentációval segített részeként szándékosan kerülöm a JavaScript használatát, ezért formokat használunk az API hívására, viszont a másik két route-nál szeretném, ha a weboldal visszajutna az eredeti állapotába, ezért beszúrtam 1-1 átirányítást.

```rust
let app = picoserve::Router::new()
    .route(
        "/",
        routing::get_service(File::html(
            "<body>
                <form action=\"/on\" method=\"post\">
                    <input type=\"submit\" value=\"On\">
                </form>
                <form action=\"/off\" method=\"post\">
                    <input type=\"submit\" value=\"Off\">
                </form>
            </body>",
        )),
    )
    .route(
        "/on",
        post(|| async move {
            LED_STATE.store(true, Ordering::Relaxed);
            picoserve::response::Redirect::to("/")
        }),
    )
    .route(
        "/off",
        post(|| async move {
            LED_STATE.store(false, Ordering::Relaxed);
            picoserve::response::Redirect::to("/")
        }),
    );
```

Ezzel a labor fő részének végére értünk.


# Kiegészítések

Az interneten elérhető több segédlet is embassy+esp32 témakörben, ezek közül kiemelném az [impl Rust for ESP32](https://esp32.implrust.com/index.html)-t, mivel bár néhány helyen régebbi könyvtárakat használ, jellemzően nem rosszak a megoldások. A labor során törekedtem az egyszerű megoldások alkalmazására, így ezen az oldalon elképzelhető, hogy _szebb_ megoldásokat találtok.

Sajnos az embedded Rust terület még mindig elég új, és többször is találkoztam teljesen AI-slop blogpostokkal, amik hasonló stacken építenek teljesen működésképtelen megoldásokat. Ezek jellemzően felismerhetők az LLM kedvenc emojik széles körű, és indokolatlan használatából.

Egy a további feladatokhoz hasznos átalakítás: a hosszú inline HTML string kicsit kulturáltabb alternatívája, ha egy, az `src` mappában létrehozott `index.html` nevű fájlt az
```rust
include_str!("index.html")
```
segítségével töltünk be.

Az eddigi alkotásunk remek, viszont sajnos weben nem látjuk, hogy épp mi a helyzet a LED-del. A további feladatok megoldásához elképzelhető, hogy elkerülhetetlen lesz JavaScript használata.

Hogy ez változhasson, a laboron csak jelenlétben megszerezhető 1+1+2 pluszpont:

Az első +pont megszerezhető, ha az oldal polling használatával meg tudja szerezni, és jelzi az állapotot. Ennek működnie kell több felhasználó esetén is.

A második pluszpont megszerezhető, ha az oldal jobban néz ki, mint az általam mutatott megoldás, és mutatja a (kb.) aktuális állapotot.

A maradék két pluszpont megszerezhető, ha az app WebSocketen keresztül képes jelezni az állapotváltozásokat.

**Az extra feladatok megoldásához szükség lehet a `WEB_TASK_POOL_SIZE` növelésére, és a `StackResources<3>` kifejezés 3-as értékének felülvizsgálata (ez a 2 web task és a DHCP számára elegendő).**