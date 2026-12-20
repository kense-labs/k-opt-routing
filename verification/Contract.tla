---- MODULE Contract ----
\* sync: f70fb1eac6a4ad0c8ccabb879898115098a962a3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f70fb1e
\* anchor accepted: verification/model.k:5@f70fb1e
\* anchor post: verification/model.k:5@f70fb1e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6,8,9,10,11,12,14,15,16,17,18}
Observed == {2,4,6,8,9,10,11,12,14,15,16,17,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f70fb1e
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
