@echo off
setlocal
echo ========================================
echo RUNNING YACC TESTS ONLY
echo ========================================

:: Clean up
if exist y.tab.c del y.tab.c
if exist y.tab.h del y.tab.h
if exist lex.yy.c del lex.yy.c
if exist *.exe del *.exe

echo.
echo [TEST 05] C For Loop Syntax
win_bison -d -y ..\05_c_for_loop.y
win_flex ..\05_c_for_loop.l
if exist y.tab.c (
    gcc lex.yy.c y.tab.c -o test05.exe
    if exist test05.exe (
        type 05_input.txt | test05.exe
        echo.
    ) else (
        echo Compilation Failed
    )
    del y.tab.c y.tab.h lex.yy.c
) else (
    echo YACC Failed
)

echo.
echo [TEST 11] SQL SELECT Syntax
win_bison -d -y ..\11_sql_select.y
win_flex ..\11_sql_select.l
if exist y.tab.c (
    gcc lex.yy.c y.tab.c -o test11.exe
    if exist test11.exe (
        type 11_input.txt | test11.exe
        echo.
    ) else (
        echo Compilation Failed
    )
    del y.tab.c y.tab.h lex.yy.c
) else (
    echo YACC Failed
)

echo.
echo [TEST 13] Expression Parser
win_bison -d -y ..\13_calc_expr.y
win_flex ..\13_calc_expr.l
if exist y.tab.c (
    gcc lex.yy.c y.tab.c -o test13.exe
    if exist test13.exe (
        test13.exe < 13_input.txt
        echo.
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
        echo.
    ) else (
        echo Compilation Failed
    )
    del y.tab.c y.tab.h lex.yy.c
) else (
    echo YACC Failed
)

echo.
echo ========================================
echo DONE
echo ========================================
