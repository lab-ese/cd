/*
Design and implement a lexical analyzer using LEX for validating structured input formats.

Requirements:
- Validate Mobile Numbers (10 digits)
- Validate Email Addresses
- Validate Dates (DD/MM/YYYY)

Input: Strings containing structured data
Output: Validation status (Valid/Invalid) and Type

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * STRUCTURED INPUT VALIDATOR
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate C code from LEX file
 *   Command: lex 02_validate_format.l
 * 
 * Step 2: Compile the generated C code
 *   Command: gcc lex.yy.c -o validator -ll
 * 
 * Step 3: Run the program
 *   Command: ./validator
 *   (Type input and press Ctrl+D to end, or pipe a file)
 * 
 * EXAMPLE:
 *   $ echo "test@example.com" | ./validator
 *   $ echo "9876543210" | ./validator
 */

%{
#include <stdio.h>
%}

/* Definitions */
DIGIT       [0-9]
MOBILE      [6-9]{DIGIT}{9}
EMAIL       [a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}
DATE        ([0-2][0-9]|3[0-1])\/(0[1-9]|1[0-2])\/[0-9]{4}

%%

{MOBILE}    { printf("VALID MOBILE: %s\n", yytext); }
{EMAIL}     { printf("VALID EMAIL: %s\n", yytext); }
{DATE}      { printf("VALID DATE: %s\n", yytext); }
\n          { /* Ignore newlines */ }
.           { printf("INVALID FORMAT: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter Mobile Number, Email, or Date (DD/MM/YYYY):\n");
    yylex();
    return 0;
}
