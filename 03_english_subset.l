/*
Implement lexical analyzer for subset of English Language using LEX. Input from file. Perform any one error detection.

Requirements:
- Identify Verbs
- Identify Nouns
- Identify Adjectives
- Identify Pronouns
- Identify basic punctuation
- Identify Conjunctions
- Error Detection: Identify words not in the known subset

Input: English text from a file
Output: Token types for known words, Error for unknown words

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * ENGLISH LANGUAGE LEIXCAL ANALYZER
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: lex 03_english_subset.l
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c -o english_lex -ll
 * 
 * Step 3: Run the program with filename as argument
 *   Command: ./english_lex input.txt
 * 
 * EXAMPLE:
 *   $ echo "he runs fast" > input.txt
 *   $ ./english_lex input.txt
 */

%{
#include <stdio.h>
%}

%%

    /* Pronouns */
"I"|"he"|"she"|"it"|"they"|"we"|"you"|"He"|"She"|"It"|"They"|"We"|"You"  { printf("PRONOUN: %s\n", yytext); }

    /* Verbs */
"am"|"is"|"are"|"was"|"were"|"run"|"runs"|"walk"|"walks"|"eat"|"eats"|"sleep"|"sleeps"   { printf("VERB: %s\n", yytext); }

    /* Nouns */
"dog"|"cat"|"car"|"house"|"tree"|"book"|"computer"|"man"|"woman"|"park"  { printf("NOUN: %s\n", yytext); }

    /* Adjectives */
"good"|"bad"|"fast"|"slow"|"big"|"small"|"red"|"blue"|"happy"|"sad"   { printf("ADJECTIVE: %s\n", yytext); }

    /* Conjunctions */
"and"|"or"|"but"|"because"|"if"|"then"   { printf("CONJUNCTION: %s\n", yytext); }

    /* Punctuation */
"."|","|"!"|"?"   { printf("PUNCTUATION: %s\n", yytext); }

    /* Whitespace */
[ \t\n]+          { /* Ignore */ }

    /* Error Detection for Unknown Words */
[a-zA-Z]+         { printf("ERROR: Unknown word '%s'\n", yytext); }

.                 { printf("UNKNOWN CHAR: %s\n", yytext); }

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
