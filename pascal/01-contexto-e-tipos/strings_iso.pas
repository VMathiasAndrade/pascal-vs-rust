program StringsISO(output);
{ Strings no Pascal classico (ISO 7185): nao existe tipo 'string' nativo. }
{ Usa-se 'packed array [1..N] of char' com tamanho fixo em compilacao e preenchimento com espacos. }

type
  TStr10 = packed array [1..10] of char;

var
  a, b: TStr10;
  i: integer;

begin
  a := 'Pascal    '; { exatamente 10 caracteres }
  b := 'Pascal    ';

  WriteLn('String ISO inicial: [', a, ']');
  WriteLn('a = b ? ', a = b);

  { Mutabilidade caractere a caractere (1 byte ASCII/estendido) }
  a[1] := 'p';
  a[7] := '!';
  WriteLn('Apos mutacao a[1] e a[7]: [', a, ']');
  Write('Codigos Ord dos 4 primeiros chars: ');
  for i := 1 to 4 do
    Write(Ord(a[i]):1, ' ');
  WriteLn;
end.
