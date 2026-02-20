;;;; ontology.lisp — Core ontology framework: nodes, edges, relations, and the graph
;;;;
;;;; Design:
;;;;   - Every concept in the ontology is an ONTOLOGY-NODE (or subclass).
;;;;   - Typed, directed relationships between nodes are EDGE objects.
;;;;   - RELATION-TYPE objects describe the semantics of each edge type
;;;;     (inverse, symmetry, transitivity).
;;;;   - The ONTOLOGY class is the central registry/graph that indexes
;;;;     nodes and edges for efficient querying.

(in-package #:whole-world.core)

;;; ---------------------------------------------------------------------------
;;; Identity counters
;;; ---------------------------------------------------------------------------

(defvar *next-node-id* 0)
(defvar *next-edge-id* 0)

(defun next-node-id ()
  (incf *next-node-id*))

(defun next-edge-id ()
  (incf *next-edge-id*))

;;; ---------------------------------------------------------------------------
;;; ONTOLOGY-NODE — base class for every concept
;;; ---------------------------------------------------------------------------

(defclass ontology-node ()
  ((id
    :initarg :id
    :accessor node-id
    :documentation "Unique integer identifier.")
   (name
    :initarg :name
    :accessor node-name
    :initform nil
    :documentation "Human-readable name string.")
   (description
    :initarg :description
    :accessor node-description
    :initform nil
    :documentation "Optional prose description.")
   (properties
    :initarg :properties
    :accessor node-properties
    :initform nil
    :documentation "Association list of ad-hoc (keyword . value) properties."))
  (:documentation "Base class for every node in the ontology graph."))

(defmethod initialize-instance :after ((node ontology-node) &key)
  (unless (slot-boundp node 'id)
    (setf (node-id node) (next-node-id))))

(defmethod print-object ((node ontology-node) stream)
  (print-unreadable-object (node stream :type t :identity nil)
    (format stream "~A (#~D)" (node-name node) (node-id node))))

;;; Property access on the alist

(defgeneric get-property (node key)
  (:documentation "Return the value for KEY in NODE's property alist, or NIL."))

(defmethod get-property ((node ontology-node) key)
  (cdr (assoc key (node-properties node) :test #'equal)))

(defgeneric set-property (node key value)
  (:documentation "Set KEY to VALUE in NODE's property alist."))

(defmethod set-property ((node ontology-node) key value)
  (let ((pair (assoc key (node-properties node) :test #'equal)))
    (if pair
        (setf (cdr pair) value)
        (push (cons key value) (node-properties node))))
  value)

(defsetf get-property set-property)

;;; ---------------------------------------------------------------------------
;;; EDGE — a typed, directed relationship
;;; ---------------------------------------------------------------------------

(defclass edge ()
  ((id
    :initarg :id
    :accessor edge-id
    :documentation "Unique integer identifier.")
   (source
    :initarg :source
    :accessor edge-source
    :documentation "The source ONTOLOGY-NODE.")
   (target
    :initarg :target
    :accessor edge-target
    :documentation "The target ONTOLOGY-NODE.")
   (relation
    :initarg :relation
    :accessor edge-relation
    :documentation "A keyword naming the relation type (e.g. :has-part).")
   (properties
    :initarg :properties
    :accessor edge-properties
    :initform nil
    :documentation "Association list of ad-hoc (keyword . value) properties."))
  (:documentation "A typed directed edge between two ontology nodes."))

(defmethod initialize-instance :after ((e edge) &key)
  (unless (slot-boundp e 'id)
    (setf (edge-id e) (next-edge-id))))

(defmethod print-object ((e edge) stream)
  (print-unreadable-object (e stream :type t :identity nil)
    (format stream "~A --~A--> ~A"
            (node-name (edge-source e))
            (edge-relation e)
            (node-name (edge-target e)))))

;;; ---------------------------------------------------------------------------
;;; RELATION-TYPE — metadata about a kind of relationship
;;; ---------------------------------------------------------------------------

(defclass relation-type ()
  ((name
    :initarg :name
    :accessor relation-name
    :documentation "Keyword naming this relation (e.g. :has-part).")
   (inverse
    :initarg :inverse
    :accessor relation-inverse
    :initform nil
    :documentation "Keyword naming the inverse relation, or NIL.")
   (symmetric-p
    :initarg :symmetric
    :accessor relation-symmetric-p
    :initform nil
    :documentation "If true, A rel B implies B rel A.")
   (transitive-p
    :initarg :transitive
    :accessor relation-transitive-p
    :initform nil
    :documentation "If true, A rel B and B rel C implies A rel C.")
   (description
    :initarg :description
    :accessor relation-description
    :initform nil))
  (:documentation "Describes the semantics of an edge type."))

(defmethod print-object ((r relation-type) stream)
  (print-unreadable-object (r stream :type t :identity nil)
    (format stream "~A" (relation-name r))))

;;; ---------------------------------------------------------------------------
;;; ONTOLOGY — the central graph / registry
;;; ---------------------------------------------------------------------------

(defclass ontology ()
  ((name
    :initarg :name
    :accessor ontology-name
    :initform "unnamed")
   ;; Nodes indexed by integer id
   (nodes
    :initform (make-hash-table :test #'eql)
    :accessor %ontology-nodes)
   ;; Nodes indexed by name (string)
   (nodes-by-name
    :initform (make-hash-table :test #'equal)
    :accessor %ontology-nodes-by-name)
   ;; All edges (flat list — could upgrade to vector later)
   (edges
    :initform nil
    :accessor %ontology-edges)
   ;; Outgoing-edge index: node-id -> list of edges
   (outgoing-index
    :initform (make-hash-table :test #'eql)
    :accessor %outgoing-index)
   ;; Incoming-edge index: node-id -> list of edges
   (incoming-index
    :initform (make-hash-table :test #'eql)
    :accessor %incoming-index)
   ;; Relation registry: keyword -> relation-type
   (relations
    :initform (make-hash-table :test #'eq)
    :accessor %ontology-relations))
  (:documentation "The central ontology graph that indexes all nodes and edges."))

(defmethod print-object ((o ontology) stream)
  (print-unreadable-object (o stream :type t :identity nil)
    (format stream "~A (~D nodes, ~D edges)"
            (ontology-name o)
            (node-count o)
            (edge-count o))))

;;; ---------------------------------------------------------------------------
;;; Global ontology
;;; ---------------------------------------------------------------------------

(defvar *ontology* nil
  "The current default ontology instance.")

(defun make-ontology (name)
  "Create and return a fresh ONTOLOGY with the given NAME."
  (make-instance 'ontology :name name))

;;; ---------------------------------------------------------------------------
;;; Registration API
;;; ---------------------------------------------------------------------------

(defgeneric register-node (ontology node)
  (:documentation "Add NODE to ONTOLOGY's indexes. Returns NODE."))

(defmethod register-node ((o ontology) (node ontology-node))
  (setf (gethash (node-id node) (%ontology-nodes o)) node)
  (when (node-name node)
    (setf (gethash (node-name node) (%ontology-nodes-by-name o)) node))
  node)

(defgeneric unregister-node (ontology node)
  (:documentation "Remove NODE and all its edges from ONTOLOGY."))

(defmethod unregister-node ((o ontology) (node ontology-node))
  (let ((id (node-id node)))
    (remhash id (%ontology-nodes o))
    (when (node-name node)
      (remhash (node-name node) (%ontology-nodes-by-name o)))
    ;; Remove edges involving this node
    (setf (%ontology-edges o)
          (remove-if (lambda (e)
                       (or (eql (node-id (edge-source e)) id)
                           (eql (node-id (edge-target e)) id)))
                     (%ontology-edges o)))
    (remhash id (%outgoing-index o))
    (remhash id (%incoming-index o))
    ;; Clean references in other nodes' indexes
    (maphash (lambda (k edges)
               (declare (ignore k))
               (setf edges
                     (remove-if (lambda (e)
                                  (or (eql (node-id (edge-source e)) id)
                                      (eql (node-id (edge-target e)) id)))
                                edges)))
             (%outgoing-index o))
    (maphash (lambda (k edges)
               (declare (ignore k))
               (setf edges
                     (remove-if (lambda (e)
                                  (or (eql (node-id (edge-source e)) id)
                                      (eql (node-id (edge-target e)) id)))
                                edges)))
             (%incoming-index o)))
  node)

(defgeneric register-edge (ontology edge)
  (:documentation "Add EDGE to ONTOLOGY's indexes. Returns EDGE."))

(defmethod register-edge ((o ontology) (e edge))
  (push e (%ontology-edges o))
  (push e (gethash (node-id (edge-source e)) (%outgoing-index o)))
  (push e (gethash (node-id (edge-target e)) (%incoming-index o)))
  e)

;;; ---------------------------------------------------------------------------
;;; Relation definition
;;; ---------------------------------------------------------------------------

(defun define-relation (name &key inverse symmetric transitive description
                               (ontology *ontology*))
  "Register a RELATION-TYPE in ONTOLOGY.  If INVERSE is given, the inverse
relation is also registered automatically."
  (let ((rel (make-instance 'relation-type
                            :name name
                            :inverse inverse
                            :symmetric symmetric
                            :transitive transitive
                            :description description)))
    (setf (gethash name (%ontology-relations ontology)) rel)
    ;; Auto-register inverse
    (when (and inverse (not (gethash inverse (%ontology-relations ontology))))
      (setf (gethash inverse (%ontology-relations ontology))
            (make-instance 'relation-type
                           :name inverse
                           :inverse name
                           :symmetric symmetric
                           :transitive transitive
                           :description (format nil "Inverse of ~A" name))))
    rel))

;;; ---------------------------------------------------------------------------
;;; RELATE — create an edge between two nodes
;;; ---------------------------------------------------------------------------

(defun relate (source relation target &key properties (ontology *ontology*))
  "Create an edge from SOURCE to TARGET with the given RELATION keyword.
SOURCE and TARGET are ontology-node instances.  Both nodes are auto-registered
if not already present.  If the relation is symmetric, a reverse edge is also
created."
  ;; Ensure nodes are registered
  (unless (gethash (node-id source) (%ontology-nodes ontology))
    (register-node ontology source))
  (unless (gethash (node-id target) (%ontology-nodes ontology))
    (register-node ontology target))
  (let ((e (make-instance 'edge
                          :source source
                          :target target
                          :relation relation
                          :properties properties)))
    (register-edge ontology e)
    ;; Handle symmetric relations
    (let ((rel-type (gethash relation (%ontology-relations ontology))))
      (when (and rel-type (relation-symmetric-p rel-type))
        (let ((rev (make-instance 'edge
                                  :source target
                                  :target source
                                  :relation relation)))
          (register-edge ontology rev))))
    e))

;;; ---------------------------------------------------------------------------
;;; Node lookup
;;; ---------------------------------------------------------------------------

(defun get-node (id &key (ontology *ontology*))
  "Look up a node by integer ID."
  (gethash id (%ontology-nodes ontology)))

(defun get-node-by-name (name &key (ontology *ontology*))
  "Look up a node by its name string."
  (gethash name (%ontology-nodes-by-name ontology)))

;;; ---------------------------------------------------------------------------
;;; Counts
;;; ---------------------------------------------------------------------------

(defun node-count (&key (ontology *ontology*))
  (hash-table-count (%ontology-nodes ontology)))

(defun edge-count (&key (ontology *ontology*))
  (length (%ontology-edges ontology)))

;;; ---------------------------------------------------------------------------
;;; Convenience: DEFNODE macro
;;; ---------------------------------------------------------------------------

(defmacro defnode (var-name class-name &rest initargs)
  "Define a node, bind it to VAR-NAME, and register it in *ONTOLOGY*."
  `(progn
     (defvar ,var-name
       (let ((node (make-instance ',class-name ,@initargs)))
         (register-node *ontology* node)
         node))
     ,var-name))

;;; ---------------------------------------------------------------------------
;;; Printing helpers
;;; ---------------------------------------------------------------------------

(defun print-node-summary (node &optional (stream *standard-output*))
  "Print a one-line summary of NODE."
  (format stream "~&[~A] ~A (~A)~%"
          (node-id node)
          (node-name node)
          (type-of node))
  (when (node-description node)
    (format stream "  ~A~%" (node-description node)))
  node)

(defun print-edge-summary (edge &optional (stream *standard-output*))
  "Print a one-line summary of EDGE."
  (format stream "~&  ~A --~A--> ~A~%"
          (node-name (edge-source edge))
          (edge-relation edge)
          (node-name (edge-target edge)))
  edge)
