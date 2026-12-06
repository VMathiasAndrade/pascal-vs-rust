program ErroTipo(output);
{ Arquivo INTENCIONALMENTE INVALIDO para demonstrar tipagem estatica forte em Pascal ISO 7185. }
{ Nao deve ser tratado como teste aprovado: a falha de compilacao e o resultado esperado. }

var
  inteiro: integer;
  flutuante: real;

begin
  flutuante := 3.75;
  { Pascal exige conversao explicita com trunc() ou round(); atribuicao direta e rejeitada }
  inteiro := flutuante;
  WriteLn(inteiro);
end.
