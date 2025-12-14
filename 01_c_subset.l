/*
Implement lexical analyzer for subset of C language using LEX.

Requirements:
- Identify Keywords (int, float, char, etc.)
- Identify Identifiers
- Identify Constants/Numbers
- Identify Operators
- Identify Punctuation/Separators

Input: A C source code snippet
Output: Token types and values

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * LEXICAL ANALYZER FOR SUBSET OF C
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: lex 01_c_subset.l
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c -o c_lex -ll
 * 
 * Step 3: Run the program
 *   Command: ./c_lex input.c
 * 
 * EXAMPLE:
 *   $ echo "int main() { int a = 10; }" > test.c
 *   $ ./c_lex test.c
 */

%{
#include <stdio.h>
%}

/* Declarations */
DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
NUMBER      {DIGIT}+(\.{DIGIT}+)?
WS          [ \t\n]

%%

    /* Keywords */
"auto"|"break"|"case"|"char"|"const"|"continue"|"default"|"do"|"double"|"else"|"enum"|"extern"|"float"|"for"|"goto"|"if"|"int"|"long"|"register"|"return"|"short"|"signed"|"sizeof"|"static"|"struct"|"switch"|"typedef"|"union"|"unsigned"|"void"|"volatile"|"while"   { printf("KEYWORD: %s\n", yytext); }

    /* Operators */
"+"|"-"|"*"|"/"|"%"|"++"|"--"|"="|"+="|"-="|"*="|"/="|"%="|"=="|"!="|">"|"<"|">="|"<="|"&&"|"||"|"!"|"&"|"|"|"^"|"~"|"<<"|">>"   { printf("OPERATOR: %s\n", yytext); }

    /* Separators */
"("|")"|"{"|"}"|"["|"]"|";"|","|"."   { printf("SEPARATOR: %s\n", yytext); }

    /* Identifiers */
{ID}        { printf("IDENTIFIER: %s\n", yytext); }

    /* Constants */
{NUMBER}    { printf("CONSTANT: %s\n", yytext); }

    /* String Literals */
\"[^\"]*\"  { printf("STRING_LITERAL: %s\n", yytext); }

    /* Whitespace */
{WS}        { /* Ignore whitespace */ }

    /* Comments */
"//".*              { /* Ignore single line comments */ }
"/*"([^*]|\*+[^*/])*\*+"/" { /* Ignore multi line comments */ }

    /* Errors */
.           { printf("UNKNOWN_TOKEN: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            perror("Error opening file");
            return 1;
        }
        yyin = file;
    }
    
    yylex();
    return 0;
}
