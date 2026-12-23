// Run in rank64/ with assertions enabled. See README.md for the parity argument.
// This direct check stores 816000 rows and can be slow and memory intensive.
load "Gram64.m";

// Use the basis of G0, halving basis vectors 17 through 32.
// Multiply squared lengths by 2 to make the common Gram matrix integral.
// In these coordinates every output vector has the form
//
//                  (a, a*U + 2*b, c)
//
// where a,b,c are integral rows of lengths 16,16,32 and U is the
// symmetric zero-diagonal matrix filled by the 115 bits in Gram64.
// Thus whenever a is even coordinatewise, so is the middle block.
// The search below checks that EVERY short line violates this implication.

Z := Integers();
G0 := Base64Gram;
D := DiagonalMatrix(Z,[2 : j in [1..16]] cat [1 : j in [1..16]]
                     cat [2 : j in [1..32]]);
R := D*G0*D;
assert &and[IsEven(t) : t in Eltseq(R)];
H := Matrix(Z,64,64,[t div 2 : t in Eltseq(R)]);
E := DiagonalMatrix(Z,[1 : j in [1..16]] cat [2 : j in [1..16]] cat [1 : j in [1..32]]);
assert E*H*E eq 2*G0;
assert IsPositiveDefinite(H) and H eq Transpose(H);
assert Determinant(G0) eq 1 and &and[IsEven(G0[j,j]) : j in [1..64]];

// Evenness for every U. Replacing 2*b by 2*b+a*U changes the H-norm
// modulo 4 by 2*a*Transpose(a*U), which vanishes by symmetry and zero
// diagonal modulo two. The shear has determinant 1 in the G0 basis.
assert ChangeRing(Submatrix(H,1,17,16,16),GF(2)) eq IdentityMatrix(GF(2),16);
assert IsZero(ChangeRing(Submatrix(H,17,17,16,48),GF(2)));
assert &and[H[j,j] mod 4 eq 0 : j in [17..32]];

// A norm-six witness for every output. Its first 16 entries are even,
// so subtracting a*U/2 from its middle block keeps the coordinates integral.
w0 := Matrix(Z,1,64,[0,0,0,0,4,2,0,0,0,0,0,0,-4,-4,-6,-4,-3,0,8,10,5,4,4,6,6,7,5,3,5,7,6,3,0,-1,0,0,0,0,0,0,0,1,3,2,-2,1,0,2,-3,-1,1,2,0,0,0,0,0,-1,3,2,1,2,5,6]);
assert &and[IsEven(w0[1,j]) : j in [1..16]];
assert (w0*G0*Transpose(w0))[1,1] eq 6;

// Only norms 2 and 4 could beat 6. Both lie within the scaled bound 8.
// Each sign pair is represented once. No Max or pruning option is used.
print "Enumerating the common lattice up to scaled squared length 8...";
L := LatticeWithGram(H);
assert ChangeRing(BasisMatrix(L),Z) eq IdentityMatrix(Z,64);
V := ShortVectorsMatrix(L,8 : Proof := true);
assert Nrows(V) eq 816000 and Ncols(V) eq 64;
for k in [1..Nrows(V)] do
    assert &and[IsEven(Z!V[k,j]) : j in [1..16]];
    assert &or[IsOdd(Z!V[k,j]) : j in [17..32]];
end for;
print "PASS. All 816000 lines are excluded for every input.";
