/*
Write a Lex specification to count the number of occurrences of the word University in an input file. Input filename as command line argument. Eliminate word University and Store output in another file.

Requirements:
- Count occurrences of "University" (case-insensitive)
- Input filename as command line argument
- Eliminate all occurrences of "University"
- Store output in another file

Input: Text file
Output: Count of University occurrences and modified file without University

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * UNIVERSITY WORD COUNTER AND ELIMINATOR
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: flex 13_university_word.l
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c -o university_filter -ll
 * 
 * Step 3: Run the program
 *   Command: ./university_filter input.txt output.txt
 * 
 * EXAMPLE:
 *   $ echo "The University is great. I love University." > input.txt
 *   $ ./university_filter input.txt output.txt
 *   Found 2 occurrences of 'University'
 *   Output written to output.txt
 */

%{
#include <stdio.h>
#include <string.h>

int university_count = 0;
FILE *out_file;
%}

/* Pattern for University (case-insensitive) */
UNIVERSITY [Uu][Nn][Ii][Vv][Ee][Rr][Ss][Ii][Tt][Yy]

%%

{UNIVERSITY} {
    university_count++;
    /* Don't write to output - this eliminates the word */
}

\n {
    fprintf(out_file, "\n");
}

. {
    fprintf(out_file, "%s", yytext);
}

%%

int yywrap() {
    return 1;
}

int main(int argc, char **argv) {
    if (argc != 3) {
        printf("Usage: %s <input_file> <output_file>\n", argv[0]);
        printf("Example: %s input.txt output.txt\n", argv[0]);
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

    printf("Found %d occurrence(s) of 'University'\n", university_count);
    printf("Output written to %s\n", argv[2]);

    fclose(in_file);
    fclose(out_file);
    return 0;
}

