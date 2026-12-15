(ns grains)

(defn square
  "Returns the number of grains on the n-th chessboard square."
  [n]
  (loop [out 1N
         c n]
    (if (= 1 c)
      out
      (recur (* out 2N) (- c 1)))))

(defn total
  "Returns the total number of grains on the chessboard."
  []
  (apply + (map square (range 1 65))))
