set -e

clang++ -emit-llvm -S playground/test.cpp -o playground/test.ll -O2
$1 playground/out playground/test.ll
cat playground/out/test.luau
merry run runtime/bootstrap.luau
