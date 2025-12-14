/*
Implement common sub-expression elimination optimization on input quadruples.

Requirements:
- Input a set of Quadruples (Operator, Arg1, Arg2, Result)
- Identify common sub-expressions
- Optimize by eliminating redundant calculations
- Output optimized quadruples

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
 * COMMON SUB-EXPRESSION ELIMINATION
 * 
 * HOW TO COMPILE AND RUN:
 * 
 * Step 1: Compile C Program
 *   Command: gcc 15_common_subexpr.c -o cse_opt
 * 
 * Step 2: Run
 *   Command: ./cse_opt
 */

#include <stdio.h>
#include <string.h>

struct Quadruple {
    char op[5];
    char arg1[10];
    char arg2[10];
    char res[10];
} q[10], opt[10];

int n; // Number of quadruples

void eliminate() {
    int i, j, k;
    int opt_count = 0;
    
    for (i = 0; i < n; i++) {
        int found = 0;
        // Check if this expression was already computed
        for (j = 0; j < i; j++) {
            if (strcmp(q[i].op, q[j].op) == 0 &&
                strcmp(q[i].arg1, q[j].arg1) == 0 &&
                strcmp(q[i].arg2, q[j].arg2) == 0) {
                
                // Found common subexpression
                printf("Common Subexpression found: %s = %s %s %s is same as %s\n", 
                       q[i].res, q[i].arg1, q[i].op, q[i].arg2, q[j].res);
                
                // Replace usage of current result with previous result
                // This is a simplified replacement for the purpose of the lab using hardcoded example logic
                // In a real compiler, we would update symbol table or subsequent usages
                
                strcpy(q[i].op, "=");
                strcpy(q[i].arg1, q[j].res);
                strcpy(q[i].arg2, "");
                found = 1;
                break;
            }
        }
    }
}

int main() {
    // Example Input:
    // t1 = a + b
    // t2 = a + b
    // t3 = c * d
    
    printf("Enter number of quadruples: ");
    scanf("%d", &n);
    
    printf("Enter Quadruples (op arg1 arg2 res):\n");
    for(int i=0; i<n; i++) {
        scanf("%s %s %s %s", q[i].op, q[i].arg1, q[i].arg2, q[i].res);
    }
    
    printf("\nInput Quadruples:\n");
    printf("OP\tARG1\tARG2\tRES\n");
    for(int i=0; i<n; i++) {
        printf("%s\t%s\t%s\t%s\n", q[i].op, q[i].arg1, q[i].arg2, q[i].res);
    }
    
    eliminate();
    
    printf("\nOptimized Quadruples:\n");
    printf("OP\tARG1\tARG2\tRES\n");
    for(int i=0; i<n; i++) {
        printf("%s\t%s\t%s\t%s\n", q[i].op, q[i].arg1, q[i].arg2, q[i].res);
    }
    
    /* 
     * EXAMPLE SESSION:
     * Enter number of quadruples: 2
     * Enter Quadruples:
     * + a b t1
     * + a b t2
     * 
     * Output should show t2 = t1
     */

    return 0;
}
