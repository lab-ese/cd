@echo off
setlocal
echo ========================================
echo RUNNING COMPILER DESIGN LAB TESTS
echo ========================================

:: Clean up previous run artifacts
if exist lex.yy.c del lex.yy.c
if exist y.tab.c del y.tab.c
if exist y.tab.h del y.tab.h
if exist *.exe del *.exe

echo.
echo [TEST 01] C Subset Lexer
win_flex ..\01_c_subset.l
if exist lex.yy.c (
    gcc lex.yy.c -o test01.exe
    if exist test01.exe (
        test01.exe 01_input.c
    ) else (
        echo Compilation Failed: gcc failed
    )
    del lex.yy.c
) else (
    echo Flex Failed
)

echo.
echo [TEST 02] Format Validator
win_flex ..\02_validate_format.l
if exist lex.yy.c (
    gcc lex.yy.c -o test02.exe
    if exist test02.exe (
        type 02_input.txt | test02.exe
    ) else (
        echo Compilation Failed: gcc failed
    )
    del lex.yy.c
) else (
    echo Flex Failed
)

echo.
echo [TEST 03] English Subset
win_flex ..\03_english_subset.l
if exist lex.yy.c (
    gcc lex.yy.c -o test03.exe
    if exist test03.exe (
        test03.exe 03_input.txt
    ) else (
        echo Compilation Failed: gcc failed
    )
    del lex.yy.c
) else (
    echo Flex Failed
)

echo.
echo [TEST 04] Word Count
win_flex ..\04_word_count.l
if exist lex.yy.c (
    gcc lex.yy.c -o test04.exe
    if exist test04.exe (
        test04.exe 04_input.txt
    ) else (
        echo Compilation Failed: gcc failed
    )
    del lex.yy.c
) else (
    echo Flex Failed
)

echo.
echo [TEST 05] C For Loop Syntax
win_bison -d -y ..\05_c_for_loop.y
win_flex ..\05_c_for_loop.l
if exist y.tab.c (
    gcc lex.yy.c y.tab.c -o test05.exe
    if exist test05.exe (
        type 05_input.txt | test05.exe
    ) else (
        echo Compilation Failed
    )
    del y.tab.c y.tab.h lex.yy.c
) else (
    echo YACC Failed
)

echo.
echo [TEST 06] Comments Remover
win_flex ..\06_comments.l
if exist lex.yy.c (
    gcc lex.yy.c -o test06.exe
    if exist test06.exe (
        test06.exe 06_input.c 06_output.c
        echo Output written to 06_output.c:
        type 06_output.c
    ) else (
        echo Compilation Failed: gcc failed
    )
    del lex.yy.c
) else (
    echo Flex Failed
)

echo.
echo [TEST 07] Verbs/Nouns Counter
win_flex ..\07_verbs_nouns.l
if exist lex.yy.c (
    gcc lex.yy.c -o test07.exe
    if exist test07.exe (
        test07.exe 03_input.txt
    ) else (
        echo Compilation Failed: gcc failed
    )
    del lex.yy.c
) else (
    echo Flex Failed
)

echo.
echo [TEST 08] Vowel/Case Converter
win_flex ..\08_vowels_case.l
if exist lex.yy.c (
    gcc lex.yy.c -o test08.exe
    if exist test08.exe (
        test08.exe 08_input.txt 08_output.txt
        echo Output written to 08_output.txt:
        type 08_output.txt
    ) else (
        echo Compilation Failed: gcc failed
    )
    del lex.yy.c
) else (
    echo Flex Failed
)

echo.
echo [TEST 09] IO Replacer
win_flex ..\09_replace_io.l
if exist lex.yy.c (
    gcc lex.yy.c -o test09.exe
    if exist test09.exe (
        test09.exe 09_input.c 09_output.c
        echo Output written to 09_output.c:
        type 09_output.c
    ) else (
        echo Compilation Failed: gcc failed
    )
    del lex.yy.c
) else (
    echo Flex Failed
)

echo.
echo [TEST 10] Python Subset
win_flex ..\10_python_subset.l
if exist lex.yy.c (
    gcc lex.yy.c -o test10.exe
    if exist test10.exe (
        test10.exe 10_input.py
    ) else (
        echo Compilation Failed: gcc failed
    )
    del lex.yy.c
) else (
    echo Flex Failed
)

echo.
echo [TEST 11] SQL SELECT Syntax
win_bison -d -y ..\11_sql_select.y
win_flex ..\11_sql_select.l
if exist y.tab.c (
    gcc lex.yy.c y.tab.c -o test11.exe
    if exist test11.exe (
        type 11_input.txt | test11.exe
    ) else (
        echo Compilation Failed
    )
    del y.tab.c y.tab.h lex.yy.c
) else (
    echo YACC Failed
)

echo.
echo [TEST 12] SQL Subset Lexer
win_flex ..\12_sql_subset.l
if exist lex.yy.c (
    gcc lex.yy.c -o test12.exe
    if exist test12.exe (
        test12.exe 12_input.sql
    ) else (
        echo Compilation Failed: gcc failed
    )
    del lex.yy.c
) else (
    echo Flex Failed
)

echo.
echo [TEST 13] Expression Parser
win_bison -d -y ..\13_calc_expr.y
win_flex ..\13_calc_expr.l
if exist y.tab.c (
    gcc lex.yy.c y.tab.c -o test13.exe
    if exist test13.exe (
        test13.exe < 13_input.txt
    ) else (
        echo Compilation Failed
    )
    del y.tab.c y.tab.h lex.yy.c
) else (
    echo YACC Failed
)

echo.
echo [TEST 14] C While Loop Syntax
win_bison -d -y ..\14_c_while_loop.y
win_flex ..\14_c_while_loop.l
if exist y.tab.c (
    gcc lex.yy.c y.tab.c -o test14.exe
    if exist test14.exe (
        type 14_input.txt | test14.exe
    ) else (
        echo Compilation Failed
    )
    del y.tab.c y.tab.h lex.yy.c
) else (
    echo YACC Failed
)

echo.
echo [TEST 15] Common Sub-expression Elimination
gcc ..\15_common_subexpr.c -o test15.exe
if exist test15.exe (
    test15.exe < 15_input.txt
) else (
    echo Compilation Failed
)

echo.
echo [TEST 16] Constant Folding
gcc ..\16_constant_fold.c -o test16.exe
if exist test16.exe (
    test16.exe < 16_input.txt
) else (
    echo Compilation Failed
)

echo.
echo ========================================
echo DONE
echo ========================================
