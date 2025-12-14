/*
Write a YACC specification to check the syntax of "for" statement of 'C' language. Implement any one error detection.

Requirements:
- Define Grammar for 'for' loop
- Handle 3 parts of for loop: Initialization, Condition, Increment/Decrement
- Error detection for invalid syntax

Input: A C for loop statement
Output: Valid or Invalid

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * YACC SPECIFICATION FOR C FOR LOOP
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate YACC C code
 *   Command: yacc -d 05_c_for_loop.y
 *   (Creates y.tab.c and y.tab.h)
 * 
 * Step 2: Generate LEX C code
 *   Command: lex 05_c_for_loop.l
 *   (Creates lex.yy.c)
 * 
 * Step 3: Compile both
 *   Command: gcc lex.yy.c y.tab.c -o for_parser -ll
 * 
 * Step 4: Run
 *   Command: ./for_parser
 *   (Enter a for loop and press Ctrl+D or Ctrl+Z to check)
 * 
 * EXAMPLE:
 *   $ ./for_parser
 *   for(i=0;i<10;i++)
 *   Valid for loop Syntax
 */

%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token FOR LPAREN RPAREN SEMICOLON ASSIGN RELOP INC_DEC ID NUM

%%

stmt: FOR LPAREN init SEMICOLON cond SEMICOLON iter RPAREN block { printf("\nValid for loop Syntax\n"); }
    | FOR LPAREN init SEMICOLON cond SEMICOLON iter RPAREN SEMICOLON { printf("\nValid for loop Syntax\n"); }
    ;

init: ID ASSIGN NUM
    | ID ASSIGN ID
    | /* empty */
    ;

cond: ID RELOP NUM
    | ID RELOP ID
    | /* empty */
    ;

iter: ID INC_DEC
    | INC_DEC ID
    | ID ASSIGN ID '+' NUM
    | /* empty */
    ;

block: '{' body '}'
     | stmt_body
     ;

body: stmt_body body
    | /* empty */
    ;

stmt_body: ID ASSIGN NUM SEMICOLON
         | ID ASSIGN ID SEMICOLON
         | ID INC_DEC SEMICOLON
         ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "\nInvalid for loop Syntax: %s\n", s);
}

int main() {
    printf("Enter a C 'for' loop statement:\n");
    yyparse();
    return 0;
}
