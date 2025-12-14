/*
Write a YACC specification to check the syntax of SELECT statement SQL. Implement any one error detection.

Requirements:
- Define Grammar for SQL SELECT
- Support: SELECT [columns] FROM [table] WHERE [condition]
- Error detection

Input: SQL SELECT query
Output: Valid or Invalid

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * YACC SPECIFICATION FOR SQL SELECT
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Generate YACC C code
 *   Command: yacc -d 11_sql_select.y
 * 
 * Step 2: Generate LEX C code
 *   Command: lex 11_sql_select.l
 * 
 * Step 3: Compile
 *   Command: gcc lex.yy.c y.tab.c -o sql_parser -ll
 * 
 * Step 4: Run
 *   Command: ./sql_parser
 * 
 * EXAMPLE:
 *   $ ./sql_parser
 *   SELECT * FROM users
 *   Valid SELECT Statement
 */

%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token SELECT FROM WHERE AND OR STAR COMMA RELOP ID NUM STR

%%

query: SELECT column_list FROM table_list opt_where { printf("\nValid SELECT Statement\n"); }
     ;

column_list: STAR
           | column_items
           ;

column_items: ID
            | ID COMMA column_items
            ;

table_list: ID
          | ID COMMA table_list
          ;

opt_where: WHERE condition
         | /* empty */
         ;

condition: expr
         | expr AND condition
         | expr OR condition
         ;

expr: ID RELOP val
    | ID RELOP ID
    ;

val: NUM
   | STR
   ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "\nInvalid SELECT Statement: %s\n", s);
}

int main() {
    printf("Enter SQL SELECT statement:\n");
    yyparse();
    return 0;
}
