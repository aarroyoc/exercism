(ns rna-transcription)

(def complement-rna {\G \C, \C \G, \T \A, \A \U})

(defn to-rna
  "Returns the RNA complement of the given DNA string sequence."
  [dna]
  (clojure.string/join (map complement-rna dna)))
