/*
Write Lex specification to count the number of vowels and consonants and replace all uppercase letters with lowercase and store the output in another file. Input from file.

Requirements:
- Count Vowels
- Count Consonants
- Convert Uppercase to Lowercase
- Input from file
- Output to separate file

Input: Text file
Output: Counts and modified file content

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * VOWEL CONSONANT COUNTER AND CASE CONVERTER
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: flex 08_vowels_case.l
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c
 * 
 * Step 3: Run the program
 *   Command: ./a.exe input.txt output.txt
 * 
 * EXAMPLE:
 *   $ echo "HELLO World" > input.txt
 *   $ ./text_processor input.txt output.txt
 */

%{
#include <stdio.h>

int vowels = 0;
int consonants = 0;
FILE *out_file;
%}

%%

[AEIOUaeiou] {
    vowels++;
    /* Convert to lowercase if uppercase */
    if (yytext[0] >= 'A' && yytext[0] <= 'Z') {
        fprintf(out_file, "%c", yytext[0] + 32);
    } else {
        fprintf(out_file, "%c", yytext[0]);
    }
}

[B-DF-HJ-NP-TV-Zb-df-hj-np-tv-z] {
    consonants++;
    /* Convert to lowercase if uppercase */
    if (yytext[0] >= 'A' && yytext[0] <= 'Z') {
        fprintf(out_file, "%c", yytext[0] + 32);
    } else {
        fprintf(out_file, "%c", yytext[0]);
    }
}

\n {
    fprintf(out_file, "\n");
}

. {
    /* Copy other characters as is */
    fprintf(out_file, "%s", yytext);
}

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

    printf("Vowels: %d\n", vowels);
    printf("Consonants: %d\n", consonants);
    printf("Converted text written to %s\n", argv[2]);

    fclose(in_file);
    fclose(out_file);
    return 0;
}
