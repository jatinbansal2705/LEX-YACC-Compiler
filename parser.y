%{
#include <stdio.h>
#include <stdlib.h>
void yyerror(const char *s);
int yylex();
extern FILE *yyin;
%}

%token TYPE IF WHILE
%token ID INT_CONST
%token ADDOP MULOP ASSIGN
%token SEMICOLON LPAREN RPAREN
%token BRACE

%%

program:
    program statement
    | statement
    ;

statement:
      declaration
    | assignment
    | while_stmt
    | block
    ;

block:
    BRACE program BRACE
    { printf("Valid Block\n"); }
    ;

while_stmt:
    WHILE LPAREN expression RPAREN statement
    { printf("Valid WHILE Statement\n"); }
    ;

declaration:
    TYPE ID SEMICOLON
    { printf("Valid Declaration\n"); }
    ;

expression:
      expression ADDOP term
    | term
    ;

term:
      term MULOP factor
    | factor
    ;

factor:
      ID
    | INT_CONST
    | LPAREN expression RPAREN
    ;

assignment:
    ID ASSIGN expression SEMICOLON
    { printf("Valid Assignment\n"); }
    ;

%%

void yyerror(const char *s){
    printf("Syntax Error\n");
}

void yyerror(const char *s){
    printf("Syntax Error: %s\n", s);
}

int main(){
    yyin = fopen("input.c","r");
    yyparse();
    return 0;
}