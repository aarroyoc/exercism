(ns coordinate-transformation)

(defn translate2d 
  "Returns a function making use of a closure to
   perform a repeatable 2d translation of a coordinate pair."
  [dx dy]
  (let [x (atom dx)
        y (atom dy)]
  (fn [rx ry] (do
                [
                 (swap! x (fn [a] (+ a rx)))
                 (swap! y (fn [a] (+ a ry)))]
                )))
  )

(defn scale2d 
  "Returns a function making use of a closure to
   perform a repeatable 2d scale of a coordinate pair."
  [sx sy]
  (let [x (atom sx)
        y (atom sy)]
    (fn [rx ry]
      [
       (swap! x (fn [a] (* a rx)))
       (swap! y (fn [a] (* a ry)))])))

(defn compose-transform
  "Create a composition function that returns a function that 
   combines two functions to perform a repeatable transformation."
  [f g]
  (fn [x y]
    (apply g (f x y))))

(defn memoize-transform
  "Returns a function that memoizes the last result.
   If the arguments are the same as the last call,
   the memoized result is returned."
  [f]
  (let [last-x (atom nil)
        last-y (atom nil)
        last-result (atom nil)]
    (fn [x y]
      (if (and (= x @last-x) (= y @last-y))
        @last-result
        (let [r (f x y)]
          (swap! last-x (fn [a] x))
          (swap! last-y (fn [a] y))
          (swap! last-result (fn [a] r))
          r)))))