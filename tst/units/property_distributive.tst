gap> START_TEST("property_distributive.tst");

## IsLDistributive(M) over orders 2 and 3
gap> Collected(List(AllSmallAntimagmas([2 .. 3]), M -> IsLDistributive(M)));
[ [ true, 2 ], [ false, 4 ] ]

## IsRDistributive(M) over orders 2 and 3
gap> Collected(List(AllSmallAntimagmas([2 .. 3]), M -> IsRDistributive(M)));
[ [ true, 1 ], [ false, 5 ] ]

## IsLDistributive(M) = IsRDistributive(TransposedMagma(M))
gap> ForAll(AllSmallAntimagmas([2 .. 3]), M -> IsLDistributive(M) = IsRDistributive(TransposedMagma(M)));
true

## IsLDistributive(M) and IsRDistributive(M) call TryNextMethod for ring element collections
gap> M := Magma(Z(3));;
gap> IsLDistributive(M);
Error, no method found! For debugging hints type ?Recovery from NoMethodFound
Error, no 2nd choice method found for `IsLDistributive' on 1 arguments
gap> IsRDistributive(M);
Error, no method found! For debugging hints type ?Recovery from NoMethodFound
Error, no 2nd choice method found for `IsRDistributive' on 1 arguments

## Size(N) for N in AllSubmagmas(M), orders 2 and 3
gap> List(AllSmallAntimagmas([2 .. 3]), M -> List(AllSubmagmas(M), N -> Size(N)));
[ [ 2 ], [ 2, 3 ], [ 2, 3 ], [ 3 ], [ 3 ], [ 3 ] ]

## IsSubset(Elements(M), Elements(N)) for N in AllSubmagmas(M)
gap> ForAll(AllSmallAntimagmas([2 .. 3]), M -> ForAll(AllSubmagmas(M), N -> IsSubset(Elements(M), Elements(N))));
true

## AllSubmagmas(M) is pairwise non-isomorphic
gap> ForAll(AllSmallAntimagmas([2 .. 3]), M -> ForAll(Combinations([1 .. Size(AllSubmagmas(M))], 2),
>        c -> not IsMagmaIsomorphic(AllSubmagmas(M)[c[1]], AllSubmagmas(M)[c[2]])));
true

gap> STOP_TEST("property_distributive.tst");
