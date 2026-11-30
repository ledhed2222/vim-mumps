bitcount(n) ; count set bits
 new c set c=0
 for  quit:n=0  set c=c+(n#2),n=n\2
 . write "never"
 quit c
