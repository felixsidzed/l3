; ModuleID = 'playground/sources/sha384/sha384.cpp'
source_filename = "playground/sources/sha384/sha384.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-redhat-linux-gnu"

@__const._Z6sha384PKvmPh.state = private unnamed_addr constant [8 x i64] [i64 -3766243637369397544, i64 7105036623409894663, i64 -7973340178411365097, i64 1526699215303891257, i64 7436329637833083697, i64 -8163818279084223215, i64 -2662702644619276377, i64 5167115440072839076], align 16
@.str = private unnamed_addr constant [14 x i8] c"Hello, World!\00", align 1
@.str.1 = private unnamed_addr constant [5 x i8] c"%02x\00", align 1
@_ZL1K = internal unnamed_addr constant [80 x i64] [i64 4794697086780616226, i64 8158064640168781261, i64 -5349999486874862801, i64 -1606136188198331460, i64 4131703408338449720, i64 6480981068601479193, i64 -7908458776815382629, i64 -6116909921290321640, i64 -2880145864133508542, i64 1334009975649890238, i64 2608012711638119052, i64 6128411473006802146, i64 8268148722764581231, i64 -9160688886553864527, i64 -7215885187991268811, i64 -4495734319001033068, i64 -1973867731355612462, i64 -1171420211273849373, i64 1135362057144423861, i64 2597628984639134821, i64 3308224258029322869, i64 5365058923640841347, i64 6679025012923562964, i64 8573033837759648693, i64 -7476448914759557205, i64 -6327057829258317296, i64 -5763719355590565569, i64 -4658551843659510044, i64 -4116276920077217854, i64 -3051310485924567259, i64 489312712824947311, i64 1452737877330783856, i64 2861767655752347644, i64 3322285676063803686, i64 5560940570517711597, i64 5996557281743188959, i64 7280758554555802590, i64 8532644243296465576, i64 -9096487096722542874, i64 -7894198246740708037, i64 -6719396339535248540, i64 -6333637450476146687, i64 -4446306890439682159, i64 -4076793802049405392, i64 -3345356375505022440, i64 -2983346525034927856, i64 -860691631967231958, i64 1182934255886127544, i64 1847814050463011016, i64 2177327727835720531, i64 2830643537854262169, i64 3796741975233480872, i64 4115178125766777443, i64 5681478168544905931, i64 6601373596472566643, i64 7507060721942968483, i64 8399075790359081724, i64 8693463985226723168, i64 -8878714635349349518, i64 -8302665154208450068, i64 -8016688836872298968, i64 -6606660893046293015, i64 -4685533653050689259, i64 -4147400797238176981, i64 -3880063495543823972, i64 -3348786107499101689, i64 -1523767162380948706, i64 -757361751448694408, i64 500013540394364858, i64 748580250866718886, i64 1242879168328830382, i64 1977374033974150939, i64 2944078676154940804, i64 3659926193048069267, i64 4368137639120453308, i64 4836135668995329356, i64 5532061633213252278, i64 6448918945643986474, i64 6902733635092675308, i64 7801388544844847127], align 16
@stdout = external dso_local local_unnamed_addr global ptr, align 8

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @_Z6sha384PKvmPh(ptr nofree noundef readonly captures(none) %0, i64 noundef %1, ptr nofree noundef writeonly captures(none) %2) local_unnamed_addr #0 {
  %4 = alloca [8 x i64], align 16
  %5 = alloca [128 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %4, ptr noundef nonnull align 16 dereferenceable(64) @__const._Z6sha384PKvmPh.state, i64 64, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6
  %6 = lshr i64 %1, 7
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %8, label %14

8:                                                ; preds = %14, %3
  %9 = and i64 %1, 127
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(128) %5, i8 0, i64 128, i1 false)
  %10 = and i64 %1, -128
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %10
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 16 %5, ptr align 1 %11, i64 %9, i1 false)
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 %9
  store i8 -128, ptr %12, align 1, !tbaa !7
  %13 = icmp samesign ugt i64 %9, 111
  br i1 %13, label %20, label %21

14:                                               ; preds = %3, %14
  %15 = phi i64 [ %18, %14 ], [ 0, %3 ]
  %16 = shl nuw i64 %15, 7
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 %16
  call fastcc void @_ZL16sha384_transformPmPKh(ptr noundef %4, ptr noundef %17)
  %18 = add nuw nsw i64 %15, 1
  %19 = icmp eq i64 %18, %6
  br i1 %19, label %8, label %14, !llvm.loop !8

20:                                               ; preds = %8
  call fastcc void @_ZL16sha384_transformPmPKh(ptr noundef %4, ptr noundef nonnull %5)
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(128) %5, i8 0, i64 128, i1 false)
  br label %21

21:                                               ; preds = %20, %8
  %22 = shl i64 %1, 3
  %23 = lshr i64 %22, 56
  %24 = trunc nuw i64 %23 to i8
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 120
  store i8 %24, ptr %25, align 8, !tbaa !7
  %26 = lshr i64 %22, 48
  %27 = trunc i64 %26 to i8
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 121
  store i8 %27, ptr %28, align 1, !tbaa !7
  %29 = lshr i64 %22, 40
  %30 = trunc i64 %29 to i8
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 122
  store i8 %30, ptr %31, align 2, !tbaa !7
  %32 = lshr i64 %22, 32
  %33 = trunc i64 %32 to i8
  %34 = getelementptr inbounds nuw i8, ptr %5, i64 123
  store i8 %33, ptr %34, align 1, !tbaa !7
  %35 = lshr i64 %22, 24
  %36 = trunc i64 %35 to i8
  %37 = getelementptr inbounds nuw i8, ptr %5, i64 124
  store i8 %36, ptr %37, align 4, !tbaa !7
  %38 = lshr i64 %22, 16
  %39 = trunc i64 %38 to i8
  %40 = getelementptr inbounds nuw i8, ptr %5, i64 125
  store i8 %39, ptr %40, align 1, !tbaa !7
  %41 = lshr i64 %22, 8
  %42 = trunc i64 %41 to i8
  %43 = getelementptr inbounds nuw i8, ptr %5, i64 126
  store i8 %42, ptr %43, align 2, !tbaa !7
  %44 = trunc i64 %22 to i8
  %45 = getelementptr inbounds nuw i8, ptr %5, i64 127
  store i8 %44, ptr %45, align 1, !tbaa !7
  call fastcc void @_ZL16sha384_transformPmPKh(ptr noundef %4, ptr noundef nonnull %5)
  %46 = load i64, ptr %4, align 16, !tbaa !10
  %47 = lshr i64 %46, 56
  %48 = trunc nuw i64 %47 to i8
  store i8 %48, ptr %2, align 1, !tbaa !7
  %49 = lshr i64 %46, 48
  %50 = trunc i64 %49 to i8
  %51 = getelementptr inbounds nuw i8, ptr %2, i64 1
  store i8 %50, ptr %51, align 1, !tbaa !7
  %52 = lshr i64 %46, 40
  %53 = trunc i64 %52 to i8
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 2
  store i8 %53, ptr %54, align 1, !tbaa !7
  %55 = lshr i64 %46, 32
  %56 = trunc i64 %55 to i8
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 3
  store i8 %56, ptr %57, align 1, !tbaa !7
  %58 = lshr i64 %46, 24
  %59 = trunc i64 %58 to i8
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 4
  store i8 %59, ptr %60, align 1, !tbaa !7
  %61 = lshr i64 %46, 16
  %62 = trunc i64 %61 to i8
  %63 = getelementptr inbounds nuw i8, ptr %2, i64 5
  store i8 %62, ptr %63, align 1, !tbaa !7
  %64 = lshr i64 %46, 8
  %65 = trunc i64 %64 to i8
  %66 = getelementptr inbounds nuw i8, ptr %2, i64 6
  store i8 %65, ptr %66, align 1, !tbaa !7
  %67 = trunc i64 %46 to i8
  %68 = getelementptr inbounds nuw i8, ptr %2, i64 7
  store i8 %67, ptr %68, align 1, !tbaa !7
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %70 = load i64, ptr %69, align 8, !tbaa !10
  %71 = lshr i64 %70, 56
  %72 = trunc nuw i64 %71 to i8
  %73 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i8 %72, ptr %73, align 1, !tbaa !7
  %74 = lshr i64 %70, 48
  %75 = trunc i64 %74 to i8
  %76 = getelementptr inbounds nuw i8, ptr %2, i64 9
  store i8 %75, ptr %76, align 1, !tbaa !7
  %77 = lshr i64 %70, 40
  %78 = trunc i64 %77 to i8
  %79 = getelementptr inbounds nuw i8, ptr %2, i64 10
  store i8 %78, ptr %79, align 1, !tbaa !7
  %80 = lshr i64 %70, 32
  %81 = trunc i64 %80 to i8
  %82 = getelementptr inbounds nuw i8, ptr %2, i64 11
  store i8 %81, ptr %82, align 1, !tbaa !7
  %83 = lshr i64 %70, 24
  %84 = trunc i64 %83 to i8
  %85 = getelementptr inbounds nuw i8, ptr %2, i64 12
  store i8 %84, ptr %85, align 1, !tbaa !7
  %86 = lshr i64 %70, 16
  %87 = trunc i64 %86 to i8
  %88 = getelementptr inbounds nuw i8, ptr %2, i64 13
  store i8 %87, ptr %88, align 1, !tbaa !7
  %89 = lshr i64 %70, 8
  %90 = trunc i64 %89 to i8
  %91 = getelementptr inbounds nuw i8, ptr %2, i64 14
  store i8 %90, ptr %91, align 1, !tbaa !7
  %92 = trunc i64 %70 to i8
  %93 = getelementptr inbounds nuw i8, ptr %2, i64 15
  store i8 %92, ptr %93, align 1, !tbaa !7
  %94 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %95 = load i64, ptr %94, align 16, !tbaa !10
  %96 = lshr i64 %95, 56
  %97 = trunc nuw i64 %96 to i8
  %98 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store i8 %97, ptr %98, align 1, !tbaa !7
  %99 = lshr i64 %95, 48
  %100 = trunc i64 %99 to i8
  %101 = getelementptr inbounds nuw i8, ptr %2, i64 17
  store i8 %100, ptr %101, align 1, !tbaa !7
  %102 = lshr i64 %95, 40
  %103 = trunc i64 %102 to i8
  %104 = getelementptr inbounds nuw i8, ptr %2, i64 18
  store i8 %103, ptr %104, align 1, !tbaa !7
  %105 = lshr i64 %95, 32
  %106 = trunc i64 %105 to i8
  %107 = getelementptr inbounds nuw i8, ptr %2, i64 19
  store i8 %106, ptr %107, align 1, !tbaa !7
  %108 = lshr i64 %95, 24
  %109 = trunc i64 %108 to i8
  %110 = getelementptr inbounds nuw i8, ptr %2, i64 20
  store i8 %109, ptr %110, align 1, !tbaa !7
  %111 = lshr i64 %95, 16
  %112 = trunc i64 %111 to i8
  %113 = getelementptr inbounds nuw i8, ptr %2, i64 21
  store i8 %112, ptr %113, align 1, !tbaa !7
  %114 = lshr i64 %95, 8
  %115 = trunc i64 %114 to i8
  %116 = getelementptr inbounds nuw i8, ptr %2, i64 22
  store i8 %115, ptr %116, align 1, !tbaa !7
  %117 = trunc i64 %95 to i8
  %118 = getelementptr inbounds nuw i8, ptr %2, i64 23
  store i8 %117, ptr %118, align 1, !tbaa !7
  %119 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %120 = load i64, ptr %119, align 8, !tbaa !10
  %121 = lshr i64 %120, 56
  %122 = trunc nuw i64 %121 to i8
  %123 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i8 %122, ptr %123, align 1, !tbaa !7
  %124 = lshr i64 %120, 48
  %125 = trunc i64 %124 to i8
  %126 = getelementptr inbounds nuw i8, ptr %2, i64 25
  store i8 %125, ptr %126, align 1, !tbaa !7
  %127 = lshr i64 %120, 40
  %128 = trunc i64 %127 to i8
  %129 = getelementptr inbounds nuw i8, ptr %2, i64 26
  store i8 %128, ptr %129, align 1, !tbaa !7
  %130 = lshr i64 %120, 32
  %131 = trunc i64 %130 to i8
  %132 = getelementptr inbounds nuw i8, ptr %2, i64 27
  store i8 %131, ptr %132, align 1, !tbaa !7
  %133 = lshr i64 %120, 24
  %134 = trunc i64 %133 to i8
  %135 = getelementptr inbounds nuw i8, ptr %2, i64 28
  store i8 %134, ptr %135, align 1, !tbaa !7
  %136 = lshr i64 %120, 16
  %137 = trunc i64 %136 to i8
  %138 = getelementptr inbounds nuw i8, ptr %2, i64 29
  store i8 %137, ptr %138, align 1, !tbaa !7
  %139 = lshr i64 %120, 8
  %140 = trunc i64 %139 to i8
  %141 = getelementptr inbounds nuw i8, ptr %2, i64 30
  store i8 %140, ptr %141, align 1, !tbaa !7
  %142 = trunc i64 %120 to i8
  %143 = getelementptr inbounds nuw i8, ptr %2, i64 31
  store i8 %142, ptr %143, align 1, !tbaa !7
  %144 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %145 = load i64, ptr %144, align 16, !tbaa !10
  %146 = lshr i64 %145, 56
  %147 = trunc nuw i64 %146 to i8
  %148 = getelementptr inbounds nuw i8, ptr %2, i64 32
  store i8 %147, ptr %148, align 1, !tbaa !7
  %149 = lshr i64 %145, 48
  %150 = trunc i64 %149 to i8
  %151 = getelementptr inbounds nuw i8, ptr %2, i64 33
  store i8 %150, ptr %151, align 1, !tbaa !7
  %152 = lshr i64 %145, 40
  %153 = trunc i64 %152 to i8
  %154 = getelementptr inbounds nuw i8, ptr %2, i64 34
  store i8 %153, ptr %154, align 1, !tbaa !7
  %155 = lshr i64 %145, 32
  %156 = trunc i64 %155 to i8
  %157 = getelementptr inbounds nuw i8, ptr %2, i64 35
  store i8 %156, ptr %157, align 1, !tbaa !7
  %158 = lshr i64 %145, 24
  %159 = trunc i64 %158 to i8
  %160 = getelementptr inbounds nuw i8, ptr %2, i64 36
  store i8 %159, ptr %160, align 1, !tbaa !7
  %161 = lshr i64 %145, 16
  %162 = trunc i64 %161 to i8
  %163 = getelementptr inbounds nuw i8, ptr %2, i64 37
  store i8 %162, ptr %163, align 1, !tbaa !7
  %164 = lshr i64 %145, 8
  %165 = trunc i64 %164 to i8
  %166 = getelementptr inbounds nuw i8, ptr %2, i64 38
  store i8 %165, ptr %166, align 1, !tbaa !7
  %167 = trunc i64 %145 to i8
  %168 = getelementptr inbounds nuw i8, ptr %2, i64 39
  store i8 %167, ptr %168, align 1, !tbaa !7
  %169 = getelementptr inbounds nuw i8, ptr %4, i64 40
  %170 = load i64, ptr %169, align 8, !tbaa !10
  %171 = lshr i64 %170, 56
  %172 = trunc nuw i64 %171 to i8
  %173 = getelementptr inbounds nuw i8, ptr %2, i64 40
  store i8 %172, ptr %173, align 1, !tbaa !7
  %174 = lshr i64 %170, 48
  %175 = trunc i64 %174 to i8
  %176 = getelementptr inbounds nuw i8, ptr %2, i64 41
  store i8 %175, ptr %176, align 1, !tbaa !7
  %177 = lshr i64 %170, 40
  %178 = trunc i64 %177 to i8
  %179 = getelementptr inbounds nuw i8, ptr %2, i64 42
  store i8 %178, ptr %179, align 1, !tbaa !7
  %180 = lshr i64 %170, 32
  %181 = trunc i64 %180 to i8
  %182 = getelementptr inbounds nuw i8, ptr %2, i64 43
  store i8 %181, ptr %182, align 1, !tbaa !7
  %183 = lshr i64 %170, 24
  %184 = trunc i64 %183 to i8
  %185 = getelementptr inbounds nuw i8, ptr %2, i64 44
  store i8 %184, ptr %185, align 1, !tbaa !7
  %186 = lshr i64 %170, 16
  %187 = trunc i64 %186 to i8
  %188 = getelementptr inbounds nuw i8, ptr %2, i64 45
  store i8 %187, ptr %188, align 1, !tbaa !7
  %189 = lshr i64 %170, 8
  %190 = trunc i64 %189 to i8
  %191 = getelementptr inbounds nuw i8, ptr %2, i64 46
  store i8 %190, ptr %191, align 1, !tbaa !7
  %192 = trunc i64 %170 to i8
  %193 = getelementptr inbounds nuw i8, ptr %2, i64 47
  store i8 %192, ptr %193, align 1, !tbaa !7
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @_ZL16sha384_transformPmPKh(ptr nofree noundef nonnull captures(none) %0, ptr nofree noundef readonly captures(none) %1) unnamed_addr #0 {
  %3 = alloca [80 x i64], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6
  br label %4

4:                                                ; preds = %2, %4
  %5 = phi i64 [ 0, %2 ], [ %46, %4 ]
  %6 = shl nuw nsw i64 %5, 3
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 %6
  %8 = load i8, ptr %7, align 1, !tbaa !7
  %9 = zext i8 %8 to i64
  %10 = shl nuw i64 %9, 56
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 1
  %12 = load i8, ptr %11, align 1, !tbaa !7
  %13 = zext i8 %12 to i64
  %14 = shl nuw nsw i64 %13, 48
  %15 = or disjoint i64 %14, %10
  %16 = getelementptr inbounds nuw i8, ptr %7, i64 2
  %17 = load i8, ptr %16, align 1, !tbaa !7
  %18 = zext i8 %17 to i64
  %19 = shl nuw nsw i64 %18, 40
  %20 = or disjoint i64 %15, %19
  %21 = getelementptr inbounds nuw i8, ptr %7, i64 3
  %22 = load i8, ptr %21, align 1, !tbaa !7
  %23 = zext i8 %22 to i64
  %24 = shl nuw nsw i64 %23, 32
  %25 = or disjoint i64 %20, %24
  %26 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %27 = load i8, ptr %26, align 1, !tbaa !7
  %28 = zext i8 %27 to i64
  %29 = shl nuw nsw i64 %28, 24
  %30 = or disjoint i64 %25, %29
  %31 = getelementptr inbounds nuw i8, ptr %7, i64 5
  %32 = load i8, ptr %31, align 1, !tbaa !7
  %33 = zext i8 %32 to i64
  %34 = shl nuw nsw i64 %33, 16
  %35 = or disjoint i64 %30, %34
  %36 = getelementptr inbounds nuw i8, ptr %7, i64 6
  %37 = load i8, ptr %36, align 1, !tbaa !7
  %38 = zext i8 %37 to i64
  %39 = shl nuw nsw i64 %38, 8
  %40 = or i64 %35, %39
  %41 = getelementptr inbounds nuw i8, ptr %7, i64 7
  %42 = load i8, ptr %41, align 1, !tbaa !7
  %43 = zext i8 %42 to i64
  %44 = or i64 %40, %43
  %45 = getelementptr inbounds nuw [8 x i8], ptr %3, i64 %5
  store i64 %44, ptr %45, align 8, !tbaa !10
  %46 = add nuw nsw i64 %5, 1
  %47 = icmp eq i64 %46, 16
  br i1 %47, label %64, label %4, !llvm.loop !12

48:                                               ; preds = %64
  %49 = load i64, ptr %0, align 8, !tbaa !10
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %51 = load i64, ptr %50, align 8, !tbaa !10
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %53 = load i64, ptr %52, align 8, !tbaa !10
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %55 = load i64, ptr %54, align 8, !tbaa !10
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %57 = load i64, ptr %56, align 8, !tbaa !10
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %59 = load i64, ptr %58, align 8, !tbaa !10
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %61 = load i64, ptr %60, align 8, !tbaa !10
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %63 = load i64, ptr %62, align 8, !tbaa !10
  br label %99

64:                                               ; preds = %4, %64
  %65 = phi i64 [ %88, %64 ], [ 16, %4 ]
  %66 = getelementptr [8 x i8], ptr %3, i64 %65
  %67 = getelementptr i8, ptr %66, i64 -120
  %68 = load i64, ptr %67, align 8, !tbaa !10
  %69 = tail call i64 @llvm.fshl.i64(i64 %68, i64 %68, i64 63)
  %70 = tail call i64 @llvm.fshl.i64(i64 %68, i64 %68, i64 56)
  %71 = xor i64 %69, %70
  %72 = lshr i64 %68, 7
  %73 = xor i64 %71, %72
  %74 = getelementptr i8, ptr %66, i64 -16
  %75 = load i64, ptr %74, align 8, !tbaa !10
  %76 = tail call i64 @llvm.fshl.i64(i64 %75, i64 %75, i64 45)
  %77 = tail call i64 @llvm.fshl.i64(i64 %75, i64 %75, i64 3)
  %78 = xor i64 %76, %77
  %79 = lshr i64 %75, 6
  %80 = xor i64 %78, %79
  %81 = getelementptr i8, ptr %66, i64 -128
  %82 = load i64, ptr %81, align 8, !tbaa !10
  %83 = add i64 %73, %82
  %84 = getelementptr i8, ptr %66, i64 -56
  %85 = load i64, ptr %84, align 8, !tbaa !10
  %86 = add i64 %83, %85
  %87 = add i64 %86, %80
  store i64 %87, ptr %66, align 8, !tbaa !10
  %88 = add nuw nsw i64 %65, 1
  %89 = icmp eq i64 %88, 80
  br i1 %89, label %48, label %64, !llvm.loop !13

90:                                               ; preds = %99
  %91 = add i64 %137, %49
  store i64 %91, ptr %0, align 8, !tbaa !10
  %92 = add i64 %101, %51
  store i64 %92, ptr %50, align 8, !tbaa !10
  %93 = add i64 %102, %53
  store i64 %93, ptr %52, align 8, !tbaa !10
  %94 = add i64 %103, %55
  store i64 %94, ptr %54, align 8, !tbaa !10
  %95 = add i64 %136, %57
  store i64 %95, ptr %56, align 8, !tbaa !10
  %96 = add i64 %105, %59
  store i64 %96, ptr %58, align 8, !tbaa !10
  %97 = add i64 %106, %61
  store i64 %97, ptr %60, align 8, !tbaa !10
  %98 = add i64 %107, %63
  store i64 %98, ptr %62, align 8, !tbaa !10
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6
  ret void

99:                                               ; preds = %48, %99
  %100 = phi i64 [ 0, %48 ], [ %138, %99 ]
  %101 = phi i64 [ %49, %48 ], [ %137, %99 ]
  %102 = phi i64 [ %51, %48 ], [ %101, %99 ]
  %103 = phi i64 [ %53, %48 ], [ %102, %99 ]
  %104 = phi i64 [ %55, %48 ], [ %103, %99 ]
  %105 = phi i64 [ %57, %48 ], [ %136, %99 ]
  %106 = phi i64 [ %59, %48 ], [ %105, %99 ]
  %107 = phi i64 [ %61, %48 ], [ %106, %99 ]
  %108 = phi i64 [ %63, %48 ], [ %107, %99 ]
  %109 = tail call i64 @llvm.fshl.i64(i64 %105, i64 %105, i64 50)
  %110 = tail call i64 @llvm.fshl.i64(i64 %105, i64 %105, i64 46)
  %111 = xor i64 %109, %110
  %112 = tail call i64 @llvm.fshl.i64(i64 %105, i64 %105, i64 23)
  %113 = xor i64 %111, %112
  %114 = and i64 %105, %106
  %115 = xor i64 %105, -1
  %116 = and i64 %107, %115
  %117 = or i64 %114, %116
  %118 = getelementptr inbounds nuw [8 x i8], ptr @_ZL1K, i64 %100
  %119 = load i64, ptr %118, align 8, !tbaa !10
  %120 = getelementptr inbounds nuw [8 x i8], ptr %3, i64 %100
  %121 = load i64, ptr %120, align 8, !tbaa !10
  %122 = add i64 %117, %108
  %123 = add i64 %122, %113
  %124 = add i64 %123, %119
  %125 = add i64 %124, %121
  %126 = tail call i64 @llvm.fshl.i64(i64 %101, i64 %101, i64 36)
  %127 = tail call i64 @llvm.fshl.i64(i64 %101, i64 %101, i64 30)
  %128 = xor i64 %126, %127
  %129 = tail call i64 @llvm.fshl.i64(i64 %101, i64 %101, i64 25)
  %130 = xor i64 %128, %129
  %131 = xor i64 %102, %103
  %132 = and i64 %101, %131
  %133 = and i64 %102, %103
  %134 = xor i64 %132, %133
  %135 = add i64 %130, %134
  %136 = add i64 %125, %104
  %137 = add i64 %135, %125
  %138 = add nuw nsw i64 %100, 1
  %139 = icmp eq i64 %138, 80
  br i1 %139, label %90, label %99, !llvm.loop !14
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #2

; Function Attrs: mustprogress nofree norecurse nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #3 {
  %1 = alloca [8 x i64], align 16
  %2 = alloca [128 x i8], align 16
  %3 = alloca [48 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %1, ptr noundef nonnull align 16 dereferenceable(64) @__const._Z6sha384PKvmPh.state, i64 64, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 14
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 2 dereferenceable(106) %4, i8 0, i64 106, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(13) %2, ptr noundef nonnull align 1 dereferenceable(13) @.str, i64 13, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 13
  store i8 -128, ptr %5, align 1, !tbaa !7
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 120
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 127
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(7) %6, i8 0, i64 7, i1 false)
  store i8 104, ptr %7, align 1, !tbaa !7
  call fastcc void @_ZL16sha384_transformPmPKh(ptr noundef %1, ptr noundef nonnull %2)
  %8 = load i64, ptr %1, align 16, !tbaa !10
  %9 = lshr i64 %8, 56
  %10 = trunc nuw i64 %9 to i8
  store i8 %10, ptr %3, align 16, !tbaa !7
  %11 = lshr i64 %8, 48
  %12 = trunc i64 %11 to i8
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 1
  store i8 %12, ptr %13, align 1, !tbaa !7
  %14 = lshr i64 %8, 40
  %15 = trunc i64 %14 to i8
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 2
  store i8 %15, ptr %16, align 2, !tbaa !7
  %17 = lshr i64 %8, 32
  %18 = trunc i64 %17 to i8
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 3
  store i8 %18, ptr %19, align 1, !tbaa !7
  %20 = lshr i64 %8, 24
  %21 = trunc i64 %20 to i8
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 4
  store i8 %21, ptr %22, align 4, !tbaa !7
  %23 = lshr i64 %8, 16
  %24 = trunc i64 %23 to i8
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 5
  store i8 %24, ptr %25, align 1, !tbaa !7
  %26 = lshr i64 %8, 8
  %27 = trunc i64 %26 to i8
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 6
  store i8 %27, ptr %28, align 2, !tbaa !7
  %29 = trunc i64 %8 to i8
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 7
  store i8 %29, ptr %30, align 1, !tbaa !7
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %32 = load i64, ptr %31, align 8, !tbaa !10
  %33 = lshr i64 %32, 56
  %34 = trunc nuw i64 %33 to i8
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i8 %34, ptr %35, align 8, !tbaa !7
  %36 = lshr i64 %32, 48
  %37 = trunc i64 %36 to i8
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 9
  store i8 %37, ptr %38, align 1, !tbaa !7
  %39 = lshr i64 %32, 40
  %40 = trunc i64 %39 to i8
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 10
  store i8 %40, ptr %41, align 2, !tbaa !7
  %42 = lshr i64 %32, 32
  %43 = trunc i64 %42 to i8
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 11
  store i8 %43, ptr %44, align 1, !tbaa !7
  %45 = lshr i64 %32, 24
  %46 = trunc i64 %45 to i8
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 12
  store i8 %46, ptr %47, align 4, !tbaa !7
  %48 = lshr i64 %32, 16
  %49 = trunc i64 %48 to i8
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 13
  store i8 %49, ptr %50, align 1, !tbaa !7
  %51 = lshr i64 %32, 8
  %52 = trunc i64 %51 to i8
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 14
  store i8 %52, ptr %53, align 2, !tbaa !7
  %54 = trunc i64 %32 to i8
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 15
  store i8 %54, ptr %55, align 1, !tbaa !7
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %57 = load i64, ptr %56, align 16, !tbaa !10
  %58 = lshr i64 %57, 56
  %59 = trunc nuw i64 %58 to i8
  %60 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i8 %59, ptr %60, align 16, !tbaa !7
  %61 = lshr i64 %57, 48
  %62 = trunc i64 %61 to i8
  %63 = getelementptr inbounds nuw i8, ptr %3, i64 17
  store i8 %62, ptr %63, align 1, !tbaa !7
  %64 = lshr i64 %57, 40
  %65 = trunc i64 %64 to i8
  %66 = getelementptr inbounds nuw i8, ptr %3, i64 18
  store i8 %65, ptr %66, align 2, !tbaa !7
  %67 = lshr i64 %57, 32
  %68 = trunc i64 %67 to i8
  %69 = getelementptr inbounds nuw i8, ptr %3, i64 19
  store i8 %68, ptr %69, align 1, !tbaa !7
  %70 = lshr i64 %57, 24
  %71 = trunc i64 %70 to i8
  %72 = getelementptr inbounds nuw i8, ptr %3, i64 20
  store i8 %71, ptr %72, align 4, !tbaa !7
  %73 = lshr i64 %57, 16
  %74 = trunc i64 %73 to i8
  %75 = getelementptr inbounds nuw i8, ptr %3, i64 21
  store i8 %74, ptr %75, align 1, !tbaa !7
  %76 = lshr i64 %57, 8
  %77 = trunc i64 %76 to i8
  %78 = getelementptr inbounds nuw i8, ptr %3, i64 22
  store i8 %77, ptr %78, align 2, !tbaa !7
  %79 = trunc i64 %57 to i8
  %80 = getelementptr inbounds nuw i8, ptr %3, i64 23
  store i8 %79, ptr %80, align 1, !tbaa !7
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %82 = load i64, ptr %81, align 8, !tbaa !10
  %83 = lshr i64 %82, 56
  %84 = trunc nuw i64 %83 to i8
  %85 = getelementptr inbounds nuw i8, ptr %3, i64 24
  store i8 %84, ptr %85, align 8, !tbaa !7
  %86 = lshr i64 %82, 48
  %87 = trunc i64 %86 to i8
  %88 = getelementptr inbounds nuw i8, ptr %3, i64 25
  store i8 %87, ptr %88, align 1, !tbaa !7
  %89 = lshr i64 %82, 40
  %90 = trunc i64 %89 to i8
  %91 = getelementptr inbounds nuw i8, ptr %3, i64 26
  store i8 %90, ptr %91, align 2, !tbaa !7
  %92 = lshr i64 %82, 32
  %93 = trunc i64 %92 to i8
  %94 = getelementptr inbounds nuw i8, ptr %3, i64 27
  store i8 %93, ptr %94, align 1, !tbaa !7
  %95 = lshr i64 %82, 24
  %96 = trunc i64 %95 to i8
  %97 = getelementptr inbounds nuw i8, ptr %3, i64 28
  store i8 %96, ptr %97, align 4, !tbaa !7
  %98 = lshr i64 %82, 16
  %99 = trunc i64 %98 to i8
  %100 = getelementptr inbounds nuw i8, ptr %3, i64 29
  store i8 %99, ptr %100, align 1, !tbaa !7
  %101 = lshr i64 %82, 8
  %102 = trunc i64 %101 to i8
  %103 = getelementptr inbounds nuw i8, ptr %3, i64 30
  store i8 %102, ptr %103, align 2, !tbaa !7
  %104 = trunc i64 %82 to i8
  %105 = getelementptr inbounds nuw i8, ptr %3, i64 31
  store i8 %104, ptr %105, align 1, !tbaa !7
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %107 = load i64, ptr %106, align 16, !tbaa !10
  %108 = lshr i64 %107, 56
  %109 = trunc nuw i64 %108 to i8
  %110 = getelementptr inbounds nuw i8, ptr %3, i64 32
  store i8 %109, ptr %110, align 16, !tbaa !7
  %111 = lshr i64 %107, 48
  %112 = trunc i64 %111 to i8
  %113 = getelementptr inbounds nuw i8, ptr %3, i64 33
  store i8 %112, ptr %113, align 1, !tbaa !7
  %114 = lshr i64 %107, 40
  %115 = trunc i64 %114 to i8
  %116 = getelementptr inbounds nuw i8, ptr %3, i64 34
  store i8 %115, ptr %116, align 2, !tbaa !7
  %117 = lshr i64 %107, 32
  %118 = trunc i64 %117 to i8
  %119 = getelementptr inbounds nuw i8, ptr %3, i64 35
  store i8 %118, ptr %119, align 1, !tbaa !7
  %120 = lshr i64 %107, 24
  %121 = trunc i64 %120 to i8
  %122 = getelementptr inbounds nuw i8, ptr %3, i64 36
  store i8 %121, ptr %122, align 4, !tbaa !7
  %123 = lshr i64 %107, 16
  %124 = trunc i64 %123 to i8
  %125 = getelementptr inbounds nuw i8, ptr %3, i64 37
  store i8 %124, ptr %125, align 1, !tbaa !7
  %126 = lshr i64 %107, 8
  %127 = trunc i64 %126 to i8
  %128 = getelementptr inbounds nuw i8, ptr %3, i64 38
  store i8 %127, ptr %128, align 2, !tbaa !7
  %129 = trunc i64 %107 to i8
  %130 = getelementptr inbounds nuw i8, ptr %3, i64 39
  store i8 %129, ptr %130, align 1, !tbaa !7
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %132 = load i64, ptr %131, align 8, !tbaa !10
  %133 = lshr i64 %132, 56
  %134 = trunc nuw i64 %133 to i8
  %135 = getelementptr inbounds nuw i8, ptr %3, i64 40
  store i8 %134, ptr %135, align 8, !tbaa !7
  %136 = lshr i64 %132, 48
  %137 = trunc i64 %136 to i8
  %138 = getelementptr inbounds nuw i8, ptr %3, i64 41
  store i8 %137, ptr %138, align 1, !tbaa !7
  %139 = lshr i64 %132, 40
  %140 = trunc i64 %139 to i8
  %141 = getelementptr inbounds nuw i8, ptr %3, i64 42
  store i8 %140, ptr %141, align 2, !tbaa !7
  %142 = lshr i64 %132, 32
  %143 = trunc i64 %142 to i8
  %144 = getelementptr inbounds nuw i8, ptr %3, i64 43
  store i8 %143, ptr %144, align 1, !tbaa !7
  %145 = lshr i64 %132, 24
  %146 = trunc i64 %145 to i8
  %147 = getelementptr inbounds nuw i8, ptr %3, i64 44
  store i8 %146, ptr %147, align 4, !tbaa !7
  %148 = lshr i64 %132, 16
  %149 = trunc i64 %148 to i8
  %150 = getelementptr inbounds nuw i8, ptr %3, i64 45
  store i8 %149, ptr %150, align 1, !tbaa !7
  %151 = lshr i64 %132, 8
  %152 = trunc i64 %151 to i8
  %153 = getelementptr inbounds nuw i8, ptr %3, i64 46
  store i8 %152, ptr %153, align 2, !tbaa !7
  %154 = trunc i64 %132 to i8
  %155 = getelementptr inbounds nuw i8, ptr %3, i64 47
  store i8 %154, ptr %155, align 1, !tbaa !7
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6
  br label %159

156:                                              ; preds = %159
  %157 = load ptr, ptr @stdout, align 8, !tbaa !15
  %158 = tail call i32 @putc(i32 noundef 10, ptr noundef %157), !inline_history !18
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6
  ret i32 0

159:                                              ; preds = %0, %159
  %160 = phi i64 [ 0, %0 ], [ %165, %159 ]
  %161 = getelementptr inbounds nuw i8, ptr %3, i64 %160
  %162 = load i8, ptr %161, align 1, !tbaa !7
  %163 = zext i8 %162 to i32
  %164 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, i32 noundef %163)
  %165 = add nuw nsw i64 %160, 1
  %166 = icmp eq i64 %165, 48
  br i1 %166, label %156, label %159, !llvm.loop !19
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #4

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @putc(i32 noundef, ptr noundef captures(none)) local_unnamed_addr #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #5

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #3 = { mustprogress nofree norecurse nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nounwind }

!llvm.module.flags = !{!0}
!llvm.ident = !{!1}
!llvm.errno.tbaa = !{!2}

!0 = !{i32 7, !"uwtable", i32 2}
!1 = !{!"clang version 23.1.8 (Fedora 23.1.8-2.fc45)"}
!2 = !{!3, !4, i64 0}
!3 = !{!"__libc_errno", !4, i64 0}
!4 = !{!"int", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{!5, !5, i64 0}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!11, !11, i64 0}
!11 = !{!"long", !5, i64 0}
!12 = distinct !{!12, !9}
!13 = distinct !{!13, !9}
!14 = distinct !{!14, !9}
!15 = !{!16, !16, i64 0}
!16 = !{!"p1 _ZTS8_IO_FILE", !17, i64 0}
!17 = !{!"any pointer", !5, i64 0}
!18 = distinct !{null}
!19 = distinct !{!19, !9}
