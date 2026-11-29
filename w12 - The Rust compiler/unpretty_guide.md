# Néhány parancs, amivel megnézhetjük a fordító belső reprezentációját

## Rust reprezentációkhoz

### HIR

```
cargo rustc -- -Z unpretty="hir"
```

### HIR Tree

```
cargo rustc -- -Z unpretty="hir-tree"
```

### THIR

```
cargo rustc -- -Z unpretty="thir-flat"
```

### THIR tree

```
cargo rustc -- -Z unpretty="thir-tree"
```

### MIR

```
cargo rustc -- -Z unpretty="mir"
```

## LLVM-IR kinyeréséhez

```
cargo rustc -- --emit=llvm-ir
```
