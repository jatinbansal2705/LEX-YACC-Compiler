%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
extern FILE *yyin;
%}

/* Tokens */
%token IF ELSE WHILE RETURN TYPE
%token ID INT_CONST FLOAT_CONST
%token RELOP ASSIGN ADDOP MULOP
%token SEMICOLON COMMA LPAREN RPAREN BRACE

/* 🔥 Fix for dangling else */
%nonassoc IFX
%nonassoc ELSE

%%

program:
      program statement
    | statement
    ;

statement:
      declaration
    | assignment
    | if_stmt
    | while_stmt
    | block
    | return_stmt
    ;

/* Declaration */
declaration:
    TYPE ID SEMICOLON
    { printf("Valid Declaration\n"); }
    ;

/* Assignment */
assignment:
    ID ASSIGN expression SEMICOLON
    { printf("Valid Assignment\n"); }
    ;

/* 🔥 Fixed IF-ELSE */
if_stmt:
    IF LPAREN condition RPAREN statement %prec IFX
    { printf("Valid IF Statement\n"); }
  | IF LPAREN condition RPAREN statement ELSE statement
    { printf("Valid IF-ELSE Statement\n"); }
    ;

/* While */
while_stmt:
    WHILE LPAREN condition RPAREN statement
    { printf("Valid WHILE Statement\n"); }
    ;

/* Block */
block:
    BRACE program BRACE
    { printf("Valid Block\n"); }
    ;

/* Return */
return_stmt:
    RETURN expression SEMICOLON
    { printf("Valid Return Statement\n"); }
    ;

/* Condition */
condition:
      expression RELOP expression
    | expression
    ;

/* Expression */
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
    | FLOAT_CONST
    | LPAREN expression RPAREN
    ;

%%

/* Error Handling */
void yyerror(const char *s) {
    printf("Syntax Error: %s\n", s);
}

/* Main */
int main() {
    yyin = fopen("input.c", "r");

    if (!yyin) {
        printf("Error opening file\n");
        return 1;
    }

    yyparse();
    return 0;
}