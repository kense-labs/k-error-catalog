---- MODULE Contract ----
\* sync: 6da025f581d01b0deaf814bc801cc4482214b520
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@6da025f
\* anchor accepted: verification/model.k:5@6da025f
\* anchor post: verification/model.k:5@6da025f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9,12,13,14}
Observed == {7,8,9,12,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@6da025f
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
