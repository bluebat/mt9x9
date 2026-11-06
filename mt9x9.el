#!/usr/bin/emacs --script
; 9x9 multiplication table in Elisp
; CC0, Wei-Lun Chao <bluebat@member.fsf.org>, 2026.
; ./mt9x9.el --no-site-file || emacs --no-site-file --script mt9x9.el

(dolist (i '(1 4 7))
    (dotimes (J 9)
        (setq j (+ J 1))
        (dolist (k (list i (+ i 1) (+ i 2)))
            (princ (format "%dx%d=%2d\t" k j (* k j)))
        )
        (princ "\n")
    )
    (terpri)
)
