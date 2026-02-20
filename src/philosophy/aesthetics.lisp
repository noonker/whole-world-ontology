;;;; aesthetics.lisp — Art theories, aesthetic categories, aesthetic experience,
;;;;   applied aesthetics
;;;;
;;;; Covers major theories of art, aesthetic categories (beauty, sublime, etc.),
;;;; the nature of aesthetic experience and judgment, and applied aesthetics.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Art theories
;;; ===========================================================================

(defnode *mimesis-theory* art-theory
  :name "Mimesis (imitation) theory"
  :description "Art is imitation of nature or reality. Plato: art is a copy of a copy
(removed from the Forms). Aristotle: mimesis can reveal universal truths
through particular representations. The oldest theory of art.")

(defnode *expression-theory-art* art-theory
  :name "Expression theory of art"
  :description "Art is the expression of emotion. Tolstoy: art transmits emotions from
artist to audience. Collingwood: art is the clarification of emotion through
creative expression. Croce: art is intuition-expression. The romantic
tradition in aesthetics.")

(defnode *formalism-art* art-theory
  :name "Formalism (art)"
  :description "The value of art lies in its formal properties: line, color, shape, composition,
harmony, structure. Subject matter and context are irrelevant. Clive Bell's
'significant form.' Clement Greenberg in visual art. Hanslick in music.
Art for art's sake.")

(defnode *institutional-theory-art* art-theory
  :name "Institutional theory of art"
  :description "Something is art iff it is designated as such by the art world. Dickie:
an artifact upon which some person acting on behalf of the artworld has
conferred the status of candidate for appreciation. Explains Duchamp's
readymades.")

(defnode *aesthetic-attitude* aesthetic-concept
  :name "Aesthetic attitude"
  :description "A mode of attending to objects for their own sake, without practical interest.
Kant's disinterested contemplation. Schopenhauer: aesthetic experience as
will-less contemplation. Bullough's 'psychical distance.' Criticized by
Dickie as a myth.")

(defnode *anti-essentialism-art* art-theory
  :name "Anti-essentialism about art"
  :description "There is no set of necessary and sufficient conditions for something to be
art. Weitz: art is an open concept (Wittgenstein's family resemblance).
New art forms continually stretch the concept. Definitions of art are
neither possible nor desirable.")

(defnode *artworld-concept* aesthetic-concept
  :name "Artworld"
  :description "Danto's concept: the theoretical atmosphere and institutional framework
that makes something art. Without the artworld, Warhol's Brillo Boxes are
just boxes. Art requires an art-historical and art-theoretical context.
Foundation of the institutional theory.")

;;; ===========================================================================
;;; Aesthetic categories
;;; ===========================================================================

(defnode *beauty-concept* aesthetic-category
  :name "Beauty"
  :description "The central aesthetic category. Kant: the beautiful is what pleases
universally without a concept, through the free play of imagination and
understanding. Objective beauty (Plato, Aquinas) vs. subjective beauty
(Hume). Currently re-emerging after postmodern neglect.")

(defnode *sublime-concept* aesthetic-category
  :name "The sublime"
  :description "Experience of awe, vastness, and overwhelming power. Burke: the sublime
involves terror at a safe distance. Kant: the mathematical sublime (vastness)
and the dynamical sublime (power). Exceeds our capacity to comprehend.
Lyotard's postmodern sublime.")

(defnode *tragic-concept* aesthetic-category
  :name "The tragic"
  :description "Aesthetic quality of tragic drama and situations. Aristotle: tragedy produces
catharsis through pity and fear. Tragic hero's hamartia (tragic flaw).
Nietzsche: the tragic vision affirms life despite suffering. Hegel: tragic
conflict between equally valid principles.")

(defnode *comic-concept* aesthetic-category
  :name "The comic"
  :description "Aesthetic quality of humor and comedy. Incongruity theory: humor arises from
perceived incongruity. Bergson: comedy is 'something mechanical encrusted
on the living.' Superiority theory (Hobbes). Relief theory (Freud).
Less philosophically analyzed than tragedy.")

(defnode *grotesque-concept* aesthetic-category
  :name "The grotesque"
  :description "Aesthetic category combining horror and humor, beauty and ugliness.
Kayser: the grotesque is the estranged world. Bakhtin: the grotesque body
in carnival culture. Combines attraction and repulsion. Important in
Gothic and postmodern art.")

(defnode *kitsch-concept* aesthetic-category
  :name "Kitsch"
  :description "Art or design that is sentimental, gaudy, or in poor taste. Greenberg:
kitsch is the opposite of avant-garde. Kundera: kitsch denies the existence
of anything unacceptable. Appropriation of kitsch in postmodern art
(Jeff Koons).")

;;; ===========================================================================
;;; Aesthetic experience and judgment
;;; ===========================================================================

(defnode *aesthetic-experience* aesthetic-concept
  :name "Aesthetic experience"
  :description "The distinctive experience elicited by art and natural beauty. Characterized
by absorption, contemplation, heightened attention, emotional engagement.
Dewey: experience becomes aesthetic when it achieves unity and completeness.
Beardsley's criteria.")

(defnode *aesthetic-judgment* aesthetic-concept
  :name "Aesthetic judgment"
  :description "Kant's judgment of taste: subjective yet claiming universal validity.
'This rose is beautiful' is not a mere report of pleasure but a demand for
agreement. The antinomy of taste: judgments of taste are both subjective
and objective.")

(defnode *taste-concept* aesthetic-concept
  :name "Taste"
  :description "The capacity for aesthetic discrimination. Hume's 'Of the Standard of Taste':
true judges have delicacy of taste through practice and comparison.
Kant: taste is the faculty of judging the beautiful. Bourdieu: taste is
socially constructed and reinforces class distinctions.")

(defnode *disinterestedness* aesthetic-concept
  :name "Disinterestedness"
  :description "Aesthetic appreciation requires setting aside practical, moral, and personal
interests. Kant: aesthetic pleasure is disinterested. Schopenhauer: aesthetic
contemplation transcends the will. Criticized by feminists and Marxists
as ideological.")

(defnode *aesthetic-properties* aesthetic-concept
  :name "Aesthetic properties"
  :description "Properties like elegance, grace, garishness, delicacy, power. Sibley: aesthetic
properties depend on non-aesthetic properties but are not reducible to them.
Supervenience: no aesthetic change without a non-aesthetic change.
The role of aesthetic testimony.")

;;; ===========================================================================
;;; Applied aesthetics
;;; ===========================================================================

(defnode *philosophy-of-music* aesthetic-concept
  :name "Philosophy of music"
  :description "What does music express or represent? Hanslick: music is 'tonally moving forms'
(formalism). Kivy: music is expressive of emotions (enhanced formalism).
Davies: music's expressiveness resembles emotional behavior. The problem
of musical meaning without propositional content.")

(defnode *philosophy-of-literature* aesthetic-concept
  :name "Philosophy of literature"
  :description "What is the nature of fiction? How can we be moved by fictional characters?
The paradox of fiction: we feel emotions toward entities we know do not exist.
Walton's make-believe theory. Author's intention vs. reader response.
The ontology of fictional characters.")

(defnode *philosophy-of-film* aesthetic-concept
  :name "Philosophy of film"
  :description "Film as a philosophical medium. Cavell: film is a moving image of skepticism.
Deleuze: the movement-image and time-image. Thought experiments on screen.
The transparency thesis: we see through the camera. Philosophy in film
vs. philosophy of film.")

(defnode *environmental-aesthetics* aesthetic-concept
  :name "Environmental aesthetics"
  :description "Aesthetic appreciation of natural environments and everyday surroundings.
Carlson: scientific knowledge enhances appreciation of nature. Berleant:
aesthetics of engagement vs. disinterested contemplation. Hepburn:
pioneering work on aesthetics of nature.")

(defnode *everyday-aesthetics* aesthetic-concept
  :name "Everyday aesthetics"
  :description "Aesthetic qualities of everyday life: food, clothing, design, urban spaces,
sports. Saito: aesthetic appreciation beyond fine art. Irvin: aesthetic
experience in mundane activities. Challenges the restriction of aesthetics
to high art.")
