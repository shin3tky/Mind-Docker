# mindc と mindrun が受け取るコマンドライン引数の上限。
check_arguments() {
    local LC_ALL=C
    local arg bytes index=0 total=0

    (( $# <= 256 )) || die "引数は 256 個までです"
    for arg in "$@"; do
        ((index += 1))
        bytes=${#arg}
        (( bytes <= 4096 )) || die "引数 ${index} は 4096 バイトまでです"
        ((total += bytes + 1)) # 終端の NUL を含める
        (( total <= 16384 )) || die "引数の合計は終端を含め 16384 バイトまでです"
    done
}
