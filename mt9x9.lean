-- 9x9 multiplication table in Lean
-- CC0, Wei-Lun Chao <bluebat@member.fsf.org>, 2026.
-- lean --run mt9x9.lean

def main : IO Unit := do
    for i in [1:10:3] do
        for j in [1:10] do
            for k in [i,i+1,i+2] do
                IO.print s!"{k}x{j}="
                if k*j < 10 then
                    IO.print " "
                IO.print s!"{k*j}\t"
            IO.print "\n"
        IO.println ""
