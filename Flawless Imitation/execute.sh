mkdir -p out

find src -name "*.js" -print0 | while IFS= read -r -d '' file; do
    output=${file/src/out}
    path=$(dirname "$output")
    mkdir -p "$path"
    cp "$file" "${output%.js}_clone.js"
done