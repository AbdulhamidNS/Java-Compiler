import java_cup.runtime.*;

%%

%class Lexer
%unicode
%cup
%line
%column

%{

    private Symbol make(int type) {
        return new Symbol(type, yyline, yycolumn);
    }

    private Symbol make(int type, Object value) {
        return new Symbol(type, yyline, yycolumn, value);
    }

%}

digit     = [0-9]
number    = {digit}+("."{digit}+)?
letter    = [a-zA-Z]
id        = {letter}({letter}|{digit})*

%%

"int"           { return make(sym.INT); }
"float"         { return make(sym.FLOAT); }

{id}            { return make(sym.ID, yytext()); }

{number} {
    if (yytext().contains(".")) {
        return make(sym.FLOAT_LITERAL, Float.valueOf(yytext()));
    } else {
        return make(sym.INT_LITERAL, Integer.valueOf(yytext()));
    }
}

"="     { return make(sym.ASSIGN); }
";"     { return make(sym.SEMI); }
"("     { return make(sym.LP); }
")"     { return make(sym.RP); }

"+"     { return make(sym.PLUS); }
"-"     { return make(sym.MINUS); }
"*"     { return make(sym.MULT); }
"/"     { return make(sym.DIV); }

[ \t\r\n\f]+    { }

. { System.err.println("Illegal character: " + yytext()); }

<<EOF>> { return make(sym.EOF); }
