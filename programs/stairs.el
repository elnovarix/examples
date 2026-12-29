fn main() {
  var row = 1;
  loop row < 5 {
    var column = 0;
    loop column < row {
      put 42;
      set column = column + 1;
    }
    put 10;
    set row = row + 1;
  }
  ret 0;
}
