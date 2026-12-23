// Magma. Run from the directory containing catalogue.csv, with assertions on.
Z := Integers();
lines := [s : s in Split(Read("catalogue.csv")) | #s gt 0];
assert lines[1] eq "id,parity,level,rank,minimum,kissing_number,attainment,status,path";
rows := [Split(lines[i], ",") : i in [2..#lines]];
assert #rows eq 1752 and &and[#r eq 9 : r in rows];
assert #{r[1] : r in rows} eq #rows and #{r[9] : r in rows} eq #rows;
assert #{<r[3],r[4]> : r in rows | r[2] eq "even" and r[8] eq "extremal"} eq 62;

function ReadArray(path, nr, nc)
    A := [Split(s, " ") : s in Split(Read(path)) | #s gt 0];
    assert #A eq nr and &and[#v eq nc : v in A];
    return Matrix(Z, nr, nc, [StringToInteger(x) : x in (&cat A)]);
end function;

function Entry(key)
    hits := [r : r in rows | r[1] eq key];
    assert #hits eq 1;
    return hits[1];
end function;

function GramFor(key)
    r := Entry(key);
    n := StringToInteger(r[4]);
    return ReadArray(r[9], n, n);
end function;

procedure CheckForm(r, G)
    key := r[1];
    ell := StringToInteger(r[3]);
    n := StringToInteger(r[4]);
    m := StringToInteger(r[5]);
    assert IsEven(n) and IsSquarefree(ell) and ell gt 0;
    assert G eq Transpose(G) and IsPositiveDefinite(G);
    D := [G[i,i] : i in [1..n]];
    assert r[2] in {"even","odd"} and (&and[IsEven(x) : x in D]) eq (r[2] eq "even");
    assert Determinant(G) eq ell^(n div 2);
    if r[2] eq "odd" then assert ell eq 1; end if;

    // The rows of T span the partial dual in the given basis.
    for p in PrimeDivisors(ell) do
        assert Rank(ChangeRing(G, GF(p))) eq n div 2;
    end for;
    for d in Divisors(ell) do
        if d eq 1 then continue; end if;
        T := ReadArray("similarities/" cat key cat "-" cat IntegerToString(d) cat ".txt", n, n);
        assert T*G*Transpose(T) eq d*G;
        assert &and[x mod d eq 0 : x in Eltseq(T*G)];
        assert Abs(Determinant(T)) eq d^(n div 2);
    end for;

    // Type 6b in rank 28 has nonsquare ternary discriminant determinant.
    if key eq "L06-028" then
        B := ChangeRing(BasisMatrix(Nullspace(ChangeRing(G, GF(3)))), Z);
        X := B*G*Transpose(B);
        assert Nrows(B) eq 14 and &and[x mod 3 eq 0 : x in Eltseq(X)];
        assert Determinant(Matrix(Z, 14, 14, [x div 3 : x in Eltseq(X)])) mod 3 eq 2;
    end if;

    // A vector of norm m gives an upper bound on the minimum.
    assert m gt 0 and Min(D) ge m;
    if r[7] eq "diagonal" then
        assert Min(D) eq m;
    elif r[7] eq "vector" then
        v := ReadArray("vectors/" cat key cat ".txt", 1, n);
        assert (v*G*Transpose(v))[1,1] eq m;
    else
        assert key eq "L01-112" and r[7] eq "source";
    end if;
end procedure;

procedure CheckMinimum(key)
    r := Entry(key);
    G := GramFor(key);
    CheckForm(r, G);
    assert Minimum(LatticeWithGram(G)) eq StringToInteger(r[5]);
    print key, "minimum", r[5];
end procedure;

procedure CheckShell(key)
    r := Entry(key);
    m := StringToInteger(r[5]);
    V := ShortVectors(LatticeWithGram(GramFor(key)), m);
    assert #V gt 0 and &and[t[2] eq m : t in V];
    if r[6] ne "NA" then assert 2*(#V) eq StringToInteger(r[6]); end if;
    print key, "minimum", m, "kissing number", 2*(#V);
end procedure;

for r in rows do
    n := StringToInteger(r[4]);
    G := ReadArray(r[9], n, n);
    CheckForm(r, G);
    if n le 28 then
        CheckShell(r[1]);
    elif n le 46 then
        // These forms are even and CheckForm has verified attainment.
        m := StringToInteger(r[5]);
        assert r[2] eq "even" and IsEven(m) and m gt 2 and r[7] ne "source";
        assert #ShortVectors(LatticeWithGram(G), m-2 : Max := 1) eq 0;
    end if;
end for;
print "Passed: all forms and similarities, available witnesses, minima through rank 46, shells through rank 28.";
print "Larger minima, isometry classes and family counts require separate checks.";
