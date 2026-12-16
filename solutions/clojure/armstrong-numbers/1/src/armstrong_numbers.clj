(ns armstrong-numbers)

(defn digits [num]
  (loop [ds []
        n num]
    (if (< n 10)
      (conj ds n)
      (recur (conj ds (mod n 10)) (bigint (/ n 10))))))



(defn armstrong?
  "Returns true if the given number is an Armstrong number;
  otherwise, it returns false."
  [num]
  (let [ds  (digits num)
        dsn (count ds)]
  (= num (reduce #(+ %1 (bigint (.pow (biginteger %2) dsn))) 0N ds))))
