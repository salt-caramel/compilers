# Внимание, чёрный ящик!

### Использую: ELF файл sus, WSL Ububntu

## Команды и их вывод для анализа:

1. 

``` bash
file sus
```

``` bash
sus: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, BuildID[sha1]=13bb296b4c5377f764ebbb9fde15b813fb25e51c, for GNU/Linux 3.2.0, not stripped
```

Файл представляет собой 64-битный динамически слинкованный исполняемый файл формата ELF для архитектуры x86-64 (GNU/Linux, System V ABI, порядок байтов Little-Endian). Файл не подвергнут очистке символов (not stripped). Это позволит напрямую проанализировать таблицу символов и дизассемблировать функцию main() и используемые библиотечные вызовы.

2.

``` bash
ldd sus
```

``` bash
linux-vdso.so.1 (0x00007b53dec44000)
libc.so.6 => /usr/lib/x86_64-linux-gnu/libc.so.6 (0x00007b53dea00000)
/lib64/ld-linux-x86-64.so.2 (0x00007b53dec46000)
```

Программа зависит исключительно от стандартной библиотеки C (libc.so.6), а также системного динамического загрузчика (ld-linux-x86-64.so.2) и виртуального объекта ядра (linux-vdso.so.1).

3.

``` bash
strings sus
```

``` bash
)kLSw
PTE1
/lib64/ld-linux-x86-64.so.2
puts
__isoc23_scanf
__libc_start_main
libc.so.6
GLIBC_2.38
GLIBC_2.2.5
GLIBC_2.34
__gmon_start__
Welcome to your first test!
Please input the password:
WARNING: Please input password twice
Well done, you are a master hacker!
Wrong password, try agian!
;*3$"
GCC: (GNU) 16.1.1 20260515 (Red Hat 16.1.1-2)
GCC: (GNU) 16.2.1 20260819 (Red Hat 16.2.1-2)
AV:4p1314
RV:running gcc 16.1.1 20260515
BV:annobin gcc 16.1.1 20260515
GW:0x7d60562 ../sysdeps/x86/abi-note.c
SP:3
SC:1
CF:8 ../sysdeps/x86/abi-note.c
FL:0 ../sysdeps/x86/abi-note.c
GA:1
PI:4
SE:0
iS:0
GW:0x7d60562 init.c
CF:8 init.c
FL:0 init.c
GW:0x7d60562 static-reloc.c
SP:0 static-reloc.c
CF:8 static-reloc.c
FL:0 static-reloc.c
crt1.o
__abi_tag
crtbegin.o
deregister_tm_clones
__do_global_dtors_aux
completed.0
__do_global_dtors_aux_fini_array_entry
frame_dummy
__frame_dummy_init_array_entry
thefirsttest.c
crtend.o
__FRAME_END__
_DYNAMIC
__GNU_EH_FRAME_HDR
_GLOBAL_OFFSET_TABLE_
__libc_start_main@GLIBC_2.34
puts@GLIBC_2.2.5
_edata
_fini
__isoc23_scanf@GLIBC_2.38
__data_start
__gmon_start__
__dso_handle
_IO_stdin_used
_end
_dl_relocate_static_pie
__bss_start
main
__TMC_END__
_init
.symtab
.strtab
.shstrtab
.note.gnu.build-id
.init
.text
.fini
.interp
.gnu.hash
.dynsym
.dynstr
.gnu.version
.gnu.version_r
.rela.dyn
.rela.plt
.rodata
.eh_frame_hdr
.eh_frame
.note.gnu.property
.note.ABI-tag
.init_array
.fini_array
.dynamic
.got
.got.plt
.data
.bss
.comment
.annobin.notes
.gnu.build.attributes
```

Используемые библиотечные функции: puts и __isoc23_scanf. Никакх строк для сравнения в открытом виде нет, а также использования функций для сравнени, вроде strcmp, тоже. Вероятно, тчо пароль - число. Без строковых символов.

4.

``` bash
readelf -h sus
```

```bash
    Magic:   7f 45 4c 46 02 01 01 00 00 00 00 00 00 00 00 00 
    Class:                             ELF64
    Data:                              2's complement, little endian
    Version:                           1 (current)
    OS/ABI:                            UNIX - System V
    ABI Version:                       0
    Type:                              EXEC (Executable file)
    Machine:                           Advanced Micro Devices X86-64
    Version:                           0x1
    Entry point address:               0x400390
    Start of program headers:          64 (bytes into file)
    Start of section headers:          10584 (bytes into file)
    Flags:                             0x0
    Size of this header:               64 (bytes)
    Size of program headers:           56 (bytes)
    Number of program headers:         13
    Size of section headers:           64 (bytes)
    Number of section headers:         32
    Section header string table index: 31
```
Глобально новой информации для выоплнения задачи нет.

5. 

``` bash
readelf -S sus
```

```
There are 32 section headers, starting at offset 0x2958:

Section Headers:
  [Nr] Name              Type             Address           Offset
       Size              EntSize          Flags  Link  Info  Align
  [ 0]                   NULL             0000000000000000  00000000
       0000000000000000  0000000000000000           0     0     0
  [ 1] .note.gnu.bu[...] NOTE             0000000000400318  00000318
       0000000000000024  0000000000000000   A       0     0     4
  [ 2] .init             PROGBITS         000000000040033c  0000033c
       000000000000001b  0000000000000000  AX       0     0     4
  [ 3] .plt              PROGBITS         0000000000400360  00000360
       0000000000000030  0000000000000010  AX       0     0     16
  [ 4] .text             PROGBITS         0000000000400390  00000390
       0000000000000149  0000000000000000  AX       0     0     16
  [ 5] .fini             PROGBITS         00000000004004dc  000004dc
       000000000000000d  0000000000000000  AX       0     0     4
  [ 6] .interp           PROGBITS         0000000000401000  00001000
       000000000000001c  0000000000000000   A       0     0     1
  [ 7] .gnu.hash         GNU_HASH         0000000000401020  00001020
       000000000000001c  0000000000000000   A       8     0     8
  [ 8] .dynsym           DYNSYM           0000000000401040  00001040
       0000000000000078  0000000000000018   A       9     1     8
  [ 9] .dynstr           STRTAB           00000000004010b8  000010b8
       0000000000000062  0000000000000000   A       0     0     1
  [10] .gnu.version      VERSYM           000000000040111a  0000111a
       000000000000000a  0000000000000002   A       8     0     2
  [11] .gnu.version_r    VERNEED          0000000000401128  00001128
       0000000000000040  0000000000000000   A       9     1     8
  [12] .rela.dyn         RELA             0000000000401168  00001168
       0000000000000030  0000000000000018   A       8     0     8
  [13] .rela.plt         RELA             0000000000401198  00001198
       0000000000000030  0000000000000018  AI       8    23     8
  [14] .rodata           PROGBITS         00000000004011c8  000011c8
       00000000000000b7  0000000000000000   A       0     0     8
  [15] .eh_frame_hdr     PROGBITS         0000000000401280  00001280
       000000000000002c  0000000000000000   A       0     0     4
  [16] .eh_frame         PROGBITS         00000000004012b0  000012b0
       000000000000008c  0000000000000000   A       0     0     8
  [17] .note.gnu.pr[...] NOTE             0000000000401340  00001340
       0000000000000040  0000000000000000   A       0     0     8
  [18] .note.ABI-tag     NOTE             0000000000401380  00001380
       0000000000000020  0000000000000000   A       0     0     4
  [19] .init_array       INIT_ARRAY       0000000000402df8  00001df8
       0000000000000008  0000000000000008  WA       0     0     8
  [20] .fini_array       FINI_ARRAY       0000000000402e00  00001e00
       0000000000000008  0000000000000008  WA       0     0     8
  [21] .dynamic          DYNAMIC          0000000000402e08  00001e08
       00000000000001d0  0000000000000010  WA       9     0     8
  [22] .got              PROGBITS         0000000000402fd8  00001fd8
       0000000000000010  0000000000000008  WA       0     0     8
  [23] .got.plt          PROGBITS         0000000000402fe8  00001fe8
       0000000000000028  0000000000000008  WA       0     0     8
  [24] .data             PROGBITS         0000000000403010  00002010
       0000000000000004  0000000000000000  WA       0     0     1
  [25] .bss              NOBITS           0000000000403014  00002014
       0000000000000004  0000000000000000  WA       0     0     1
  [26] .comment          PROGBITS         0000000000000000  00002014
       000000000000005c  0000000000000001  MS       0     0     1
  [27] .annobin.notes    PROGBITS         0000000000000000  00002070
       000000000000014f  0000000000000001  MS       0     0     1
  [28] .gnu.build.a[...] NOTE             0000000000405018  000021c0
       0000000000000144  0000000000000000           0     0     4
  [29] .symtab           SYMTAB           0000000000000000  00002308
       0000000000000348  0000000000000018          30    18     8
  [30] .strtab           STRTAB           0000000000000000  00002650
       00000000000001cb  0000000000000000           0     0     1
  [31] .shstrtab         STRTAB           0000000000000000  0000281b
       000000000000013b  0000000000000000           0     0     1
Key to Flags:
  W (write), A (alloc), X (execute), M (merge), S (strings), I (info),
  L (link order), O (extra OS processing required), G (group), T (TLS),
  C (compressed), x (unknown), o (OS specific), E (exclude),
  D (mbind), l (large), p (processor specific)
```

Вывод readelf -S показал, что бинарник совсем небольшой и без скрытых усложнений: весь код в .text занимает 329 байт (с адреса 0x400390), строки и константы в .rodata — 183 байта (0x4011c8), а глобальных переменных почти нет (.data и .bss по 4 байта). Файл не упакован, и таблица символов .symtab на месте, так что никакой защиты обходить не нужно — можно сразу переходить к разбору main() и .rodata.

6.

``` bash
readelf -d sus
```

``` bash
Dynamic section at offset 0x1e08 contains 24 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000000c (INIT)               0x40033c
 0x000000000000000d (FINI)               0x4004dc
 0x0000000000000019 (INIT_ARRAY)         0x402df8
 0x000000000000001b (INIT_ARRAYSZ)       8 (bytes)
 0x000000000000001a (FINI_ARRAY)         0x402e00
 0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
 0x000000006ffffef5 (GNU_HASH)           0x401020
 0x0000000000000005 (STRTAB)             0x4010b8
 0x0000000000000006 (SYMTAB)             0x401040
 0x000000000000000a (STRSZ)              98 (bytes)
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000015 (DEBUG)              0x0
 0x0000000000000003 (PLTGOT)             0x402fe8
 0x0000000000000002 (PLTRELSZ)           48 (bytes)
 0x0000000000000014 (PLTREL)             RELA
 0x0000000000000017 (JMPREL)             0x401198
 0x0000000000000007 (RELA)               0x401168
 0x0000000000000008 (RELASZ)             48 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x000000006ffffffe (VERNEED)            0x401128
 0x000000006fffffff (VERNEEDNUM)         1
 0x000000006ffffff0 (VERSYM)             0x40111a
 0x0000000000000000 (NULL)               0x0
```

Как и сказано ранее: единственная подключенная библиотека: libc.so.6. Более нового нет

7.

``` bash
readelf -s sus
```

```
Symbol table '.dynsym' contains 5 entries:
   Num:    Value          Size Type    Bind   Vis      Ndx Name
     0: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT  UND 
     1: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _[...]@GLIBC_2.34 (2)
     2: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND puts@GLIBC_2.2.5 (3)
     3: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND _[...]@GLIBC_2.38 (4)
     4: 0000000000000000     0 NOTYPE  WEAK   DEFAULT  UND __gmon_start__

Symbol table '.symtab' contains 35 entries:
   Num:    Value          Size Type    Bind   Vis      Ndx Name
     0: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT  UND 
     1: 0000000000000000     0 FILE    LOCAL  DEFAULT  ABS crt1.o
     2: 0000000000401380    32 OBJECT  LOCAL  DEFAULT   18 __abi_tag
     3: 0000000000000000     0 FILE    LOCAL  DEFAULT  ABS crtbegin.o
     4: 00000000004003d0     0 FUNC    LOCAL  DEFAULT    4 deregister_tm_clones
     5: 0000000000400400     0 FUNC    LOCAL  DEFAULT    4 register_tm_clones
     6: 0000000000400440     0 FUNC    LOCAL  DEFAULT    4 __do_global_dtors_aux
     7: 0000000000403014     1 OBJECT  LOCAL  DEFAULT   25 completed.0
     8: 0000000000402e00     0 OBJECT  LOCAL  DEFAULT   20 __do_global_dtor[...]
     9: 0000000000400470     0 FUNC    LOCAL  DEFAULT    4 frame_dummy
    10: 0000000000402df8     0 OBJECT  LOCAL  DEFAULT   19 __frame_dummy_in[...]
    11: 0000000000000000     0 FILE    LOCAL  DEFAULT  ABS thefirsttest.c
    12: 0000000000000000     0 FILE    LOCAL  DEFAULT  ABS crtend.o
    13: 0000000000401338     0 OBJECT  LOCAL  DEFAULT   16 __FRAME_END__
    14: 0000000000000000     0 FILE    LOCAL  DEFAULT  ABS 
    15: 0000000000402e08     0 OBJECT  LOCAL  DEFAULT   21 _DYNAMIC
    16: 0000000000401280     0 NOTYPE  LOCAL  DEFAULT   15 __GNU_EH_FRAME_HDR
    17: 0000000000402fe8     0 OBJECT  LOCAL  DEFAULT   23 _GLOBAL_OFFSET_TABLE_
    18: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND __libc_start_mai[...]
    19: 0000000000403010     0 NOTYPE  WEAK   DEFAULT   24 data_start
    20: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND puts@GLIBC_2.2.5
    21: 0000000000403014     0 NOTYPE  GLOBAL DEFAULT   24 _edata
    22: 00000000004004dc     0 FUNC    GLOBAL HIDDEN     5 _fini
    23: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND __isoc23_scanf@G[...]
    24: 0000000000403010     0 NOTYPE  GLOBAL DEFAULT   24 __data_start
    25: 0000000000000000     0 NOTYPE  WEAK   DEFAULT  UND __gmon_start__
    26: 00000000004011d0     0 OBJECT  GLOBAL HIDDEN    14 __dso_handle
    27: 00000000004011c8     4 OBJECT  GLOBAL DEFAULT   14 _IO_stdin_used
    28: 0000000000403018     0 NOTYPE  GLOBAL DEFAULT   25 _end
    29: 00000000004003c0     5 FUNC    GLOBAL HIDDEN     4 _dl_relocate_sta[...]
    30: 0000000000400390    38 FUNC    GLOBAL DEFAULT    4 _start
    31: 0000000000403014     0 NOTYPE  GLOBAL DEFAULT   25 __bss_start
    32: 0000000000400476    99 FUNC    GLOBAL DEFAULT    4 main
    33: 0000000000403018     0 OBJECT  GLOBAL HIDDEN    24 __TMC_END__
    34: 000000000040033c     0 FUNC    GLOBAL HIDDEN     2 _init
```

Ровно одна пользовательская функция: main. В целом это было видно и ранее. Также можно подтвердить, факт импортируемых функций: puts и scanf. 

8. 

``` bash
objdump -d -M intel sus
```

``` bash
sus:     file format elf64-x86-64


Disassembly of section .init:

000000000040033c <_init>:
  40033c:       f3 0f 1e fa             endbr64
  400340:       48 83 ec 08             sub    rsp,0x8
  400344:       48 8b 05 95 2c 00 00    mov    rax,QWORD PTR [rip+0x2c95]        # 402fe0 <__gmon_start__>
  40034b:       48 85 c0                test   rax,rax
  40034e:       74 02                   je     400352 <_init+0x16>
  400350:       ff d0                   call   rax
  400352:       48 83 c4 08             add    rsp,0x8
  400356:       c3                      ret

Disassembly of section .plt:

0000000000400360 <puts@plt-0x10>:
  400360:       ff 35 8a 2c 00 00       push   QWORD PTR [rip+0x2c8a]        # 402ff0 <_GLOBAL_OFFSET_TABLE_+0x8>
  400366:       ff 25 8c 2c 00 00       jmp    QWORD PTR [rip+0x2c8c]        # 402ff8 <_GLOBAL_OFFSET_TABLE_+0x10>
  40036c:       0f 1f 40 00             nop    DWORD PTR [rax+0x0]

0000000000400370 <puts@plt>:
  400370:       ff 25 8a 2c 00 00       jmp    QWORD PTR [rip+0x2c8a]        # 403000 <puts@GLIBC_2.2.5>
  400376:       68 00 00 00 00          push   0x0
  40037b:       e9 e0 ff ff ff          jmp    400360 <_init+0x24>

0000000000400380 <__isoc23_scanf@plt>:
  400380:       ff 25 82 2c 00 00       jmp    QWORD PTR [rip+0x2c82]        # 403008 <__isoc23_scanf@GLIBC_2.38>
  400386:       68 01 00 00 00          push   0x1
  40038b:       e9 d0 ff ff ff          jmp    400360 <_init+0x24>

Disassembly of section .text:

0000000000400390 <_start>:
  400390:       f3 0f 1e fa             endbr64
  400394:       31 ed                   xor    ebp,ebp
  400396:       49 89 d1                mov    r9,rdx
  400399:       5e                      pop    rsi
  40039a:       48 89 e2                mov    rdx,rsp
  40039d:       48 83 e4 f0             and    rsp,0xfffffffffffffff0
  4003a1:       50                      push   rax
  4003a2:       54                      push   rsp
  4003a3:       45 31 c0                xor    r8d,r8d
  4003a6:       31 c9                   xor    ecx,ecx
  4003a8:       48 c7 c7 76 04 40 00    mov    rdi,0x400476
  4003af:       ff 15 23 2c 00 00       call   QWORD PTR [rip+0x2c23]        # 402fd8 <__libc_start_main@GLIBC_2.34>
  4003b5:       f4                      hlt
  4003b6:       66 2e 0f 1f 84 00 00    cs nop WORD PTR [rax+rax*1+0x0]
  4003bd:       00 00 00 

00000000004003c0 <_dl_relocate_static_pie>:
  4003c0:       f3 0f 1e fa             endbr64
  4003c4:       c3                      ret
  4003c5:       66 2e 0f 1f 84 00 00    cs nop WORD PTR [rax+rax*1+0x0]
  4003cc:       00 00 00 
  4003cf:       90                      nop

00000000004003d0 <deregister_tm_clones>:
  4003d0:       b8 18 30 40 00          mov    eax,0x403018
  4003d5:       48 3d 18 30 40 00       cmp    rax,0x403018
  4003db:       74 13                   je     4003f0 <deregister_tm_clones+0x20>
  4003dd:       b8 00 00 00 00          mov    eax,0x0
  4003e2:       48 85 c0                test   rax,rax
  4003e5:       74 09                   je     4003f0 <deregister_tm_clones+0x20>
  4003e7:       bf 18 30 40 00          mov    edi,0x403018
  4003ec:       ff e0                   jmp    rax
  4003ee:       66 90                   xchg   ax,ax
  4003f0:       c3                      ret
  4003f1:       0f 1f 40 00             nop    DWORD PTR [rax+0x0]
  4003f5:       66 66 2e 0f 1f 84 00    data16 cs nop WORD PTR [rax+rax*1+0x0]
  4003fc:       00 00 00 00 

0000000000400400 <register_tm_clones>:
  400400:       be 18 30 40 00          mov    esi,0x403018
  400405:       48 81 ee 18 30 40 00    sub    rsi,0x403018
  40040c:       48 89 f0                mov    rax,rsi
  40040f:       48 c1 ee 3f             shr    rsi,0x3f
  400413:       48 c1 f8 03             sar    rax,0x3
  400417:       48 01 c6                add    rsi,rax
  40041a:       48 d1 fe                sar    rsi,1
  40041d:       74 11                   je     400430 <register_tm_clones+0x30>
  40041f:       b8 00 00 00 00          mov    eax,0x0
  400424:       48 85 c0                test   rax,rax
  400427:       74 07                   je     400430 <register_tm_clones+0x30>
  400429:       bf 18 30 40 00          mov    edi,0x403018
  40042e:       ff e0                   jmp    rax
  400430:       c3                      ret
  400431:       0f 1f 40 00             nop    DWORD PTR [rax+0x0]
  400435:       66 66 2e 0f 1f 84 00    data16 cs nop WORD PTR [rax+rax*1+0x0]
  40043c:       00 00 00 00 

0000000000400440 <__do_global_dtors_aux>:
  400440:       f3 0f 1e fa             endbr64
  400444:       80 3d c9 2b 00 00 00    cmp    BYTE PTR [rip+0x2bc9],0x0        # 403014 <completed.0>
  40044b:       75 13                   jne    400460 <__do_global_dtors_aux+0x20>
  40044d:       55                      push   rbp
  40044e:       48 89 e5                mov    rbp,rsp
  400451:       e8 7a ff ff ff          call   4003d0 <deregister_tm_clones>
  400456:       c6 05 b7 2b 00 00 01    mov    BYTE PTR [rip+0x2bb7],0x1        # 403014 <completed.0>
  40045d:       5d                      pop    rbp
  40045e:       c3                      ret
  40045f:       90                      nop
  400460:       c3                      ret
  400461:       0f 1f 40 00             nop    DWORD PTR [rax+0x0]
  400465:       66 66 2e 0f 1f 84 00    data16 cs nop WORD PTR [rax+rax*1+0x0]
  40046c:       00 00 00 00 

0000000000400470 <frame_dummy>:
  400470:       f3 0f 1e fa             endbr64
  400474:       eb 8a                   jmp    400400 <register_tm_clones>

0000000000400476 <main>:
  400476:       55                      push   rbp
  400477:       48 89 e5                mov    rbp,rsp
  40047a:       48 83 ec 10             sub    rsp,0x10
  40047e:       bf d8 11 40 00          mov    edi,0x4011d8
  400483:       e8 e8 fe ff ff          call   400370 <puts@plt>
  400488:       bf f4 11 40 00          mov    edi,0x4011f4
  40048d:       e8 de fe ff ff          call   400370 <puts@plt>
  400492:       bf 10 12 40 00          mov    edi,0x401210
  400497:       e8 d4 fe ff ff          call   400370 <puts@plt>
  40049c:       48 8d 45 fc             lea    rax,[rbp-0x4]
  4004a0:       48 89 c6                mov    rsi,rax
  4004a3:       bf 35 12 40 00          mov    edi,0x401235
  4004a8:       b8 00 00 00 00          mov    eax,0x0
  4004ad:       e8 ce fe ff ff          call   400380 <__isoc23_scanf@plt>
  4004b2:       8b 45 fc                mov    eax,DWORD PTR [rbp-0x4]
  4004b5:       3d c9 b3 ab 72          cmp    eax,0x72abb3c9
  4004ba:       75 0c                   jne    4004c8 <main+0x52>
  4004bc:       bf 40 12 40 00          mov    edi,0x401240
  4004c1:       e8 aa fe ff ff          call   400370 <puts@plt>
  4004c6:       eb 0a                   jmp    4004d2 <main+0x5c>
  4004c8:       bf 64 12 40 00          mov    edi,0x401264
  4004cd:       e8 9e fe ff ff          call   400370 <puts@plt>
  4004d2:       b8 00 00 00 00          mov    eax,0x0
  4004d7:       c9                      leave
  4004d8:       c3                      ret

Disassembly of section .fini:

00000000004004dc <_fini>:
  4004dc:       f3 0f 1e fa             endbr64
  4004e0:       48 83 ec 08             sub    rsp,0x8
  4004e4:       48 83 c4 08             add    rsp,0x8
  4004e8:       c3                      ret
```

Вся логика программы сосредоточена в функции main. Сначала программа трижды вызывает puts, выводя приветствие и запрос пароля. Потом считывает ввод пользователя через __isoc23_scanf. Затем введённое значение сравнивается инструкцией cmp с константой 0x72abb3c9. Если значения не совпадают, выполняется переход (jne) к выводу сообщения об ошибке. При совпадении выводится сообщение об успехе. Перевод константы 0x72abb3c9 в десятичную систему даёт число 1923855305.

Попробуем ввести в программу:

![Попытка ввода](../6/images/command_answer.png)

Успех!



