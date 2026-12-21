---- MODULE Contract ----
\* sync: c7d6082c6a225e6374b63802a5ff22b29de5c3f2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c7d6082
\* anchor accepted: verification/model.k:5@c7d6082
\* anchor post: verification/model.k:5@c7d6082
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3,4,9,11,12,13,15,16}
Observed == {1,3,4,9,11,12,13,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c7d6082
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
