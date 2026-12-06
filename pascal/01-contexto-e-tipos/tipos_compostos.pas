program TiposCompostos(output);
{ Demonstra tipos compostos em Pascal ISO 7185: array, record (incluindo variante) e set }

type
  TIndice = 1..4;
  TVetorNotas = array [TIndice] of integer;

  TTipoForma = (Circulo, Retangulo);
  TForma = record
    case tipo: TTipoForma of
      Circulo: (raio: real);
      Retangulo: (largura, altura: real);
  end;

  TDia = (Seg, Ter, Qua, Qui, Sex, Sab, Dom);
  TConjuntoDias = set of TDia;

var
  notas: TVetorNotas;
  i, soma: integer;
  f1, f2: TForma;
  uteis, plantao, intersecao: TConjuntoDias;

function CalcularArea(f: TForma): real;
begin
  case f.tipo of
    Circulo:   CalcularArea := 3.14159 * f.raio * f.raio;
    Retangulo: CalcularArea := f.largura * f.altura;
  end;
end;

begin
  { 1. Array com indice arbitrario 1..4 }
  notas[1] := 8;
  notas[2] := 9;
  notas[3] := 7;
  notas[4] := 10;
  soma := 0;
  for i := 1 to 4 do
    soma := soma + notas[i];
  WriteLn('Array [1..4] soma = ', soma:1, ' | media = ', (soma / 4.0):1:2);

  { 2. Record variante (uniao discriminada) }
  f1.tipo := Circulo;
  f1.raio := 2.0;
  f2.tipo := Retangulo;
  f2.largura := 3.0;
  f2.altura := 4.0;
  WriteLn('Area circulo = ', CalcularArea(f1):1:2, ' | Area retangulo = ', CalcularArea(f2):1:2);

  { 3. Set nativo (conjunto como mapa de bits) }
  uteis := [Seg, Ter, Qua, Qui, Sex];
  plantao := [Sex, Sab];
  intersecao := uteis * plantao;
  WriteLn('Sex eh dia util? ', Sex in uteis);
  WriteLn('Sab esta na intersecao uteis*plantao? ', Sab in intersecao);
  WriteLn('Sex esta na intersecao uteis*plantao? ', Sex in intersecao);
end.
