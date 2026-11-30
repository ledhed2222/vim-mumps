% count set bits
function c = bitcount(n)
  c = sum(dec2bin(n) == '1');
end
