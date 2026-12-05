@result = global i32 add (i32 26, i32 15)

define i32 @main() {
entry:
	store i32 67, i32* @result
	%0 = call i32 () @qwerty()
	ret i32 %0
}

define i32 @qwerty() {
entry:
	%0 = load i32, i32* @result
	ret i32 %0
}
