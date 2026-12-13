(ns eliuds-eggs)

(defn egg-count
  "Returns the number of 1 bits in the binary representation of the given number."
  [num]
  (loop [n num
         e 0]
    (if (zero? n)
      e
      (recur (bit-shift-right n 1) (+ e (bit-and n 1))))))
      
            
