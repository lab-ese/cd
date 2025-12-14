/*
Implement lexical analyzer to input 'C' program file and 
a) Count number of comments 
b) Eliminate comments and 
c) Store output in a separate file

Requirements:
- Count single line comments (//)
- Count multi line comments (/ * ... * /)
- Remove comments from source
- Write clean code to output file

Input: C Source file
Output: Comment counts and Clean C file

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * COMMENT REMOVER AND COUNTER
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: flex 06_comments.l
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c
 * 
 * Step 3: Run the program
 *   Command: ./a.exe input.c output.c
 * 
 * EXAMPLE:
 *   $ echo "// comment" > test.c
 *   $ echo "int main(){}" >> test.c
 *   $ ./comment_filter test.c clean.c
 */

%{
#include <stdio.h>

int single_line_comments = 0;
int multi_line_comments = 0;
FILE *out_file;
%}

/* Definitions */
SINGLE_COMMENT  "//".*
MULTI_COMMENT   "/*"([^*]|\*+[^*/])*\*+"/"

%%

{SINGLE_COMMENT} { single_line_comments++; }
{MULTI_COMMENT}  { multi_line_comments++; }
\n               { fprintf(out_file, "\n"); }
.                { fprintf(out_file, "%s", yytext); }

%%

int yywrap() {
    return 1;
}

int main(int argc, char **argv) {
    if (argc != 3) {
        printf("Usage: %s <input_file> <output_file>\n", argv[0]);
        return 1;
    }

    FILE *in_file = fopen(argv[1], "r");
    if (!in_file) {
        perror("Error opening input file");
        return 1;
    }

    out_file = fopen(argv[2], "w");
    if (!out_file) {
        perror("Error opening output file");
        fclose(in_file);
        return 1;
    }

    yyin = in_file;
    yylex();

    printf("Single Line Comments: %d\n", single_line_comments);
    printf("Multi Line Comments: %d\n", multi_line_comments);
    printf("Clean code written to %s\n", argv[2]);

    fclose(in_file);
    fclose(out_file);
    return 0;
}
