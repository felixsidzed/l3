set -e

$1 playground/out playground/test.ll
cat playground/out/test.luau
merry run src/bootstrap.luau
