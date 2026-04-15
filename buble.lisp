
(defun bubble-sort* (lst)
  ;(print lst)
  (let ((a (car lst)) (b (car (cdr lst))))
    ;(format t "A: ~d, B: ~d " a b)
    (cond
      ((null b) lst)
      ;((null b) (list b))
      ((> a b) (append (list b a) (bubble-sort* (cdr (cdr lst)))))
      (t (append (list a b) (bubble-sort* (cdr (cdr lst))))))))

(defun bubble-sort (lst aux)
  (print lst)
  (cond
        ((null lst) lst)
        ((eql aux (length lst)) lst)
	(t (bubble-sort (bubble-sort* (cons (car lst) (bubble-sort* (cdr lst)))) (+ 1 aux)))))
		    
;;; avarage
;(print (bubble-sort '(7 6 5 4 8 8) 0))

;;; test only wrapper 
;(print (bubble-sort* '(7 6 5 4 8)))

(print (bubble-sort '(15 14 13 12 11 10 9 8 7 6 5 4 3 2 1) 0))

;; (cond ((atom lst) lst) (t 1))
;;(bubble-sort* (cdr (cdr lst)))
