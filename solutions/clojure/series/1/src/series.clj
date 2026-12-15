(ns series)

(defn slices
  "Returns all contiguous substrings of length n from the string s."
  [s n]
  (cond
    (zero? (count s)) (throw (IllegalArgumentException. "series cannot be empty"))
    (> n (count s)) (throw (IllegalArgumentException. "slice length cannot be greater than series length"))
    (zero? n) (throw (IllegalArgumentException. "slice length cannot be zero"))
    (neg? n) (throw (IllegalArgumentException. "slice length cannot be negative"))
    :else (for [i (range (+ 1 (- (count s) n)))]
            (subs s i (+ i n)))))
