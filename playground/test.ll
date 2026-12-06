; ModuleID = 'playground/test.cpp'
source_filename = "playground/test.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

@.str = private unnamed_addr constant [11 x i8] c"output.txt\00", align 1
@.str.1 = private unnamed_addr constant [2 x i8] c"w\00", align 1
@.str.2 = private unnamed_addr constant [5 x i8] c"hi2\0A\00", align 1
@.str.3 = private unnamed_addr constant [11 x i8] c"qwertyuiop\00", align 1
@.str.4 = private unnamed_addr constant [9 x i8] c"42 = %d\0A\00", align 1
@stdout = external dso_local global ptr, align 8
@.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6 = private unnamed_addr constant [12 x i8] c"file status\00", align 1
@.str.7 = private unnamed_addr constant [35 x i8] c"lorem ipsum dolor sit amen o algo\0A\00", align 1
@.str.8 = private unnamed_addr constant [11 x i8] c"muber: %d\0A\00", align 1

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define dso_local noundef i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca [64 x i8], align 16
  store i32 0, ptr %1, align 4
  %4 = call noalias ptr @fopen(ptr noundef @.str, ptr noundef @.str.1)
  store ptr %4, ptr %2, align 8
  %5 = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  %6 = call i32 @puts(ptr noundef @.str.3)
  %7 = call i32 @putchar(i32 noundef 65)
  %8 = call i32 @putchar(i32 noundef 10)
  %9 = getelementptr inbounds [64 x i8], ptr %3, i64 0, i64 0
  %10 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %9, i64 noundef 64, ptr noundef @.str.4, i32 noundef 42) #4
  %11 = load ptr, ptr @stdout, align 8
  %12 = getelementptr inbounds [64 x i8], ptr %3, i64 0, i64 0
  %13 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef @.str.5, ptr noundef %12) #4
  call void @perror(ptr noundef @.str.6) #5
  %14 = load ptr, ptr %2, align 8
  %15 = call i32 @fputs(ptr noundef @.str.7, ptr noundef %14)
  %16 = load ptr, ptr %2, align 8
  %17 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %16, ptr noundef @.str.8, i32 noundef 123) #4
  %18 = load ptr, ptr %2, align 8
  %19 = call i32 @fclose(ptr noundef %18)
  ret i32 0
}

declare dso_local noalias ptr @fopen(ptr noundef, ptr noundef) #1

declare dso_local i32 @printf(ptr noundef, ...) #1

declare dso_local i32 @puts(ptr noundef) #1

declare dso_local i32 @putchar(i32 noundef) #1

; Function Attrs: nounwind
declare dso_local i32 @snprintf(ptr noundef, i64 noundef, ptr noundef, ...) #2

; Function Attrs: nounwind
declare dso_local i32 @fprintf(ptr noundef, ptr noundef, ...) #2

; Function Attrs: cold
declare dso_local void @perror(ptr noundef) #3

declare dso_local i32 @fputs(ptr noundef, ptr noundef) #1

declare dso_local i32 @fclose(ptr noundef) #1

attributes #0 = { mustprogress noinline norecurse optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" }
attributes #3 = { cold "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" }
attributes #4 = { nounwind }
attributes #5 = { cold }

!llvm.module.flags = !{!0, !1}
!llvm.ident = !{!2}

!0 = !{i32 7, !"uwtable", i32 2}
!1 = !{i32 7, !"frame-pointer", i32 2}
!2 = !{!"clang version 23.1.6 (Fedora 23.1.6-1.fc45)"}
