---- MODULE Contract ----
\* sync: 45ace8c81e78157f4960d6a40162c1c05381a526
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@45ace8c
\* anchor accepted: verification/model.k:5@45ace8c
\* anchor post: verification/model.k:5@45ace8c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6}
Observed == {5,6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@45ace8c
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
