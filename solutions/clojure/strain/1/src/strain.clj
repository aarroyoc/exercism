(ns strain)

(defn retain
  "Keeps the items in coll for which (pred item) returns true."
  [pred coll]
  (loop [v (vector)
         c coll]
    (let [x (first c)]
      (if x
        (if (pred x)
          (recur (conj v x) (rest c))
          (recur v (rest c)))
        v))))
        

(defn discard
  "Removes the items in coll for which (pred item) returns true."
  [pred coll]
  (loop [v (vector)
         c coll]
    (let [x (first c)]
      (if x
        (if (not (pred x))
          (recur (conj v x) (rest c))
          (recur v (rest c)))
        v))))
