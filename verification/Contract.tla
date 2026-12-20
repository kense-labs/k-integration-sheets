---- MODULE Contract ----
\* sync: 82a6070fe396a8366e2bda0a6c32712d9ff30684
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@82a6070
\* anchor accepted: verification/model.k:5@82a6070
\* anchor post: verification/model.k:5@82a6070
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,5,6,9}
Observed == {1,2,3,5,6,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@82a6070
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
