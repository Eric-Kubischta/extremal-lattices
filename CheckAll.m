// Extremal lattices from quantum stabilizer codes
// In a fresh terminal, from the directory containing catalogue.csv:
//     magma -n CheckAll.m
// This driver uses the actual distributed scripts and matrices. The group
// arguments are in checks/README.md and the parity argument in rank64/README.md.
// Magma exits on an error. Look for the final success message in the new log.

SetQuitOnError(true);
SetAssertions(1);
SetEchoInput(false);
SetRows(0);
checkRoot := GetCurrentDirectory();
checkStart := Realtime();
checkLog := "CheckAll-" cat IntegerToString(Floor(checkStart)) cat ".log";
SetLogFile(checkLog);
checkMajor, checkMinor, checkPatch := GetVersion();
printf "Magma V%o.%o-%o\n", checkMajor, checkMinor, checkPatch;
print "Log file", checkLog;
assert GetAssertions() eq 1;

procedure FinishStage(number, started)
    assert GetAssertions() eq 1;
    printf "[%o/4] Passed in %o wall seconds.\n", number, Round(Realtime(started));
end procedure;

// 1. Run every default catalogue test. Also check the public totals and
// the bound labels. A label matching the formula does not prove a minimum.
checkTick := Realtime();
print "[1/4] Catalogue, partial duals, witnesses and direct searches";
load "verify.m";
assert #rows eq 1752;
assert #[r : r in rows | r[2] eq "even"] eq 1612;
assert #[r : r in rows | r[7] eq "diagonal"] eq 1739;
assert #[r : r in rows | r[7] eq "vector"] eq 12;
assert #[r : r in rows | StringToInteger(r[4]) le 46] eq 1570;
assert #[r : r in rows | StringToInteger(r[4]) le 28] eq 64;
checkMaps := 0;
checkTypes := {<StringToInteger(r[3]),StringToInteger(r[4])> : r in rows |
                r[2] eq "even" and r[8] eq "extremal"};
for recRow in rows do
    checkLevel := StringToInteger(recRow[3]);
    checkRank := StringToInteger(recRow[4]);
    checkDivisors := Divisors(checkLevel);
    checkMaps +:= #checkDivisors - 1;
    if recRow[2] eq "even" and recRow[8] ne "source" then
        checkBound := 2 + 2*((checkRank*(&+checkDivisors)) div (24*(#checkDivisors)));
        checkMin := StringToInteger(recRow[5]);
        assert checkMin le checkBound;
        if checkMin eq checkBound then
            assert recRow[8] eq "extremal";
        else
            assert recRow[8] eq "below";
        end if;
    end if;
end for;
assert checkMaps eq 526 and #checkTypes eq 62;
assert #{p[1] : p in checkTypes} eq 10;
assert #{r[6] : r in rows | r[2] eq "odd" and r[4] eq "64" and r[6] ne "NA"} eq 49;
assert #{r[6] : r in rows | r[2] eq "odd" and r[4] eq "70" and r[6] ne "NA"} eq 91;
print "1752 forms, 526 maps, 1570 direct minima, 64 first shells.";
print "Odd ranks 64 and 70 have 49 and 91 distinct recorded kissing numbers.";
FinishStage(1, checkTick);

// 2. Each distinguish script loads its own minimum check, including basic.m.
// Compare the embedded integer matrices with the files read by verify.m.
checkTick := Realtime();
print "[2/4] Rank 48 minimum and comparison witnesses";
ChangeDirectory("checks");
load "distinguish48.m";
ChangeDirectory(checkRoot);
assert G48 eq GramFor("L01-048") and G eq G48;
assert #O eq 60 and Rank(R^3-IdentityMatrix(Integers(),48)) eq 40;
FinishStage(2, checkTick);

// 3. The graph groups bound block symmetries. The normalizer argument,
// the last two comparisons and the published results are in checks/README.md.
checkTick := Realtime();
print "[3/4] Rank 72 minima, graph groups, subgroups and polarization";
ChangeDirectory("checks");
load "distinguish72.m";
ChangeDirectory(checkRoot);
assert names eq ["A","C","D","G","B","N"] and #forms eq 6;
for checkIndex in [1..6] do
    assert forms[checkIndex] eq GramFor("L01-072-" cat names[checkIndex]);
end for;
assert [p[5] : p in graphs72] eq [90,36,576,1440];
assert sizes eq [16,32,512,256,512] and involutions eq [7,7,15,31,39];
assert Rank(VerticalJoin(u,y)) eq 24;
print "All seven embedded Gram matrices match their catalogue files.";
FinishStage(3, checkTick);

// 4. Exercise both generator interfaces BEFORE the expensive enumeration.
// Parity64.m reloads the small generator so it can also be run by itself.
checkTick := Realtime();
print "[4/4] Rank 64 generator and uniform minimum check";
ChangeDirectory("rank64");
load "Gram64.m";
checkInputs := [0,2026,2^115-1] cat [2^i : i in [0..114]];
assert #{j : j in checkInputs} eq 118;
checkOutputs := [Gram64Index(j) : j in checkInputs];
assert #{M : M in checkOutputs} eq 118;
checkPos := 0;
for checkInput in checkInputs do
    // Form the string independently, starting with the least significant bit.
    checkDigits := "";
    checkValue := checkInput;
    for checkBit in [1..115] do
        checkDigits := IntegerToString(checkValue mod 2) cat checkDigits;
        checkValue := checkValue div 2;
    end for;
    assert checkValue eq 0 and #checkDigits eq 115;
    checkPos +:= 1;
    assert Gram64(checkDigits) eq checkOutputs[checkPos];
end for;
delete checkOutputs;
print "118 interface tests passed. Starting the common enumeration.";
load "Parity64.m";
ChangeDirectory(checkRoot);
assert Nrows(V) eq 816000 and Ncols(V) eq 64;
// The scaled form is even. Check the smaller shell independently so the
// 816000 total also certifies the split stated in rank64/README.md.
assert &and[IsEven(H[i,i]) : i in [1..64]];
checkLow := ShortVectors(L,6 : Proof := true);
assert #checkLow eq 960 and &and[z[2] eq 4 : z in checkLow];
assert Nrows(V)-#checkLow eq 815040;
print "Scaled norms 4 and 8 give 960 and 815040 lines respectively.";
FinishStage(4, checkTick);

assert GetCurrentDirectory() eq checkRoot;
printf "Total wall seconds: %o\n", Round(Realtime(checkStart));
print "Read checks/README.md and rank64/README.md for the arguments.";
print "The full group orders and family counts require separate proofs.";
print "ALL INCLUDED MAGMA CHECKS PASSED";
UnsetLogFile();
quit;
