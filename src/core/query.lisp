;;;; query.lisp — Query and traversal operations on the ontology graph

(in-package #:whole-world.core)

;;; ---------------------------------------------------------------------------
;;; ALL-NODES / ALL-EDGES
;;; ---------------------------------------------------------------------------

(defun all-nodes (&key (ontology *ontology*))
  "Return a list of every node in the ontology."
  (let (result)
    (maphash (lambda (k v) (declare (ignore k)) (push v result))
             (%ontology-nodes ontology))
    result))

(defun all-edges (&key (ontology *ontology*))
  "Return the list of every edge in the ontology."
  (%ontology-edges ontology))

;;; ---------------------------------------------------------------------------
;;; FIND-NODES — search with optional filters
;;; ---------------------------------------------------------------------------

(defun find-nodes (&key type name-contains properties (ontology *ontology*))
  "Return a list of nodes matching the given criteria.
TYPE        — a class name (symbol); only nodes of that type are returned.
NAME-CONTAINS — a substring to match against node names (case-insensitive).
PROPERTIES  — an alist of (key . value) pairs that must all match."
  (let (results)
    (maphash
     (lambda (id node)
       (declare (ignore id))
       (when (and (or (null type) (typep node type))
                  (or (null name-contains)
                      (and (node-name node)
                           (search (string-downcase name-contains)
                                   (string-downcase (node-name node)))))
                  (or (null properties)
                      (every (lambda (pair)
                               (equal (get-property node (car pair))
                                      (cdr pair)))
                             properties)))
         (push node results)))
     (%ontology-nodes ontology))
    (sort results #'< :key #'node-id)))

;;; ---------------------------------------------------------------------------
;;; NODES-OF-TYPE
;;; ---------------------------------------------------------------------------

(defun nodes-of-type (type &key (ontology *ontology*))
  "Return all nodes that are instances of TYPE (a class name symbol)."
  (find-nodes :type type :ontology ontology))

;;; ---------------------------------------------------------------------------
;;; FIND-EDGES — search edges
;;; ---------------------------------------------------------------------------

(defun find-edges (&key source target relation (ontology *ontology*))
  "Return edges matching the given criteria.
SOURCE / TARGET — ontology-node instances or NIL.
RELATION       — a keyword or NIL."
  (remove-if-not
   (lambda (e)
     (and (or (null source) (eql (node-id (edge-source e)) (node-id source)))
          (or (null target) (eql (node-id (edge-target e)) (node-id target)))
          (or (null relation) (eq (edge-relation e) relation))))
   (%ontology-edges ontology)))

;;; ---------------------------------------------------------------------------
;;; OUTGOING-EDGES / INCOMING-EDGES
;;; ---------------------------------------------------------------------------

(defun outgoing-edges (node &key relation (ontology *ontology*))
  "Return all edges whose source is NODE, optionally filtered by RELATION."
  (let ((edges (gethash (node-id node) (%outgoing-index ontology))))
    (if relation
        (remove-if-not (lambda (e) (eq (edge-relation e) relation)) edges)
        edges)))

(defun incoming-edges (node &key relation (ontology *ontology*))
  "Return all edges whose target is NODE, optionally filtered by RELATION."
  (let ((edges (gethash (node-id node) (%incoming-index ontology))))
    (if relation
        (remove-if-not (lambda (e) (eq (edge-relation e) relation)) edges)
        edges)))

;;; ---------------------------------------------------------------------------
;;; FIND-RELATED — follow one hop of a relation
;;; ---------------------------------------------------------------------------

(defun find-related (node relation &key (direction :outgoing) (ontology *ontology*))
  "Return nodes related to NODE via RELATION.
DIRECTION is :OUTGOING (default), :INCOMING, or :BOTH."
  (let (results)
    (when (member direction '(:outgoing :both))
      (dolist (e (outgoing-edges node :relation relation :ontology ontology))
        (push (edge-target e) results)))
    (when (member direction '(:incoming :both))
      (dolist (e (incoming-edges node :relation relation :ontology ontology))
        (push (edge-source e) results)))
    (remove-duplicates results :key #'node-id)))

;;; ---------------------------------------------------------------------------
;;; NEIGHBORS — all directly connected nodes
;;; ---------------------------------------------------------------------------

(defun neighbors (node &key (direction :both) (ontology *ontology*))
  "Return all nodes directly connected to NODE.
DIRECTION is :OUTGOING, :INCOMING, or :BOTH (default)."
  (let (results)
    (when (member direction '(:outgoing :both))
      (dolist (e (gethash (node-id node) (%outgoing-index ontology)))
        (push (edge-target e) results)))
    (when (member direction '(:incoming :both))
      (dolist (e (gethash (node-id node) (%incoming-index ontology)))
        (push (edge-source e) results)))
    (remove-duplicates results :key #'node-id)))

;;; ---------------------------------------------------------------------------
;;; Transitive closure helpers
;;; ---------------------------------------------------------------------------

(defun %transitive-closure (node relation direction ontology)
  "Compute the transitive closure of RELATION from NODE."
  (let ((visited (make-hash-table :test #'eql))
        (queue (list node))
        results)
    (setf (gethash (node-id node) visited) t)
    (loop while queue do
      (let* ((current (pop queue))
             (related (find-related current relation
                                    :direction direction
                                    :ontology ontology)))
        (dolist (r related)
          (unless (gethash (node-id r) visited)
            (setf (gethash (node-id r) visited) t)
            (push r results)
            (push r queue)))))
    (nreverse results)))

(defun ancestors (node relation &key (ontology *ontology*))
  "Follow RELATION transitively in the :INCOMING direction from NODE.
Useful for walking up an is-a or part-of hierarchy."
  (%transitive-closure node relation :incoming ontology))

(defun descendants (node relation &key (ontology *ontology*))
  "Follow RELATION transitively in the :OUTGOING direction from NODE.
Useful for walking down an is-a or has-part hierarchy."
  (%transitive-closure node relation :outgoing ontology))
