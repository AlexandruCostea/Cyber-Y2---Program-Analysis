; Exercise: Placement of wedding guests
; We have to assign chairs to three guests, called Alice, Bob, and Charlie
; There are three chairs in a row, called Left, Middle, and Right
; Alice does not want to sit on the leftmost chair
; Alice does not want to sit next to Charlie
; Bob does not want to sit to the right of Charlie
; Is it possible to assign our guests such that they are all happy?

; We introduce a variable XY to indicate that guest X sits in chair Y
(declare-const AL Bool)
(declare-const AM Bool)
(declare-const AR Bool)
(declare-const BL Bool)
(declare-const BM Bool)
(declare-const BR Bool)
(declare-const CL Bool)
(declare-const CM Bool)
(declare-const CR Bool)

; Everyone gets a chair
(assert
    (and
        (or AL AM AR)
        (or BL BM BR)
        (or CL CM CR)
    )
)

; Every person gets only 1 chair
(assert 
    (and 
        (not (and AL AM))
        (not (and AL AR))
        (not (and AM AR))
        (not (and BL BM)) 
        (not (and BL BR)) 
        (not (and BM BR))
        (not (and CL CM)) 
        (not (and CL CR)) 
        (not (and CM CR))
    )
)

; Every chair has a single person
(assert 
    (and 
        (not (and AL BL))
        (not (and AL CL))
        (not (and BL CL))
        (not (and AM BM))
        (not (and AM CM))
        (not (and BM CM))
        (not (and AR BR))
        (not (and AR CR))
        (not (and BR CR))
    )
)

; Alice does not want to sit on the leftmost chair
(assert (not AL))

; Alice does not want to sit next to Charlie
(assert 
    (and
        (=> (or AL AR) (not CM))
        (=> AM (and (not CL) (not CR)))
    )
)

(push)
(echo "Can the chairs be assigned?")
; Bob does not want to sit to the right of Charlie
(assert 
    (and
        (=> CL (not BM))
        (=> CM (not BR))
    )
)
(check-sat)
(pop)

(push)
(echo "Can the chairs be assigned without Bob's condition?")
(check-sat)
(get-model)
(pop)


