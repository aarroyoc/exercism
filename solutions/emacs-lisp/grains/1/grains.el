;;; grains.el --- Grains exercise (exercism)  -*- lexical-binding: t; -*-

(defun square (n)
  (let ((i   1)
	(res 1))
    (while (< i n)
      (setf i (+ i 1))
      (setf res (* res 2)))
    res))

(defun total ()
  (let ((i   1)
	(res 0))
    (while (<= i 64)
      (setf res (+ res (square i)))
      (setf i (+ i 1)))
    res))

(provide 'grains)
;;; grains.el ends here
