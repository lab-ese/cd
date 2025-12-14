%{
#include "y.tab.h"
%}

%%

"SELECT"|"select"   { return SELECT; }
"FROM"|"from"       { return FROM; }
"WHERE"|"where"     { return WHERE; }
"AND"|"and"         { return AND; }
"OR"|"or"           { return OR; }
"*"                 { return STAR; }
","                 { return COMMA; }
"="|"<"|">"|"<="|">="|"<>"|"!=" { return RELOP; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }
[0-9]+              { return NUM; }
\"[^\"]*\"|\'[^\']*\' { return STR; }
[ \t\n]             { /* Ignore */ }
.                   { return yytext[0]; }

%%

int yywrap() {
    return 1;
}
