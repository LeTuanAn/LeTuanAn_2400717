
#!/bin/bash

dem=0

while IFS=',' read -r ma ten sobuoi hocphi
do
    if [ "$ma" = "Ma khoa hoc" ]; then
        continue
    fi

    hocphi=${hocphi//./}

    if [ "$hocphi" -gt 1000000 ]; then
        dem=$((dem+1))
    fi
done < khoahoc.csv

echo "So khoa hoc co hoc phi tren 1.000.000 VNĐ: $dem"

