/*
Implement lexical analyzer for subset of SQL language using LEX. Input from file.

Requirements:
- Identify Keywords (SELECT, FROM, INSERT, UPDATE, etc.)
- Identify Identifiers
- Identify Operators
- Identify Literals
- Input from file

Input: SQL file
Output: Tokens

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * SQL SUBSET LEXER
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: flex 12_sql_subset.l
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c
 * 
 * Step 3: Run the program
 *   Command: ./a.exe input.sql
 * 
 * EXAMPLE:
 *   $ echo "SELECT * FROM users;" > input.sql
 *   $ ./sql_lex input.sql
 */

%{
#include <stdio.h>
%}

/* SQL Keywords Case Insensitive */
KEYWORD [Ss][Ee][Ll][Ee][Cc][Tt]|[Ff][Rr][Oo][Mm]|[Ww][Hh][Ee][Rr][Ee]|[Ii][Nn][Ss][Ee][Rr][Tt]|[Uu][Pp][Dd][Aa][Tt][Ee]|[Dd][Ee][Ll][Ee][Tt][Ee]|[Cc][Rr][Ee][Aa][Tt][Ee]|[Tt][Aa][Bb][Ll][Ee]|[Ii][Nn][Tt][Oo]|[Vv][Aa][Ll][Uu][Ee][Ss]|[Aa][Nn][Dd]|[Oo][Rr]

ID [a-zA-Z_][a-zA-Z0-9_]*
NUMBER [0-9]+
STRING \'[^\']*\'
WS [ \t\n]+

%%

{KEYWORD}   { printf("KEYWORD: %s\n", yytext); }
{ID}        { printf("IDENTIFIER: %s\n", yytext); }
{NUMBER}    { printf("NUMBER: %s\n", yytext); }
{STRING}    { printf("STRING: %s\n", yytext); }
"*"|"="|"("|")"|","|";"|"<"|">"|"<="|">="|"<>" { printf("OPERATOR/SYMBOL: %s\n", yytext); }
{WS}        { /* Ignore */ }
.           { printf("UNKNOWN: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}

int main(int argc, char **argv) {
    if (argc != 2) {
        printf("Usage: %s <filename>\n", argv[0]);
        return 1;
    }

    FILE *file = fopen(argv[1], "r");
    if (!file) {
        perror("Error opening file");
        return 1;
    }

    yyin = file;
    yylex();
    fclose(file);
    return 0;
}
