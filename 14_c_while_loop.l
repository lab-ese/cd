%{
#include "y.tab.h"
%}

%%

"while"     { return WHILE; }
"("         { return LPAREN; }
")"         { return RPAREN; }
";"         { return SEMICOLON; }
"{"         { return LBRACE; }
"}"         { return RBRACE; }
"="|"<"|">"|"<="|">="|"<>"|"!="|"==" { return RELOP; }
[a-zA-Z_][a-zA-Z0-9_]*  { return ID; }
[0-9]+      { return NUM; }
[ \t\n]     { /* Ignore */ }
.           { return yytext[0]; }

%%

int yywrap() {
    return 1;
}
