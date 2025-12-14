/*
Implement LEX specification for subset of Python language. Input from file.

Requirements:
- Identify Keywords (def, if, else, etc.)
- Identify Identifiers
- Identify Literals (Strings, Numbers)
- Identify Operators
- Handle Indentation (Optional/Simulated)

Input: Python script
Output: Token recognition

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * PYTHON SUBSET LEXER
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: flex 10_python_subset.l
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c
 * 
 * Step 3: Run the program
 *   Command: ./a.exe input.py
 * 
 * EXAMPLE:
 *   $ echo "def func(): pass" > input.py
 *   $ ./py_lex input.py
 */

%{
#include <stdio.h>
%}

/* Python Keywords */
KEYWORD "def"|"return"|"if"|"else"|"elif"|"while"|"for"|"in"|"range"|"print"|"import"|"from"|"class"|"try"|"except"|"pass"|"True"|"False"|"None"|"and"|"or"|"not"|"is"

/* Identifiers and Literals */
ID [a-zA-Z_][a-zA-Z0-9_]*
NUMBER [0-9]+(\.[0-9]+)?
STRING \"[^\"]*\"|\'[^\']*\'
COMMENT "#".*

%%

{KEYWORD}   { printf("KEYWORD: %s\n", yytext); }
{ID}        { printf("IDENTIFIER: %s\n", yytext); }
{NUMBER}    { printf("NUMBER: %s\n", yytext); }
{STRING}    { printf("STRING: %s\n", yytext); }
{COMMENT}   { printf("COMMENT: %s\n", yytext); }
"+"|"-"|"*"|"/"|"%"|"="|"+="|"-="|"*="|"/="|"=="|"!="|">"|"<"|">="|"<=" { printf("OPERATOR: %s\n", yytext); }
"("|")"|"["|"]"|"{"|"}"|":"|","|"." { printf("SEPARATOR: %s\n", yytext); }
[ \t]       { /* Ignore inline whitespace */ }
\n          { printf("NEWLINE\n"); }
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
