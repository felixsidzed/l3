; ModuleID = 'playground/test.cpp'
source_filename = "playground/test.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable
define dso_local noundef range(i32 -2147483647, -2147483648) i32 @_Z3fooiiPVi(i32 noundef %0, i32 noundef %1, ptr nofree noundef captures(address) %2) local_unnamed_addr #0 {
  %4 = load volatile i32, ptr %2, align 4, !tbaa !7
  %5 = icmp eq i32 %4, 0
  %6 = select i1 %5, i32 %1, i32 %0
  %7 = add nsw i32 %6, 1
  ret i32 %7
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(inaccessiblemem: readwrite) uwtable
define dso_local noundef range(i32 -2147483647, -2147483648) i32 @main(i32 noundef %0, ptr noundef %1) local_unnamed_addr #2 {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3
  %4 = icmp ne ptr %1, null
  %5 = zext i1 %4 to i32
  store volatile i32 %5, ptr %3, align 4, !tbaa !7
  %6 = ptrtoint ptr %1 to i64
  %7 = trunc i64 %6 to i32
  %8 = call noundef i32 @_Z3fooiiPVi(i32 noundef %0, i32 noundef %7, ptr noundef nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3
  ret i32 %8
}

attributes #0 = { mustprogress nofree noinline norecurse nosync nounwind memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind memory(inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" }
attributes #3 = { nounwind }

!llvm.module.flags = !{!0}
!llvm.ident = !{!1}
!llvm.errno.tbaa = !{!2}

!0 = !{i32 7, !"uwtable", i32 2}
!1 = !{!"clang version 23.1.6 (Fedora 23.1.6-1.fc45)"}
!2 = !{!3, !4, i64 0}
!3 = !{!"__libc_errno", !4, i64 0}
!4 = !{!"int", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{!4, !4, i64 0}
