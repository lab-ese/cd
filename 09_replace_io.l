/*
Program to count number of scanf and printf statement in a “C” program & replace them with readf and writef statements and store output in a separate file. Input from file.

Requirements:
- Count printf
- Count scanf
- Replace printf with writef
- Replace scanf with readf
- Output to separate file

Input: C codes file
Output: Counts and Modified C code file

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * IO REPLACER
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: flex 09_replace_io.l
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c
 * 
 * Step 3: Run the program
 *   Command: ./a.exe input.c output.c
 * 
 * EXAMPLE:
 *   $ echo "printf(\"Hello\");" > input.c
 *   $ ./io_replacer input.c output.c
 */

%{
#include <stdio.h>

int printf_count = 0;
int scanf_count = 0;
FILE *out_file;
%}

%%

"printf"    { fprintf(out_file, "writef"); printf_count++; }
"scanf"     { fprintf(out_file, "readf"); scanf_count++; }
\n          { fprintf(out_file, "\n"); }
.           { fprintf(out_file, "%s", yytext); }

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

    printf("Replaced %d printf statements with writef\n", printf_count);
    printf("Replaced %d scanf statements with readf\n", scanf_count);
    printf("Modified code written to %s\n", argv[2]);

    fclose(in_file);
    fclose(out_file);
    return 0;
}
