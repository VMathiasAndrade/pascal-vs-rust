program Maior;

{$mode iso}

function MaiorDeDois(A, B: Integer): Integer;
begin
  if A >= B then
    MaiorDeDois := A
  else
    MaiorDeDois := B;
end;

var
  A, B, Resultado, I, Soma: Integer;
begin
  A := 14;
  B := 9;
  Resultado := MaiorDeDois(A, B);

  Writeln('maior=', Resultado:1);
  Writeln('aritmetica=', ((A + B) * 2):1);
  Writeln('divisao inteira=', (A div B):1);
  Writeln('resto=', (A mod B):1);
  Writeln('relacional=', A > B);
  Writeln('logica=', (A > B) and (B > 0));

  Soma := 0;
  for I := 1 to 3 do
    Soma := Soma + I;
  Writeln('soma for=', Soma:1);
end.
