---- MODULE Contract ----
\* sync: 60dfb44fac08955432bd690f4221053c0475adcd
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@60dfb44
\* anchor accepted: verification/model.k:5@60dfb44
\* anchor post: verification/model.k:5@60dfb44
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6}
Observed == {5,6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@60dfb44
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
