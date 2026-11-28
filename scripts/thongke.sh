#!/bin/bash

echo "================================"
echo "    CHUONG TRINH THONG KE SV"
echo "================================"

FILE="data/sinhvien.txt"
REPORT="result/baocao.txt"

if [ -f "$FILE" ]; then
    COUNT=$(wc -l < "$FILE")

    echo "So luong sinh vien: $COUNT"
    echo "Danh sach sinh vien:"
    cat "$FILE"

    {
        echo "BAO CAO THONG KE SINH VIEN"
        echo "So luong sinh vien: $COUNT"
        echo "Danh sach sinh vien:"
        cat "$FILE"
    } > "$REPORT"

    echo "Da tao bao cao thanh cong!"
else
    echo "Khong tim thay file sinhvien.txt"
fi
