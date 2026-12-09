#!/bin/bash
# SPDX-FileCopyrightText: 2026 Kou Moriyama
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "${1}行目のテスト失敗"
    res=1
}

res=0

out=$(echo "120 mm cm" | ./unitconv)
[ "${out}" = "12.0" ] || ng "$LINENO"

out=$(echo "1 inch mm" | ./unitconv)
[ "${out}" = "25.4" ] || ng "$LINENO"

out=$(echo "1 ft cm" | ./unitconv)
[ "${out}" = "30.48" ] || ng "$LINENO"

out=$(echo "1 g kg" | ./unitconv)
[ "${out}" = "0.001" ] || ng "$LINENO"

out=$(echo "1 kg g" | ./unitconv)
[ "${out}" = "1000.0" ] || ng "$LINENO"

out=$(echo "1 t kg" | ./unitconv)
[ "${out}" = "1000.0" ] || ng "$LINENO"

out=$(echo "1000 mg g" | ./unitconv)
[ "${out}" = "1.0" ] || ng "$LINENO"

out=$(echo "1 lb g" | ./unitconv)
[ "${out}" = "453.59237" ] || ng "$LINENO"

err=$(echo "120 mm yd" | ./unitconv 2>&1)
status=$?
[ "$status" -ne 0 ] || ng "$LINENO"
[ -n "$err" ] || ng "$LINENO"

err=$(echo "abc mm cm" | ./unitconv 2>&1)
status=$?
[ "$status" -ne 0 ] || ng "$LINENO"
[ -n "$err" ] || ng "$LINENO"

err=$(echo "120 mm" | ./unitconv 2>&1)
status=$?
[ "$status" -ne 0 ] || ng "$LINENO"
[ -n "$err" ] || ng "$LINENO"

err=$(echo "1 kg cm" | ./unitconv 2>&1)
status=$?
[ "$status" -ne 0 ] || ng "$LINENO"
[ -n "$err" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit "$res"
