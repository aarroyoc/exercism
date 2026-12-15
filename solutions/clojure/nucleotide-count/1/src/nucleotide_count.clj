(ns nucleotide-count)

(defn count-of-nucleotide-in-strand [nucleotide strand]
  (if ((set "GCAT") nucleotide)
    (count (filter #(= % nucleotide) strand))
    (throw (IllegalArgumentException. "invalid strand"))))


(defn nucleotide-counts [strand]
  (reduce #(assoc %1 %2 (count-of-nucleotide-in-strand %2 strand)) {\A 0 \T 0 \C 0 \G 0} (set strand)))
