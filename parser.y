%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
%}

%token NUMBER VARIABLE PLUS EQUAL

%%

statement:
    VARIABLE EQUAL expression
    {
        printf("Valid Assignment Statement\n");
    }
    ;

expression:
    NUMBER PLUS NUMBER
    ;

%%

void yyerror(const char *s) {
    printf("Syntax Error\n");
}

int main() {
    printf("Checking Syntax...\n");
    yyparse();
    return 0;
}