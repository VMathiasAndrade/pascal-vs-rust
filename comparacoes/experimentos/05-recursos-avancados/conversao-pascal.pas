
program ConversaoPascal;

var
  texto: packed array[1..3] of char;
  numero: integer;
  i: integer;
  valido: boolean;

begin
  texto := 'abc';
  numero := 0;
  valido := true;

  for i := 1 to 3 do
  begin
    if (texto[i] < '0') or (texto[i] > '9') then
      valido := false
    else
      numero := numero * 10 + ord(texto[i]) - ord('0')
  end;

  if valido then
    writeln('Conversao realizada: ', numero)
  else
    writeln('Erro: texto invalido para conversao!')
end.
