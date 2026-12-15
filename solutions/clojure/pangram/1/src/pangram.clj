(ns pangram
  (:require [clojure.set :as set]
            [clojure.string :as str]))

(def letters (set "abcdefghijklmnopqrstuvwxyz"))

(defn pangram?
  "Returns true if the given string is a pangram;
  otherwise, it returns false."
  [s]
  (= letters (set/intersection letters (set (str/lower-case s)))))
