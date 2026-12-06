program DemoEscopo(output);
{ Demonstracao pratica de escopo lexico (estatico) e subprogramas aninhados em Pascal ISO 7185 }

var
  x: integer;

procedure MostrarGlobal;
begin
  { Acessa o 'x' global resolvido lexicamente no ponto de definicao }
  WriteLn('Em MostrarGlobal, x global = ', x:1);
end;

procedure Externa(param: integer);
var
  x: integer; { Oculta (shadowing) o 'x' global dentro de Externa e seus filhos }

  procedure Interna;
  var
    y: integer;
  begin
    y := 30;
    { Em escopo lexico, Interna enxerga 'x' de Externa (nao o 'x' global) }
    WriteLn('Em Interna: x (de Externa) = ', x:1, ', param = ', param:1, ', y = ', y:1);
  end;

begin
  x := 20;
  WriteLn('Em Externa antes de Interna: x = ', x:1);
  Interna;
  { Mesmo chamada dentro de Externa, MostrarGlobal enxerga o 'x' global }
  MostrarGlobal;
end;

begin
  x := 10;
  WriteLn('No programa principal (antes): x global = ', x:1);
  Externa(5);
  WriteLn('No programa principal (depois): x global = ', x:1);
end.
