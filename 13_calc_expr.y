/*
Implement parser for an expression grammar using YACC and LEX.

Requirements:
- Define Grammar for arithmetic expressions (E -> E+E | E-E | E*E | E/E | (E) | num)
- Handle Precedence and Associativity
- Evaluate the expression

Input: Arithmetic expression (e.g., 3+4*5)
Output: Result of evaluation

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * EXPRESSION PARSER
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate YACC C code
 *   Command: bison -d 13_calc_expr.y
 * 
 * Step 2: Generate LEX C code
 *   Command: flex 13_calc_expr.l
 * 
 * Step 3: Compile
 *   Command: gcc lex.yy.c 13_calc_expr.tab.c
 * 
 * Step 4: Run
 *   Command: ./a.exe
 *   (Enter expression like 3+5*2)
 */

%{
#include <stdio.h>
int yylex();
void yyerror(char *);
%}

%token INT
%left '+' '-'
%left '*' '/'

%%

program:
    program expr '\n' { printf("Result: %d\n", $2); }
    |
    ;

expr:
    INT          { $$ = $1; }
    | expr '+' expr { $$ = $1 + $3; }
    | expr '-' expr { $$ = $1 - $3; }
    | expr '*' expr { $$ = $1 * $3; }
    | expr '/' expr { 
        if($3 == 0) {
            yyerror("Divide by zero");
            $$ = 0;
        } else {
            $$ = $1 / $3; 
        }
    }
    | '(' expr ')' { $$ = $2; }
    ;

%%

void yyerror(char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main(void) {
    printf("Enter arithmetic expressions (Ctrl+D to exit):\n");
    yyparse();
    return 0;
}
