fun starter "" = ""
  | starter word = str( Char.toUpper( String.sub (word, 0))) ;
    

fun abbreviate "" = ""
  | abbreviate s =
      let
        val words = String.tokens (fn c => c = #" " orelse c = #"-" orelse c = #"_") s
      in
        String.concat (map starter words)
      end;

