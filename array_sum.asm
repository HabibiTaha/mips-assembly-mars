# Start-up and clean-up code copied from stub1.asm
# BEGINNING of start-up & clean-up code.  Do NOT edit this code.
	.data
exit_msg_1:	.asciiz	"***About to exit. main returned "
exit_msg_2:	.asciiz	".***\n"
main_rv:	.word	0

	.text
	# adjust $sp, then call main
	addi	$t0, $zero, -32		# $t0 = 0xffffffe0
	and	$sp, $sp, $t0		# round $sp down to multiple of 32
	jal	main
	nop

	# when main is done, print its return value, then halt the program
	add	$a0, $v0, $zero		# move return value to argument register
	li	$v0, 1			# print integer service
	syscall
	li	$v0, 10			# exit service
	syscall
	nop
# END of start-up & clean-up code.

# Global variables
	.data
	# int abc[ ] = {-32, -128, -4, -16, -8, -64}
	.globl	abc
abc:	.word	-32, -128, -4, -16, -8, -64

# Hint for checking that the original program works:
# The sum of the six array elements is -252, which will be represented
# as 0xffffff04 in a MIPS GPR.
# Hint for checking that your final version of the program works:
# The maximum of the four array elements is -4, which will be represented
# as 0xfffffffc in a MIPS GPR.

# int main(void)
# local variable	register
#   int sum		$s0
#   int max		$s1  (to be used when students enhance the program)
#   int *p		$s2
#   int *end		$s3

	.text
	.globl	main
main:
	la	$s2, abc		# p = abc
	addi	$s3, $s2, 24		# end = p + 6
	add	$s0, $zero, $zero	# sum = 0 
	
	# --- MODIFICATION START ---
	lw 	$s1, 0($s2)		# max = *p (initialize max to first element)
	# --- MODIFICATION END ---

L1:
	beq	$s2, $s3, L2		# if (p == end) goto L2
	lw	$t0, 0($s2)		# $t0 = *p
	add	$s0, $s0, $t0		# sum += $t0

	# --- MODIFICATION START ---
	slt	$t1, $s1, $t0		# if (max < *p) set $t1 = 1
	beq	$t1, $zero, NotMax	# if (max >= *p) skip update
	add	$s1, $t0, $zero		# max = *p
NotMax:
	# --- MODIFICATION END ---

	addi	$s2, $s2, 4		# p++
	j	L1

L2:			
	add	$v0, $zero, $zero	# return value from main = 0
	jr	$ra
	jr	$ra