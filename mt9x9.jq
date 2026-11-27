# 9x9 multiplication table in jq
# CC0, Wei-Lun Chao <bluebat@member.fsf.org>, 2026.
# jq -n --raw-output0 -f mt9x9.jq

range(1;10;3) as $i | range(1;10) as $j | range($i;$i+3) as $k |
    "\($k)x\($j)=",
    if $k*$j<10 then " " else empty end,
    "\($k*$j)\t",
    if $k==$i+2 then if $j==9 then "\n\n" else "\n" end else empty end
