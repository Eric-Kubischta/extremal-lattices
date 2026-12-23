load "basic.m";
G := G48;
assert #ShortVectors(LatticeWithGram(G),4 : Max := 1, Proof := true) eq 0;
print "Rank 48. Minimum 6 confirmed.";
