(ns word-count
  (:require [clojure.string :as str]))

(defn word-count
  "Counts how many times each word occurs in the given string."
  [s]
  (let [clean (str/replace (str/replace s #"[^\w']" " ") #"(' | '|^'|'$)" " ")
        words (map str/lower-case (filter not-empty (str/split clean #" ")))]
    (reduce #(assoc %1 %2 (+ 1 (get %1 %2 0))) {} words)))
