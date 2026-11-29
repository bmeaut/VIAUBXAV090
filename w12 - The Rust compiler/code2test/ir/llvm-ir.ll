; ModuleID = 'cgtr85i6evmkqdof4zcxn4akr'
source_filename = "cgtr85i6evmkqdof4zcxn4akr"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private unnamed_addr constant <{ [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @_RNSNvYNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0INtNtNtCs4w6wSQ44pgp_4core3ops8function6FnOnceuE9call_once6vtableCs9iuE0Ahc30k_9code2test, ptr @_RNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0Cs9iuE0Ahc30k_9code2test, ptr @_RNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0Cs9iuE0Ahc30k_9code2test }>, align 8
@alloc_806c13c7682962bbd029107620e823a9 = private unnamed_addr constant [12 x i8] c"src/main.rs\00", align 1
@alloc_abe2f211761134555e462cba925c521c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_806c13c7682962bbd029107620e823a9, [16 x i8] c"\0B\00\00\00\00\00\00\00\07\00\00\00\0F\00\00\00" }>, align 8
@alloc_bfcf5948424f79c4e33b914fea643952 = private unnamed_addr constant [19 x i8] c"\0DHello, world \C0\02!\0A\00", align 1
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; <core::fmt::rt::Argument>::new_display::<i32>
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RINvMNtNtCs4w6wSQ44pgp_4core3fmt2rtNtB3_8Argument11new_displaylECs9iuE0Ahc30k_9code2test(ptr sret([16 x i8]) align 8 %_0, ptr align 4 %x) unnamed_addr #0 !dbg !9 {
start:
  %_2 = alloca [16 x i8], align 8
  store ptr %x, ptr %_2, align 8, !dbg !17
  %0 = getelementptr inbounds i8, ptr %_2, i64 8, !dbg !17
  store ptr @_RNvXs9_NtNtNtCs4w6wSQ44pgp_4core3fmt3num3implNtB9_7Display3fmt, ptr %0, align 8, !dbg !17
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_2, i64 16, i1 false), !dbg !18
  ret void, !dbg !19
}

; <core::fmt::Arguments>::new::<19, 1>
; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @_RINvMs3_NtCs4w6wSQ44pgp_4core3fmtNtB6_9Arguments3newKj13_Kj1_ECs9iuE0Ahc30k_9code2test(ptr %template, ptr align 8 %args) unnamed_addr #0 !dbg !20 {
start:
  %0 = insertvalue { ptr, ptr } poison, ptr %template, 0, !dbg !23
  %1 = insertvalue { ptr, ptr } %0, ptr %args, 1, !dbg !23
  ret { ptr, ptr } %1, !dbg !23
}

; std::rt::lang_start::<()>
; Function Attrs: nonlazybind uwtable
define hidden i64 @_RINvNtCsardyTBfOs5o_3std2rt10lang_startuECs9iuE0Ahc30k_9code2test(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !24 {
start:
  %_7 = alloca [8 x i8], align 8
  store ptr %main, ptr %_7, align 8, !dbg !28
; call std::rt::lang_start_internal
  %_0 = call i64 @_RNvNtCsardyTBfOs5o_3std2rt19lang_start_internal(ptr %_7, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !29
  ret i64 %_0, !dbg !30
}

; std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
; Function Attrs: noinline nonlazybind uwtable
define internal void @_RINvNtNtCsardyTBfOs5o_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs9iuE0Ahc30k_9code2test(ptr %f) unnamed_addr #2 !dbg !31 {
start:
  %_2 = alloca [0 x i8], align 1
; call <fn() as core::ops::function::FnOnce<()>>::call_once
  call void @_RNvYFEuINtNtNtCs4w6wSQ44pgp_4core3ops8function6FnOnceuE9call_onceCs9iuE0Ahc30k_9code2test(ptr %f), !dbg !35
  call void asm sideeffect "", "~{memory}"(), !dbg !36, !srcloc !42
  ret void, !dbg !43
}

; std::rt::lang_start::<()>::{closure#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0Cs9iuE0Ahc30k_9code2test(ptr align 8 %_1) unnamed_addr #0 !dbg !44 {
start:
  %_4 = load ptr, ptr %_1, align 8, !dbg !46
; call std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  call void @_RINvNtNtCsardyTBfOs5o_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs9iuE0Ahc30k_9code2test(ptr %_4), !dbg !47
; call <() as std::process::Termination>::report
  %self = call i8 @_RNvXsU_NtCsardyTBfOs5o_3std7processuNtB5_11Termination6reportCs9iuE0Ahc30k_9code2test(), !dbg !48
  %_0 = zext i8 %self to i32, !dbg !49
  ret i32 %_0, !dbg !62
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNSNvYNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0INtNtNtCs4w6wSQ44pgp_4core3ops8function6FnOnceuE9call_once6vtableCs9iuE0Ahc30k_9code2test(ptr %_1) unnamed_addr #0 !dbg !63 {
start:
  %_2 = alloca [0 x i8], align 1
  %0 = load ptr, ptr %_1, align 8, !dbg !68
; call <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
  %_0 = call i32 @_RNvYNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0INtNtNtCs4w6wSQ44pgp_4core3ops8function6FnOnceuE9call_onceCs9iuE0Ahc30k_9code2test(ptr %0), !dbg !68
  ret i32 %_0, !dbg !68
}

; code2test::main
; Function Attrs: nonlazybind uwtable
define hidden void @_RNvCs9iuE0Ahc30k_9code2test4main() unnamed_addr #1 !dbg !69 {
start:
  %_8 = alloca [16 x i8], align 8
  %args = alloca [16 x i8], align 8
  %ans = alloca [4 x i8], align 4
  %0 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 41, i32 1), !dbg !72
  %_2.0 = extractvalue { i32, i1 } %0, 0, !dbg !72
  %_2.1 = extractvalue { i32, i1 } %0, 1, !dbg !72
  br i1 %_2.1, label %panic, label %bb1, !dbg !72

bb1:                                              ; preds = %start
  store i32 %_2.0, ptr %ans, align 4, !dbg !72
; call <core::fmt::rt::Argument>::new_display::<i32>
  call void @_RINvMNtNtCs4w6wSQ44pgp_4core3fmt2rtNtB3_8Argument11new_displaylECs9iuE0Ahc30k_9code2test(ptr sret([16 x i8]) align 8 %_8, ptr align 4 %ans), !dbg !73
  %1 = getelementptr inbounds nuw [16 x i8], ptr %args, i64 0, !dbg !73
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %1, ptr align 8 %_8, i64 16, i1 false), !dbg !73
; call <core::fmt::Arguments>::new::<19, 1>
  %2 = call { ptr, ptr } @_RINvMs3_NtCs4w6wSQ44pgp_4core3fmtNtB6_9Arguments3newKj13_Kj1_ECs9iuE0Ahc30k_9code2test(ptr @alloc_bfcf5948424f79c4e33b914fea643952, ptr align 8 %args), !dbg !78
  %_4.0 = extractvalue { ptr, ptr } %2, 0, !dbg !78
  %_4.1 = extractvalue { ptr, ptr } %2, 1, !dbg !78
; call std::io::stdio::_print
  call void @_RNvNtNtCsardyTBfOs5o_3std2io5stdio6__print(ptr %_4.0, ptr %_4.1), !dbg !81
  ret void, !dbg !82

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCs4w6wSQ44pgp_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_abe2f211761134555e462cba925c521c) #8, !dbg !72
  unreachable, !dbg !72
}

; <() as std::process::Termination>::report
; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_RNvXsU_NtCsardyTBfOs5o_3std7processuNtB5_11Termination6reportCs9iuE0Ahc30k_9code2test() unnamed_addr #0 !dbg !83 {
start:
  ret i8 0, !dbg !85
}

; <fn() as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_RNvYFEuINtNtNtCs4w6wSQ44pgp_4core3ops8function6FnOnceuE9call_onceCs9iuE0Ahc30k_9code2test(ptr %_1) unnamed_addr #0 !dbg !86 {
start:
  %_2 = alloca [0 x i8], align 1
  call void %_1(), !dbg !87
  ret void, !dbg !87
}

; <std::rt::lang_start<()>::{closure#0} as core::ops::function::FnOnce<()>>::call_once
; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_RNvYNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0INtNtNtCs4w6wSQ44pgp_4core3ops8function6FnOnceuE9call_onceCs9iuE0Ahc30k_9code2test(ptr %0) unnamed_addr #0 personality ptr @rust_eh_personality !dbg !88 {
start:
  %_2 = alloca [0 x i8], align 1
  %_1 = alloca [8 x i8], align 8
  store ptr %0, ptr %_1, align 8
; call std::rt::lang_start::<()>::{closure#0}
  %_0 = call i32 @_RNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0Cs9iuE0Ahc30k_9code2test(ptr align 8 %_1), !dbg !89
  br label %bb1, !dbg !89

bb1:                                              ; preds = %start
  ret i32 %_0, !dbg !89

bb3:                                              ; No predecessors!
  unreachable

bb4:                                              ; No predecessors!
  unreachable
}

; <i32 as core::fmt::Display>::fmt
; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_RNvXs9_NtNtNtCs4w6wSQ44pgp_4core3fmt3num3implNtB9_7Display3fmt(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; std::rt::lang_start_internal
; Function Attrs: nonlazybind uwtable
declare i64 @_RNvNtCsardyTBfOs5o_3std2rt19lang_start_internal(ptr, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32) #4

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_RNvNtNtCs4w6wSQ44pgp_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8) unnamed_addr #5

; std::io::stdio::_print
; Function Attrs: nonlazybind uwtable
declare void @_RNvNtNtCsardyTBfOs5o_3std2io5stdio6__print(ptr, ptr) unnamed_addr #1

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #6

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
; call std::rt::lang_start::<()>
  %4 = call i64 @_RINvNtCsardyTBfOs5o_3std2rt10lang_startuECs9iuE0Ahc30k_9code2test(ptr @_RNvCs9iuE0Ahc30k_9code2test4main, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "target-cpu"="x86-64" }
attributes #8 = { noreturn }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.ident = !{!6}
!llvm.dbg.cu = !{!7}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 7, !"PIE Level", i32 2}
!2 = !{i32 2, !"RtLibUseGOT", i32 1}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"Dwarf Version", i32 4}
!5 = !{i32 2, !"Debug Info Version", i32 3}
!6 = !{!"rustc version 1.102.0-nightly (6c709eb42 2026-11-25)"}
!7 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !8, producer: "clang LLVM (rustc version 1.102.0-nightly (6c709eb42 2026-11-25))", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "src/main.rs/@/cgtr85i6evmkqdof4zcxn4akr", directory: "/mnt/c/Git/intro_to_rust/w12 - The Rust compiler (rustc)/code2test")
!9 = distinct !DISubprogram(name: "new_display<i32>", linkageName: "_RINvMNtNtCs4w6wSQ44pgp_4core3fmt2rtNtB3_8Argument11new_displaylECs9iuE0Ahc30k_9code2test", scope: !11, file: !10, line: 89, type: !15, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!10 = !DIFile(filename: "library/core/src/fmt/rt.rs", directory: "/rustc/6c709eb428d472a3c3d93681c1ba37d44a1c27cf", checksumkind: CSK_MD5, checksum: "f03333f1e0f72e96e1911387c755e384")
!11 = !DINamespace(name: "Argument", scope: !12)
!12 = !DINamespace(name: "rt", scope: !13)
!13 = !DINamespace(name: "fmt", scope: !14)
!14 = !DINamespace(name: "core", scope: null)
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 47, column: 17, scope: !9)
!18 = !DILocation(line: 44, column: 9, scope: !9)
!19 = !DILocation(line: 91, column: 6, scope: !9)
!20 = distinct !DISubprogram(name: "new<19, 1>", linkageName: "_RINvMs3_NtCs4w6wSQ44pgp_4core3fmtNtB6_9Arguments3newKj13_Kj1_ECs9iuE0Ahc30k_9code2test", scope: !22, file: !21, line: 796, type: !15, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!21 = !DIFile(filename: "library/core/src/fmt/mod.rs", directory: "/rustc/6c709eb428d472a3c3d93681c1ba37d44a1c27cf", checksumkind: CSK_MD5, checksum: "eb9aaf2916ea237f4a9ff3a55db1dcc1")
!22 = !DINamespace(name: "Arguments", scope: !13)
!23 = !DILocation(line: 802, column: 6, scope: !20)
!24 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_RINvNtCsardyTBfOs5o_3std2rt10lang_startuECs9iuE0Ahc30k_9code2test", scope: !26, file: !25, line: 199, type: !15, scopeLine: 199, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!25 = !DIFile(filename: "library/std/src/rt.rs", directory: "/rustc/6c709eb428d472a3c3d93681c1ba37d44a1c27cf", checksumkind: CSK_MD5, checksum: "1ca814dd8a8df910f905fe83b6bafc35")
!26 = !DINamespace(name: "rt", scope: !27)
!27 = !DINamespace(name: "std", scope: null)
!28 = !DILocation(line: 206, column: 10, scope: !24)
!29 = !DILocation(line: 205, column: 5, scope: !24)
!30 = !DILocation(line: 211, column: 2, scope: !24)
!31 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_RINvNtNtCsardyTBfOs5o_3std3sys9backtrace28___rust_begin_short_backtraceFEuuECs9iuE0Ahc30k_9code2test", scope: !33, file: !32, line: 162, type: !15, scopeLine: 162, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!32 = !DIFile(filename: "library/std/src/sys/backtrace.rs", directory: "/rustc/6c709eb428d472a3c3d93681c1ba37d44a1c27cf", checksumkind: CSK_MD5, checksum: "0469076862be40bd9e65965440a24fae")
!33 = !DINamespace(name: "backtrace", scope: !34)
!34 = !DINamespace(name: "sys", scope: !27)
!35 = !DILocation(line: 166, column: 18, scope: !31)
!36 = !DILocation(line: 491, column: 5, scope: !37, inlinedAt: !40)
!37 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_RINvNtCs4w6wSQ44pgp_4core4hint9black_boxuECs9iuE0Ahc30k_9code2test", scope: !39, file: !38, line: 490, type: !15, scopeLine: 490, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!38 = !DIFile(filename: "library/core/src/hint.rs", directory: "/rustc/6c709eb428d472a3c3d93681c1ba37d44a1c27cf", checksumkind: CSK_MD5, checksum: "db6a603794200e30db8230aef82bbe25")
!39 = !DINamespace(name: "hint", scope: !14)
!40 = !DILocation(line: 169, column: 5, scope: !41)
!41 = distinct !DILexicalBlock(scope: !31, file: !32, line: 166, column: 5)
!42 = !{i64 5305212324731117}
!43 = !DILocation(line: 172, column: 2, scope: !31)
!44 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_RNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0Cs9iuE0Ahc30k_9code2test", scope: !45, file: !25, line: 206, type: !15, scopeLine: 206, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!45 = !DINamespace(name: "lang_start", scope: !26)
!46 = !DILocation(line: 206, column: 70, scope: !44)
!47 = !DILocation(line: 206, column: 18, scope: !44)
!48 = !DILocation(line: 206, column: 76, scope: !44)
!49 = !DILocation(line: 596, column: 9, scope: !50, inlinedAt: !56)
!50 = distinct !DISubprogram(name: "as_i32", linkageName: "_RNvMs8_NtNtNtNtCsardyTBfOs5o_3std3sys7process4unix6commonNtB5_8ExitCode6as_i32Cs9iuE0Ahc30k_9code2test", scope: !52, file: !51, line: 595, type: !15, scopeLine: 595, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!51 = !DIFile(filename: "library/std/src/sys/process/unix/common.rs", directory: "/rustc/6c709eb428d472a3c3d93681c1ba37d44a1c27cf", checksumkind: CSK_MD5, checksum: "65323086fb9a7be4bf69cfc7ad98f78b")
!52 = !DINamespace(name: "ExitCode", scope: !53)
!53 = !DINamespace(name: "common", scope: !54)
!54 = !DINamespace(name: "unix", scope: !55)
!55 = !DINamespace(name: "process", scope: !34)
!56 = !DILocation(line: 2304, column: 16, scope: !57, inlinedAt: !61)
!57 = distinct !DISubprogram(name: "to_i32", linkageName: "_RNvMsO_NtCsardyTBfOs5o_3std7processNtB5_8ExitCode6to_i32Cs9iuE0Ahc30k_9code2test", scope: !59, file: !58, line: 2303, type: !15, scopeLine: 2303, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!58 = !DIFile(filename: "library/std/src/process.rs", directory: "/rustc/6c709eb428d472a3c3d93681c1ba37d44a1c27cf", checksumkind: CSK_MD5, checksum: "62f3d0f38666c0467eafc3f9001fdca3")
!59 = !DINamespace(name: "ExitCode", scope: !60)
!60 = !DINamespace(name: "process", scope: !27)
!61 = !DILocation(line: 206, column: 85, scope: !44)
!62 = !DILocation(line: 206, column: 93, scope: !44)
!63 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_RNSNvYNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0INtNtNtCs4w6wSQ44pgp_4core3ops8function6FnOnceuE9call_once6vtableCs9iuE0Ahc30k_9code2test", scope: !65, file: !64, line: 250, type: !15, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!64 = !DIFile(filename: "library/core/src/ops/function.rs", directory: "/rustc/6c709eb428d472a3c3d93681c1ba37d44a1c27cf", checksumkind: CSK_MD5, checksum: "8d1b9e891a36488dff0a838b4ba6bfdf")
!65 = !DINamespace(name: "FnOnce", scope: !66)
!66 = !DINamespace(name: "function", scope: !67)
!67 = !DINamespace(name: "ops", scope: !14)
!68 = !DILocation(line: 250, column: 5, scope: !63)
!69 = distinct !DISubprogram(name: "main", linkageName: "_RNvCs9iuE0Ahc30k_9code2test4main", scope: !71, file: !70, line: 6, type: !15, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !7, templateParams: !16)
!70 = !DIFile(filename: "src/main.rs", directory: "/mnt/c/Git/intro_to_rust/w12 - The Rust compiler (rustc)/code2test", checksumkind: CSK_MD5, checksum: "8b055345d998cd3ee65c6bcb1e6e2ff0")
!71 = !DINamespace(name: "code2test", scope: null)
!72 = !DILocation(line: 7, column: 15, scope: !69)
!73 = !DILocation(line: 9, column: 5, scope: !74)
!74 = !DILexicalBlockFile(scope: !75, file: !70, discriminator: 0)
!75 = distinct !DILexicalBlock(scope: !77, file: !76, line: 148, column: 28)
!76 = !DIFile(filename: "library/std/src/macros.rs", directory: "/rustc/6c709eb428d472a3c3d93681c1ba37d44a1c27cf", checksumkind: CSK_MD5, checksum: "49fb2ff42e1de3d1920de893a2392c24")
!77 = distinct !DILexicalBlock(scope: !69, file: !70, line: 7, column: 5)
!78 = !DILocation(line: 9, column: 5, scope: !79)
!79 = !DILexicalBlockFile(scope: !80, file: !70, discriminator: 0)
!80 = distinct !DILexicalBlock(scope: !75, file: !76, line: 148, column: 28)
!81 = !DILocation(line: 9, column: 5, scope: !77)
!82 = !DILocation(line: 10, column: 2, scope: !69)
!83 = distinct !DISubprogram(name: "report", linkageName: "_RNvXsU_NtCsardyTBfOs5o_3std7processuNtB5_11Termination6reportCs9iuE0Ahc30k_9code2test", scope: !84, file: !58, line: 2724, type: !15, scopeLine: 2724, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!84 = !DINamespace(name: "{impl#58}", scope: !60)
!85 = !DILocation(line: 2726, column: 6, scope: !83)
!86 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_RNvYFEuINtNtNtCs4w6wSQ44pgp_4core3ops8function6FnOnceuE9call_onceCs9iuE0Ahc30k_9code2test", scope: !65, file: !64, line: 250, type: !15, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!87 = !DILocation(line: 250, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_RNvYNCINvNtCsardyTBfOs5o_3std2rt10lang_startuE0INtNtNtCs4w6wSQ44pgp_4core3ops8function6FnOnceuE9call_onceCs9iuE0Ahc30k_9code2test", scope: !65, file: !64, line: 250, type: !15, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !7, templateParams: !16)
!89 = !DILocation(line: 250, column: 5, scope: !88)
