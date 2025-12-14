/*
Implement lexical analyzer to identify and count the number of verbs and nouns in an input English text using LEX. Input the filename as command line argument.

Requirements:
- Identify Verbs
- Identify Nouns
- Count both
- Input from file

Input: English text file
Output: Counts of Verbs and Nouns

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * VERB AND NOUN COUNTER
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: flex 07_verbs_nouns.l
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c
 * 
 * Step 3: Run the program
 *   Command: ./a.exe input.txt
 * 
 * EXAMPLE:
 *   $ echo "The cat runs fast" > input.txt
 *   $ ./pos_counter input.txt
 */

%{
#include <stdio.h>

int verb_count = 0;
int noun_count = 0;
%}

%%

    /* Verbs - Add more as needed for a robust subset */
"run"|"runs"|"eat"|"eats"|"walk"|"walks"|"sleep"|"sleeps"|"is"|"am"|"are"|"was"|"were"|"has"|"have"|"had"|"go"|"goes"|"play"|"plays"   { 
    printf("VERB: %s\n", yytext); 
    verb_count++; 
}

    /* Nouns - Add more as needed for a robust subset */
"cat"|"dog"|"man"|"woman"|"house"|"car"|"tree"|"book"|"computer"|"phone"|"student"|"teacher"|"school"|"college"  { 
    printf("NOUN: %s\n", yytext); 
    noun_count++; 
}

    /* Ignore other words and characters */
.|\n    { /* Ignore */ }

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

    printf("\nTotal Verbs: %d\n", verb_count);
    printf("Total Nouns: %d\n", noun_count);

    return 0;
}
