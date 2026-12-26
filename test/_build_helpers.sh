# Builds helper libraries with the system compiler
build_helper_libs() {
    build_dir=$(mktemp -d)

    local helper_objs=()
    local src obj
    for src in "$TEST_DIR"/chapter_*/helper_libs/*.c; do
      [[ -f "$src" ]] || continue
      obj="$build_dir/$(basename "$src" .c).o"
      cc -c "$src" -o "$obj"
      helper_objs+=("$obj")
    done

    helper_link=()
    if (( ${#helper_objs[@]} > 0 )); then
      ar rcs "$build_dir/libhelpers.a" "${helper_objs[@]}"
      helper_link=("-L$build_dir" -lhelpers)
    fi
}
