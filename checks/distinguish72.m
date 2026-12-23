// Run in checks/. The short group argument is in README.md.
load "rank72.m";
load "witness72.m";

// The stabilizer of the three blocks permutes the selected 12-bit labels.
// Bound this action by a graph automorphism group. No lattice isometry search.
function GraphOrder72(ds, Vbin, W0, target, divisor72, numVertices, numEdges)
    T := [LabelTable(ChangeRing(d,GF(2)),Vbin,W0) : d in ds];
    scores := [];
    widths := ZeroMatrix(Integers(),3,4095);
    rigid := [0,0,0];
    for a in [1..4095] do
        E := [];
        for i in [1..3] do
            t := T[i][a];
            diffs := {x+y : x,y in t | x ne y};
            Append(~E,diffs);
            widths[i,a] := #diffs;
            // A translation preserving t must send a chosen point into t.
            b := Rep(t);
            if not (exists{c : c in t | c ne b and
                          &and[x+b+c in t : x in t]}) then
                rigid[i] +:= 1;
            end if;
        end for;
        Append(~scores,#(E[1] meet E[2]) + #(E[1] meet E[3]) + #(E[2] meet E[3]));
    end for;
    assert Min(rigid) gt 2047;
    assert widths[1] ne widths[2] and widths[1] ne widths[3] and widths[2] ne widths[3];
    Vtx := [a : a in [1..4095] | scores[a] eq target];
    assert #Vtx eq numVertices;
    assert Rank(Matrix(GF(2),#Vtx,12,
        &cat[[(a div 2^i) mod 2 : i in [0..11]] : a in Vtx])) eq 12;
    withZero := [0] cat scores;
    links := { {i,j} : i,j in [1..#Vtx] | i lt j and
        withZero[1+BitwiseXor(Vtx[i],Vtx[j])] mod divisor72 eq 0 };
    assert #links eq numEdges;
    graph72 := Graph< numVertices | links >;
    group72 := AutomorphismGroup(graph72);
    return #group72;
end function;

function Closure72(S,limit)
    groupList := [IdentityMatrix(Integers(),72)];
    k := 1;
    while k le #groupList do
        for s in S do
            x := groupList[k]*s;
            if x notin groupList then
                Append(~groupList,x);
                assert #groupList le limit;
            end if;
        end for;
        k +:= 1;
    end while;
    assert #groupList eq limit;
    return groupList;
end function;

function RowSigns72(P0)
    R := [];
    for j in [1..3] do
        e := IdentityMatrix(Integers(),72);
        for k in [24*j-23..24*j] do e[k,k] := -1; end for;
        a := ChangeRing(P0,Rationals());
        t := ChangeRing(a*ChangeRing(e,Rationals())*a^-1,Integers());
        assert t*P0 eq P0*e;
        Append(~R,t);
    end for;
    return R;
end function;

function CentralCount72(S,T)
    return #[s : s in S | &and[s*g eq g*s : g in T]];
end function;

// Trivial reduction on a Leech row forces a scalar sign.
assert &and[W[i,i] eq 4 : i in [1..24]];
reached := {1};
for j in [1..23] do
    reached := reached join {k : k in [1..24] | exists{i : i in reached | W[k,i] ne 0}};
end for;
assert #reached eq 24;

// Target score, modulus, number of vertices, number of edges, group order.
graphs72 := [[106,2,90,2340,90],[79,2,36,306,36],
             [82,3,144,5904,576],[99,3,480,94800,1440]];
extra := [extraA,extraC,extraD,extraG,extraB];
sizes := [16,32,512,256,512];
involutions := [7,7,15,31,39];
central := [3,1,1,3];
I72 := IdentityMatrix(Z,72);
for j in [1..5] do
    S := extra[j];
    if j le 4 then
        rowSigns := RowSigns72(maps[j]);
        S := S cat rowSigns;
        assert &and[ &or[g*t eq u*g : u in rowSigns] : t in rowSigns, g in S ];
        params := graphs72[j];
        h := GraphOrder72(labels[j],V2,W,params[1],params[2],params[3],params[4]);
        assert h eq params[5];
        bound := 8*h;
        assert bound mod sizes[j] eq 0 and IsOdd(bound div sizes[j]);
        print names[j],"graph order",h,"block stabilizer order divides",bound;
    end if;
    assert &and[g*forms[j]*Transpose(g) eq forms[j] : g in S];
    elements := Closure72(S,sizes[j]);
    invs := [x : x in elements | x ne I72 and x*x eq I72];
    assert #invs eq involutions[j];
    print names[j],"subgroup order",#elements,"involutions",#invs;
    if j le 4 then
        signs := [x : x in invs | Trace(x) eq 24];
        assert &and[x in signs : x in rowSigns] and (&+rowSigns) eq I72;
        assert CentralCount72(rowSigns,S) eq central[j];
        // Uniqueness with this central count forces the normalizer to preserve the row triple.
        hits := 0;
        for ids in Subsets({1..#signs},3) do
            tri := [signs[k] : k in ids];
            if (&+tri) eq I72 and CentralCount72(tri,S) eq central[j] then
                hits +:= 1;
            end if;
        end for;
        assert hits eq 1;
        if j eq 4 then
            assert &and[x*y eq y*x : x,y in signs];
            assert #Closure72(signs,32) eq 32;
        end if;
    end if;
end for;

// Identify N by a common polarization in the sense of Nebe and Parker.
assert polarN*WW*Transpose(polarN) eq 2*G72N;
assert Rank(ChangeRing(polarN,F)) eq 36;
blocks := [ChangeRing(Submatrix(polarN,1,1+24*i,72,24),F) : i in [0..2]];
u := blocks[1]+blocks[2];
y := &+blocks;
assert Rank(u) eq 12 and Rank(y) eq 12 and Rank(VerticalJoin(u,y)) eq 24;
assert Rank(VerticalJoin(u,blocks[1]+blocks[3])) eq 12;
for A0 in [u,y] do
    A1 := ChangeRing(A0,Z);
    Q := A1*W*Transpose(A1);
    assert &and[IsEven(t) : t in Eltseq(Q)];
    assert &and[Q[k,k] mod 4 eq 0 : k in [1..72]];
end for;
print "RANK 72 FINITE CHECKS PASSED. See README.md for all 15 comparisons.";
