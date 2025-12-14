/*
Implement word count program using LEX. Input filename as command line argument. Count the number of lines, words and characters in the file.

Requirements:
- Count Lines
- Count Words
- Count Characters
- Input filename from command line

Input: Any text file
Output: Counts of Lines, Words, and Characters

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * WORD COUNT PROGRAM USING LEX
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: lex 04_word_count.l
 *   (This creates lex.yy.c file)
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c -o wordcount -ll
 *   OR if -ll doesn't work, use: gcc lex.yy.c -o wordcount -lfl
 *   (This creates executable named 'wordcount')
 * 
 * Step 3: Run the program with filename as argument
 *   Command: ./wordcount input.txt
 *   (Replace input.txt with your actual filename)
 * 
 * EXAMPLE:
 *   $ lex 04_word_count.l
 *   $ gcc lex.yy.c -o wordcount -ll
 *   $ ./wordcount sample.txt
 */

%{
#include <stdio.h>
#include <stdlib.h>

/* Global counters for lines, words, and characters */
int line_count = 0;
int word_count = 0;
int char_count = 0;
%}

/* Define word pattern: sequence of alphabets and digits */
WORD [a-zA-Z0-9]+

%%

{WORD}      { word_count++; char_count += yyleng; }  /* Count words and their characters */
\n          { line_count++; char_count++; }          /* Count newlines */
.           { char_count++; }                        /* Count all other characters */

%%

int yywrap() {
    return 1;  /* Indicates end of input */
}

int main(int argc, char *argv[]) {
    FILE *file;
    
    /* Check if filename is provided as command line argument */
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
        fprintf(stderr, "Example: %s input.txt\n", argv[0]);
        exit(1);
    }
    
    /* Open the file */
    file = fopen(argv[1], "r");
    if (!file) {
        fprintf(stderr, "Error: Cannot open file '%s'\n", argv[1]);
        perror("fopen");
        exit(1);
    }
    
    /* Set the input file for lex */
    yyin = file;
    
    printf("Analyzing file: %s\n", argv[1]);
    printf("================================\n");
    
    /* Start the lexical analysis */
    yylex();
    
    /* Close the file */
    fclose(file);
    
    /* Display results */
    printf("\nResults:\n");
    printf("--------\n");
    printf("Lines:      %d\n", line_count);
    printf("Words:      %d\n", word_count);
    printf("Characters: %d\n", char_count);
    
    return 0;
}
