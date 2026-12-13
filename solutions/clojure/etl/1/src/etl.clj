(ns etl)

(defn map-score [res [score letters]]
  (merge res
    (reduce #(merge %1 {%2 score}) {} (map clojure.string/lower-case letters))))

(defn transform
  [source]
  (reduce map-score {} source))

