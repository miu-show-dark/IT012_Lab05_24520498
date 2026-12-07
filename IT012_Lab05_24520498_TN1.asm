# IT012_Lab05_24520498_TN1.asm
# Ho ten: Mai Van Hieu - MSSV: 24520498 - Lop: IT012.R11
# Buoc 1.2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
        li   $v0, 4
        la   $a0, prompt
        syscall
        li   $v0, 5              # doc kWh, ket qua o $v0
        syscall
        add  $a0, $v0, $zero     # tham so: $a0 = dien nang
        jal  tier
        add  $t1, $v0, $zero     # cat ket qua truoc khi li $v0, 4 ghi de
        li   $v0, 4
        la   $a0, msg
        syscall
        li   $v0, 1
        add  $a0, $t1, $zero
        syscall
        li   $v0, 10
        syscall

# tier: xac dinh bac gia theo Bang 2
#   Tham so : $a0 = dien nang (kWh)
#   Tra ve  : $v0 = bac gia (1..4)
#   Thanh ghi su dung: $v0, $t0 (thu tuc la, khong can cat)
tier:
        li   $v0, 1
        slti $t0, $a0, 101       # kWh <= 100 ?
        bne  $t0, $zero, tier_done
        li   $v0, 2
        slti $t0, $a0, 151       # kWh <= 150 ?
        bne  $t0, $zero, tier_done
        li   $v0, 3
        slti $t0, $a0, 201       # kWh <= 200 ?
        bne  $t0, $zero, tier_done
        li   $v0, 4              # tu 201 tro len
tier_done:
        jr   $ra
