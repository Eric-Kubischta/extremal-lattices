load "Grams.m";
Z := Integers();
procedure BasicForm(G,n,m)
    assert Nrows(G) eq n and Ncols(G) eq n;
    assert G eq Transpose(G) and IsPositiveDefinite(G);
    assert &and[IsEven(G[i,i]) : i in [1..n]];
    assert Determinant(G) eq 1;
    assert Min([G[i,i] : i in [1..n]]) eq m;
end procedure;
BasicForm(G48,48,6);
for H in [G72A,G72C,G72D,G72G,G72B,G72N] do
    BasicForm(H,72,8);
end for;
print "Structural checks and norm witnesses passed for all seven matrices.";
