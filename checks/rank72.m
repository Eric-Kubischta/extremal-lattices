// Uses the rank-24 geometry in geometry72.m. See README.md before sharing.
load "basic.m";
load "geometry72.m";
F := GF(2);
BasicForm(W,24,4);
L := LatticeWithGram(W);
V := ChangeRing(ShortVectorsMatrix(L,4 : Proof := true),Z);
assert Nrows(V) eq 98280 and Ncols(V) eq 24;
assert #ShortVectors(L,2) eq 0;
X := V*W;
assert &and[InnerProduct(X[i],V[i]) eq 4 : i in [1..Nrows(V)]];
WW := DiagonalJoin(DiagonalJoin(W,W),W);
V2 := ChangeRing(V,F);

function FirstHalf(row)
    return &+[ (Z!row[j])*2^(j-1) : j in [1..12] ];
end function;

function LabelTable(D,V2,W)
    assert Rank(D) eq 24;
    J := ChangeRing(Submatrix(D^-1,13,1,12,24),Z);
    B := J*W*Transpose(J);
    assert &and[IsEven(t) : t in Eltseq(B)];
    assert &and[B[j,j] mod 4 eq 0 : j in [1..12]];
    space := VectorSpace(GF(2),12);
    T := [ {space | } : j in [1..4095] ];
    A := V2*D;
    for i in [1..Nrows(A)] do
        a := FirstHalf(A[i]);
        assert a ne 0;
        b := space![A[i,j] : j in [13..24]];
        Include(~T[a],b);
    end for;
    assert &and[ #s eq 24 : s in T ];
    return T;
end function;

names := ["A","C","D","G","B","N"];
forms := [G72A,G72C,G72D,G72G,G72B,G72N];
maps := [P72A,P72C,P72D,P72G,P72B,P72N];
labels := [D72A,D72C,D72D,D72G,D72B,D72N];
for idx in [1..6] do
    G := forms[idx];
    P := maps[idx];
    D := [ChangeRing(d,F) : d in labels[idx]];
    assert P*WW*Transpose(P) eq 2*G;
    assert Rank(ChangeRing(P,F)) eq 36;
    A := [ ChangeRing(Submatrix(P,1,24*j+1,72,24),F)*D[j+1] : j in [0..2] ];
    assert &and[Submatrix(M,1,1,72,12) eq Submatrix(A[1],1,1,72,12) : M in A];
    assert IsZero(Submatrix(A[1]+A[2]+A[3],1,13,72,12));
    T := [LabelTable(d,V2,W) : d in D];
    for j in [1..4095] do
        for x in T[1][j] do
            assert &and[ (x+y) notin T[3][j] : y in T[2][j] ];
        end for;
    end for;
    print names[idx],"minimum 8 verified";
end for;
print "ALL SIX RANK-72 MINIMA COMPLETE";
