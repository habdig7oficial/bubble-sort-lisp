(defun len (lst)
  (cond ((null lst) 0)
  (t (+ 1 (len (cdr lst))))
  ))

(defun sum (lst)
  (cond ((null lst) 0)
  (t (+ (car lst) (sum (cdr lst))))
  ))

(defun membro (elt lst)
  (cond
    ((null lst) nil)
    ((eql elt (car lst)) t)
    (t (member elt (cdr lst)))
    ))

(defun insersec (l1 l2)
  (cond
    ((null l1) l2)
    ((null l2) l1)
    (t 1)))


(defun add (l1 l2)
  (cond
    ((null l1) l2)
    ((null l2) l1)
    (t (cons (+ (car l1) (car l2)) (add (cdr l1) (cdr l2))))))

(print (add '(8 7 6 5)  '(1 2 3 4)))

(defun soma-nl* (lst lac)
  ())

(defun sum-nl (lst) (soma-nl* (car lst) (car lst))
       (cond
	 ((null lst) lac))
       (t (soma-nl* (cdr lst) ) (soma-nl* (car lst) lac))))


(defun delpri (elt lst)
(cond
  ((null lst) nil)
  ((elq elt (car lst) (cdr list))
   (t 1))))

;; fisish

(print (len  '(1 2 3 4)))

(print (sum  '(1 2 3 4)))


(defun delpri (elt lst)
(cond
  ((null lst) nil)
  ((eql elt (car lst)) (cdr lst))
  (t (cons (car lst) (delpri elt (cdr lst))) )))
  
   
(defun delall (elt lst)
(cond
  ((null lst) nil)
  ((eql elt (car lst)) (delpri elt (cdr lst)) )
  (t (cons (car lst) (delpri elt (cdr lst))) )))
  
   
   
   
(print (delpri 1 '(1 2 1 3 4 1)))
   
   
(print (delall 1 '(1 2 1 3 4 1)))
