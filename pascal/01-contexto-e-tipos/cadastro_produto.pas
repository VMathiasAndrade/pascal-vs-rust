program CadastroProduto(output);
{ Exemplo equivalente em Pascal ISO 7185 (compilado com fpc -Miso) }
{ Demonstra tipos primitivos, registro (record), constante, funcao e legibilidade }

const
  TAXA_DESCONTO = 0.10;
  QTD_MIN_DESCONTO = 5;

type
  TNomeCurto = packed array [1..12] of char;
  TProduto = record
    codigo: integer;
    nome: TNomeCurto;
    categoria: char;
    precoUnitario: real;
    quantidade: integer;
    emEstoque: boolean;
  end;

var
  item: TProduto;
  totalFinal: real;

function CalcularTotal(p: TProduto): real;
var
  bruto: real;
begin
  if not p.emEstoque then
    CalcularTotal := 0.0
  else
  begin
    bruto := p.precoUnitario * p.quantidade;
    if p.quantidade >= QTD_MIN_DESCONTO then
      CalcularTotal := bruto * (1.0 - TAXA_DESCONTO)
    else
      CalcularTotal := bruto;
  end;
end;

begin
  item.codigo := 101;
  item.nome := 'Teclado Mec.';
  item.categoria := 'P';
  item.precoUnitario := 250.00;
  item.quantidade := 6;
  item.emEstoque := true;

  totalFinal := CalcularTotal(item);

  WriteLn('Produto: ', item.nome, ' (Codigo ', item.codigo:1, ')');
  WriteLn('Categoria: ', item.categoria, ' | Em estoque: ', item.emEstoque);
  WriteLn('Preco unitario: ', item.precoUnitario:1:2, ' | Qtd: ', item.quantidade:1);
  WriteLn('Total final: ', totalFinal:1:2);
end.
