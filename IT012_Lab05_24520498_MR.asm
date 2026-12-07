# IT012_Lab05_24520498_MR.asm
# Ho ten: Mai Van Hieu - MSSV: 24520498 - Lop: IT012.R11
# Mo rong -- tinh tong bang de quy
.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
mt: .asciiz "Tong: "
nl: .asciiz "\n"
.text
.globl main
main:
        la   $a0, usage_arr
        li   $a1, 12
        jal  sum_rec
        add  $t0, $v0, $zero
        li   $v0, 4
        la   $a0, mt
        syscall
        li   $v0, 1
        add  $a0, $t0, $zero
        syscall
        li   $v0, 4
        la   $a0, nl
        syscall
        li   $v0, 10
        syscall

# sum_rec: tong n phan tu, sum(a, n) = 0 neu n = 0, nguoc lai a[0] + sum(a+4, n-1)
#   Tham so : $a0 = dia chi phan tu dau, $a1 = so phan tu n
#   Tra ve  : $v0 = tong
#   Thanh ghi su dung: $ra, $s0 (cat tren khung 8 byte: $ra 4, $s0 0), $a0, $a1, $v0
sum_rec:
        bne  $a1, $zero, sr_rec
        li   $v0, 0              # truong hop co so: n = 0
        jr   $ra
sr_rec:
        addi $sp, $sp, -8
        sw   $ra, 4($sp)
        sw   $s0, 0($sp)
        lw   $s0, 0($a0)         # $s0 = a[0], can giu qua loi goi
        addi $a0, $a0, 4         # a + 1 phan tu
        addi $a1, $a1, -1        # n - 1
        jal  sum_rec
        add  $v0, $s0, $v0       # a[0] + sum(phan con lai)
        lw   $s0, 0($sp)
        lw   $ra, 4($sp)
        addi $sp, $sp, 8
        jr   $ra
