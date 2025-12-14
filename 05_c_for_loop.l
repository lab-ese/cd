%{
#include "y.tab.h"
%}

%%

"for"       { return FOR; }
"("         { return LPAREN; }
")"         { return RPAREN; }
";"         { return SEMICOLON; }
"="         { return ASSIGN; }
"<"|">"|"<="|">="|"=="|"!=" { return RELOP; }
"++"|"--"   { return INC_DEC; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }
[0-9]+      { return NUM; }
[ \t\n]     { /* Ignore whitespace */ }
.           { return yytext[0]; }

%%

int yywrap() {
    return 1;
}
