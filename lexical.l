%{
#include <stdio.h>
#include "parser.tab.h"

int yywrap(void) { return 1; }
%}

%%

"if"                { return IF; }
"else"              { return ELSE; }
"while"             { return WHILE; }
"return"            { return RETURN; }
"int"|"float"|"char" { return TYPE; }

[0-9]+\.[0-9]+      { return FLOAT_CONST; }
[0-9]+              { return INT_CONST; }

[a-zA-Z_][a-zA-Z0-9_]* { return ID; }

"=="|"!="|"<="|">="|"<"|">" { return RELOP; }
"="                 { return ASSIGN; }
"+"|"-"             { return ADDOP; }
"*"|"/"             { return MULOP; }

"{"                 { return LBRACE; }
"}"                 { return RBRACE; }
";"                 { return SEMICOLON; }
","                 { return COMMA; }
"("                 { return LPAREN; }
")"                 { return RPAREN; }

[ \t\n\r]+          ;

.                   { printf("Lexical Error: %s\n", yytext); }

%%