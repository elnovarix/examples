fn main() {
  var a = 0;
  var b = 1;
  loop a < 10 {
    put 48 + a;
    let next = a + b;
    set a = b;
    set b = next;
  }
  put 10;
  ret 0;
}
