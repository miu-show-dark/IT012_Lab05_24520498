# IT012_Lab05_24520498_TN2.asm
# Ho ten: Mai Van Hieu - MSSV: 24520498 - Lop: IT012.R11
# Buoc 2.2 -- triple bao toan $s0 bang ngan xep (main giu nguyen)
.data
msg: .asciiz "Tong ca nam: "
nl:  .asciiz "\n"
.text
.globl main
main:
        li   $s0, 1995           # tong dien nang ca nam
        li   $a0, 95             # dien nang thang 1
        jal  triple
        add  $a0, $v0, $zero     # in 3 lan dien nang thang 1
        li   $v0, 1
        syscall
        li   $v0, 4
        la   $a0, nl
        syscall
        la   $a0, msg
        syscall
        li   $v0, 1
        add  $a0, $s0, $zero     # in tong ca nam
        syscall
        li   $v0, 10
        syscall

# triple: tinh 3x
#   Tham so : $a0 = x
#   Tra ve  : $v0 = 3x
#   Thanh ghi su dung: $s0 (cat/khoi phuc tren ngan xep), $v0, $sp
triple:
        addi $sp, $sp, -4        # cap phat 1 tu
        sw   $s0, 0($sp)         # cat gia tri cu cua $s0
        add  $s0, $a0, $a0       # $s0 = 2x
        add  $v0, $s0, $a0       # $v0 = 3x
        lw   $s0, 0($sp)         # khoi phuc $s0
        addi $sp, $sp, 4         # giai phong
        jr   $ra
