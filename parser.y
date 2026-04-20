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
%token SEMICOLON COMMA LPAREN RPAREN LBRACE RBRACE

/* Precedence for Dangling Else */
%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE

%%

/* Entry point */
start: program ;

/* Allows for multiple statements or an empty file/block */
program:
      program statement
    | /* epsilon */
    ;

statement:
      declaration
    | assignment
    | if_stmt
    | while_stmt
    | block
    | SEMICOLON
    ;

declaration:
    TYPE ID SEMICOLON
    {
        printf("Valid Declaration\n");
    }
    ;

assignment:
    ID ASSIGN expression SEMICOLON
    {
        printf("Valid Assignment\n");
    }
    ;

if_stmt:
      IF LPAREN expression RPAREN statement %prec LOWER_THAN_ELSE
      { printf("Valid IF Statement\n"); }
    | IF LPAREN expression RPAREN statement ELSE statement
      { printf("Valid IF-ELSE Statement\n"); }
    ;

while_stmt:
    WHILE LPAREN expression RPAREN statement
    {
        printf("Valid WHILE Statement\n");
    }
    ;

block:
    LBRACE program RBRACE
    {
        printf("Valid Block\n");
    }
    ;

/* Logic and Math Expressions */
expression:
      math_expr
    | math_expr RELOP math_expr
    ;

math_expr:
      math_expr ADDOP term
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

void yyerror(const char *s) {
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main() {
    yyin = fopen("input.c", "r");

    if (!yyin) {
        printf("Error opening file\n");
        return 1;
    }

    yyparse();
    return 0;
}