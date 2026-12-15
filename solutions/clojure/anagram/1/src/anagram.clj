(ns anagram
  (:require [clojure.string :as str]))

(defn count-letters [word]
  (reduce #(assoc %1 %2 (+ 1 (get %1 %2 0))) {} (str/lower-case word)))

(defn anagrams-for
  "Returns all words from candidates that are anagrams of the given word."
  [word candidates]
  (let [c           (count-letters word)
        is-anagram? (fn [w] (and (= (count-letters w) c)
                              (not= (str/lower-case word) (str/lower-case w))))]
    (filter is-anagram? candidates)))
