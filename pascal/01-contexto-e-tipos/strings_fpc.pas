program StringsFPC;
{ Extensoes de strings no Free Pascal 3.2.2 (modo padrao -Mfpc, FORA da norma ISO 7185) }
{ Demonstra ShortString (estilo Turbo Pascal, max 255 bytes) e AnsiString (heap, copy-on-write) }

var
  curta: ShortString;
  dinamica: AnsiString;
  copia: AnsiString;

begin
  { ShortString: byte 0 guarda o comprimento atual (0..255), alocada estaticamente }
  curta := 'Pascal';
  WriteLn('ShortString: "', curta, '" | Length=', Length(curta), ' | SizeOf=', SizeOf(curta));

  { AnsiString: alocada no heap com tamanho dinamico e contagem de referencias (COW) }
  dinamica := 'Ola';
  dinamica := dinamica + ' mundo';
  copia := dinamica;        { compartilha buffer ate ocorrer escrita }
  copia[1] := 'o';          { copy-on-write: aloca novo buffer sem alterar 'dinamica' }

  WriteLn('AnsiString original: "', dinamica, '" | Length=', Length(dinamica));
  WriteLn('AnsiString copia mutada: "', copia, '" | Pos("mundo")=', Pos('mundo', copia));
end.
