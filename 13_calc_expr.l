%{
#include "y.tab.h"
#include <stdlib.h>
void yyerror(char *);
%}

%%

[0-9]+  { yylval = atoi(yytext); return INT; }
[-+*/()] { return yytext[0]; }
[ \t] ;
\n      { return '\n'; }
.       { yyerror("Unknown character"); }

%%

int yywrap(void) {
    return 1;
}
