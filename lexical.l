%{
#include <stdio.h>
#include "parser.tab.h"
int yywrap(void){ return 1; }
%}

%%
"int"|"float"|"char" { return TYPE; }
"if" { return IF; }
"while" { return WHILE; }

[0-9]+ { return INT_CONST; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }

"+"|"-" { return ADDOP; }
"*"|"/" { return MULOP; }
"{"|"}" { return BRACE; }
"=" { return ASSIGN; }

";" { return SEMICOLON; }
"(" { return LPAREN; }
")" { return RPAREN; }

[ \t\n]+ ;

. { printf("Invalid token: %s\n", yytext); }
%%