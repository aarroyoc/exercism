(ns reverse-string
  (:require [clojure.string :as str]))

(defn reverse-string [s]
  (loop [s (vec s)
         r []]
    (if (empty? s)
        (str/join r)
	(let [c (peek s)]
	  (recur (pop s) (conj r c))))))
