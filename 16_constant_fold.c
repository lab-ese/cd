/*
Implement constant folding and constant propagation optimization on input quadruples.

Requirements:
- Input a set of Quadruples
- Identify Constant Folding (e.g., t1 = 3 + 4 -> t1 = 7)
- Identify Constant Propagation (e.g., a=5; b=a -> b=5)
- Optimize input

Input: Fixed or user-input set of quadruples
Output: Optimized list

Include:
1. All compilation commands as inline comments at the top
2. Proper error handling
3. Command-line argument processing (if applicable)
4. Clear section comments for declaration, rules, and user code
5. Example usage in comments
*/

/*
 * CONSTANT FOLDING AND PROPAGATION
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Compile C Program
 *   Command: gcc 16_constant_fold.c -o const_opt
 * 
 * Step 2: Run
 *   Command: ./const_opt
 */

#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <ctype.h>

struct Quadruple {
    char op[5];
    char arg1[10];
    char arg2[10];
    char res[10];
} q[10];

int n; // Number of quadruples

int is_digit(char *str) {
    for(int i=0; str[i]; i++) {
        if(!isdigit(str[i])) return 0;
    }
    return 1;
}

void constant_folding() {
    for(int i=0; i<n; i++) {
        // If operation is arithmetic and operands are numbers
        if(is_digit(q[i].arg1) && is_digit(q[i].arg2)) {
            int val1 = atoi(q[i].arg1);
            int val2 = atoi(q[i].arg2);
            int res_val = 0;
            
            if(strcmp(q[i].op, "+") == 0) res_val = val1 + val2;
            else if(strcmp(q[i].op, "-") == 0) res_val = val1 - val2;
            else if(strcmp(q[i].op, "*") == 0) res_val = val1 * val2;
            else if(strcmp(q[i].op, "/") == 0) res_val = val1 / val2;
            else continue; // Not an optimizable op
            
            // Replace with assignment
            printf("Constant Folding: %s %s %s became %d for %s\n", q[i].arg1, q[i].op, q[i].arg2, res_val, q[i].res);
            strcpy(q[i].op, "=");
            sprintf(q[i].arg1, "%d", res_val);
            strcpy(q[i].arg2, "-");
        }
    }
}

// Simple propagation for subsequent uses
void constant_propagation() {
    for(int i=0; i<n; i++) {
        if(strcmp(q[i].op, "=") == 0 && is_digit(q[i].arg1)) {
            // Found a constant assignment: res = CONST
            char *var = q[i].res;
            char *val = q[i].arg1;
            
            // Propagate to subsequent instructions
            for(int j=i+1; j<n; j++) {
                if(strcmp(q[j].arg1, var) == 0) {
                     printf("Constant Propagation: Replacing %s with %s in instruction %d arg1\n", var, val, j+1);
                     strcpy(q[j].arg1, val);
                }
                if(strcmp(q[j].arg2, var) == 0) {
                     printf("Constant Propagation: Replacing %s with %s in instruction %d arg2\n", var, val, j+1);
                     strcpy(q[j].arg2, val);
                }
            }
        }
    }
}

int main() {
    printf("Enter number of quadruples: ");
    scanf("%d", &n);
    
    printf("Enter Quadruples (op arg1 arg2 res) [Use '-' for empty arg]:\n");
    for(int i=0; i<n; i++) {
        scanf("%s %s %s %s", q[i].op, q[i].arg1, q[i].arg2, q[i].res);
    }
    
    printf("\nInput:\n");
     for(int i=0; i<n; i++) {
        printf("%s %s %s %s\n", q[i].op, q[i].arg1, q[i].arg2, q[i].res);
    }
    
    constant_folding();
    constant_propagation();
    
    printf("\nOptimized Quadruples:\n");
    for(int i=0; i<n; i++) {
        printf("%s %s %s %s\n", q[i].op, q[i].arg1, q[i].arg2, q[i].res);
    }
    
    /* 
     * EXAMPLE SESSION:
     * Enter number of quadruples: 2
     * Enter:
     * + 2 3 t1
     * * t1 5 t2
     * 
     * Output should fold t1=5, then propagate t1 to next line making it * 5 5 t2
     */

    return 0;
}
