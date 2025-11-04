.data
name: .asciiz "name: amr akmal mohamed mahmoud\n"
id: .asciiz "ID:123456\n"
course: .asciiz "Corse:Computer Architecture \n"

.text
main:
li $v0, 4
la $a0, name
syscall

li $v0, 4
la $a0, id
syscall

li $v0, 4
la $a0, course
syscall

li $v0, 10
syscall