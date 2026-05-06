%{
#include "y.tab.h"
#include <stdlib.h>
%}

%%
[0-9]+      { yylval = atoi(yytext); return NUMBER; }
[a-zA-Z]+   { return VARIABLE; }
"+"         { return PLUS; }
"="         { return EQUAL; }
[ \t\n]     ;
%%

int yywrap() {
    return 1;
}