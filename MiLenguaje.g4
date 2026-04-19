grammar MiLenguaje;

// Regla principal: el punto de entrada
programa   : (sentencia)* ;

// Definimos qué es una sentencia
sentencia  : ifStatement 
           | asignacion 
           ;

// Estructura del IF: if ( condición ) { bloque }
ifStatement : IF LPAREN condicion RPAREN bloque ;

condicion   : ID ; 

bloque      : LBRACE (sentencia)* RBRACE ;

asignacion  : ID '=' ID ';' ; 

/* --- TOKENS DEL LEXER (Lo que reconoce el escáner) --- */

IF      : 'if' ;
LPAREN  : '(' ;
RPAREN  : ')' ;
LBRACE  : '{' ;
RBRACE  : '}' ;

// ID: Debe empezar con letra, puede seguir con letras o números
ID      : [a-zA-Z]+ [a-zA-Z0-9]* ;

// COMMENT: Ignora todo lo que empiece con // hasta el fin de línea
COMMENT : '//' ~[\r\n]* -> skip ;

// WS: Ignora espacios y saltos de línea para que no estorben
WS      : [ \t\r\n]+ -> skip ;