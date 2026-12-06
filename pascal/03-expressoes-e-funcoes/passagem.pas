program Passagem;

{$mode iso}

procedure SomarValor(A: Integer);
begin
  A := A + 10;
  Writeln('dentro do valor: ', A:1);
end;

procedure SomarReferencia(var A: Integer);
begin
  A := A + 10;
  Writeln('dentro da referencia: ', A:1);
end;

var
  Numero: Integer;
begin
  Numero := 5;
  SomarValor(Numero);
  Writeln('apos valor: ', Numero:1);

  SomarReferencia(Numero);
  Writeln('apos referencia: ', Numero:1);
end.
