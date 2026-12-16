(ns isogram
  (:require [clojure.string :as str]))

(defn isogram?
  "Returns true if the given string is an isogram;
  otherwise, it returns false."
  [s]
  (let [clean (str/lower-case (str/replace s #"[^A-Za-z]" ""))]
    (= (count clean)
       (count (set clean)))))
