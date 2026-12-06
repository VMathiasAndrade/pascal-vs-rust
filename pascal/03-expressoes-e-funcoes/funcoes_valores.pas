program FuncoesValores;

uses SysUtils;

type
  TOperacao = function(A: Integer): Integer;

function Dobro(A: Integer): Integer;
begin
  Dobro := A * 2;
end;

function Executar(Operacao: TOperacao; A: Integer): Integer;
begin
  Executar := Operacao(A);
end;

begin
  Writeln('resultado=', Executar(@Dobro, 7):1);
end.
