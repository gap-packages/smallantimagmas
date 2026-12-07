gap> START_TEST("property_distributive_loops.tst");

## names-reserved-by-loops-synonyms-stay-unbound
gap> IsBoundGlobal("IsLeftDistributive") or IsBoundGlobal("IsRightDistributive");
false

## gap-ring-distributivity-is-not-overridden
gap> IsLDistributive(Integers) and IsRDistributive(Integers);
true

gap> STOP_TEST("property_distributive_loops.tst");
