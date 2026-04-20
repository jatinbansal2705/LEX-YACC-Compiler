%{
#include <stdio.h>
#include <stdlib.h>
void yyerror(const char *s);
int yylex();
%}

%token TYPE IF WHILE
%token ID INT_CONST
%token ADDOP MULOP ASSIGN
%token SEMICOLON LPAREN RPAREN

%%

program:
    program statement
    | statement
    ;

statement:
      declaration
    | assignment
    ;

declaration:
    TYPE ID SEMICOLON
    { printf("Valid Declaration\n"); }
    ;

assignment:
    ID ASSIGN INT_CONST SEMICOLON
    { printf("Valid Assignment\n"); }
    ;

%%

void yyerror(const char *s){
    printf("Syntax Error\n");
}

int main(){
    yyparse();
    return 0;
}