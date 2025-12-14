/*
YACC specification to check the syntax of while statement of C language with Error Detection.

Requirements:
- Define Grammar for 'while' loop
- Support: while(condition) { statements }
- Error detection

Input: C while loop
Output: Valid or Invalid

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * YACC SPECIFICATION FOR C WHILE LOOP
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate YACC C code
 *   Command: yacc -d 14_c_while_loop.y
 * 
 * Step 2: Generate LEX C code
 *   Command: lex 14_c_while_loop.l
 * 
 * Step 3: Compile
 *   Command: gcc lex.yy.c y.tab.c -o while_parser -ll
 * 
 * Step 4: Run
 *   Command: ./while_parser
 *   (Enter while loop)
 * 
 * EXAMPLE:
 *   $ ./while_parser
 *   while(i<10) { i=i+1; }
 *   Valid while loop Syntax
 */

%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token WHILE LPAREN RPAREN SEMICOLON LBRACE RBRACE RELOP ID NUM

%%

stmt: WHILE LPAREN condition RPAREN block { printf("\nValid while loop Syntax\n"); }
    | WHILE LPAREN condition RPAREN SEMICOLON { printf("\nValid while loop Syntax\n"); }
    ;

condition: ID RELOP NUM
         | ID RELOP ID
         | NUM RELOP NUM
         ;

block: LBRACE stmts RBRACE
     | one_stmt
     ;

stmts: one_stmt stmts
     | /* empty */
     ;

one_stmt: ID '=' ID '+' NUM SEMICOLON
        | ID '=' ID '-' NUM SEMICOLON
        | ID '=' NUM SEMICOLON
        ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "\nInvalid while loop Syntax: %s\n", s);
}

int main() {
    printf("Enter a C 'while' loop statement:\n");
    yyparse();
    return 0;
}
