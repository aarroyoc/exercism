;;; resistor-color-duo.el --- Resistor Color Duo (exercism)  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:

(defvar *colors* '("black" "brown" "red" "orange" "yellow" "green" "blue" "violet" "grey" "white"))

(defun value (colors)
  (let ((c1 (seq-position *colors* (car colors)))
        (c2 (seq-position *colors* (cadr colors))))
    (+ (* c1 10) c2)))


(provide 'resistor-color-duo)
;;; resistor-color-duo.el ends here
