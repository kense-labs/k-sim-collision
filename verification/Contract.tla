---- MODULE Contract ----
\* sync: 61c61090f0881b717743a70c3798c8ed854e4e08
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@61c6109
\* anchor accepted: verification/model.k:5@61c6109
\* anchor post: verification/model.k:5@61c6109
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6,8}
Observed == {2,4,6,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@61c6109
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
