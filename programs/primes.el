fn main() {
  var n = 2;
  loop n < 10 {
    var prime = n > 1;
    var divisor = 2;
    loop divisor * divisor < n + 1 {
      var remainder = n;
      loop remainder + 1 > divisor {
        set remainder = remainder - divisor;
      }
      if remainder = 0 {
        set prime = 0 = 1;
      }
      set divisor = divisor + 1;
    }
    if prime { put 48 + n; }
    set n = n + 1;
  }
  put 10;
  ret 0;
}
