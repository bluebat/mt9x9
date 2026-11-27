; 9x9 multiplication table in Ioke
; CC0, Wei-Lun Chao <bluebat@member.fsf.org>, 2026.
; java -jar ioke.jar mt9x9.ik

i = 1
while(i <= 9,
    (1..9) each(j,
        (i..i+2) each(k,
            "#{k}x#{j}=" print
            if(k*j<10, " ", "") print
            "#{k*j}\t" print
        )
        "\n" print
    )
    i += 3
    "" println
)
