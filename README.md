# Lex Yacc Compiler

A simple compiler front-end using Flex and Bison.

## Features
- Lexical Analysis (Flex)
- Syntax Analysis (Bison)
- Supports loops, expressions, blocks

## Run
bison -d parser.y
flex lexical.l
gcc lex.yy.c parser.tab.c -o parser
.\parser.exe