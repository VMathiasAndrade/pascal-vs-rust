program TiposERepresentacao(output);
{ Compara tipos primitivos e aspectos de representacao em Pascal. }
{ Nota: MaxInt, Ord, Chr e Succ fazem parte da norma ISO 7185. }
{ SizeOf e High/Low sao extensoes do Free Pascal; compilado aqui no modo padrao do FPC }
{ apenas para inspecao de representacao em memoria na plataforma x86_64. }

type
  TNota = 0..10; { Subfaixa: conjunto restrito de valores definido pelo programador }

var
  i: integer;
  r: real;
  b: boolean;
  c: char;
  n: TNota;

begin
  i := -42;
  r := 3.14159;
  b := true;
  c := 'A';
  n := 9;

  WriteLn('--- Valores e tipos primitivos ---');
  WriteLn('integer: ', i, ' | boolean: ', b, ' | char: ', c, ' | real: ', r:1:5);
  WriteLn('subfaixa TNota (0..10): ', n);

  WriteLn('--- Representacao na implementacao Free Pascal (x86_64, modo FPC) ---');
  WriteLn('SizeOf(integer) = ', SizeOf(integer), ' bytes (faixa ', Low(integer), ' .. ', High(integer), ')');
  WriteLn('SizeOf(LongInt) = ', SizeOf(LongInt), ' bytes (faixa ', Low(LongInt), ' .. ', High(LongInt), ')');
  WriteLn('SizeOf(Int64)   = ', SizeOf(Int64), ' bytes');
  WriteLn('SizeOf(real)    = ', SizeOf(real), ' bytes (IEEE 754)');
  WriteLn('SizeOf(boolean) = ', SizeOf(boolean), ' byte (Ord(false)=', Ord(false), ', Ord(true)=', Ord(true), ')');
  WriteLn('SizeOf(char)    = ', SizeOf(char), ' byte (Ord(''A'')=', Ord(c), ', MaxInt=', MaxInt, ')');
end.
