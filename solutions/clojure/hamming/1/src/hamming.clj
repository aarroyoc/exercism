(ns hamming)

(defn count-if-dif [c [s1 s2]]
  (if (= s1 s2)
    c
    (+ c 1)))

(defn distance
  "Returns the hamming distance between two DNA strands."
  [strand1 strand2]
  (if (not= (count strand1) (count strand2))
      (throw (IllegalArgumentException. "strands must be of equal length"))
    (reduce count-if-dif 0 (map vector strand1 strand2))))
