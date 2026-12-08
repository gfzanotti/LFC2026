lexer grammar SimpleJava;

@lexer::header{
	// il mio package
	package myCompilerPackage; 	
}
@lexer::members{
	// add something here if useful
}

/* ***********************************************
			Tokens defintion part starts here
************************************************** */ 
fragment
DIGIT 		: '0'..'9';
fragment
LETTER 		: 'a'..'z'|'A'..'Z';

EQ 		: '=';
COMP 	: '==';
NEQ 	: '!=';
LT 		: '<';
GT 		: '>';
LTE 	: '<=';
GTE 	: '>=';
MOD 	: '%';
ADD 	: '+';
SUB 	: '-';
MUL 	: '*';
DIV 	: '/';
AADD 	: '++';
SSUB 	: '--';
EXP 	: '^';
B_OR 	: '||';
B_AND : '&&';

AT 		: '@';
SC 		: ';';
CL		: ':';
DOT 	: '.';
COMMA : ',';
LP 		: '(';
RP		: ')';
LBR 	: '{';
RBR 	: '}';
LB 		: '[';
RB 		: ']';



ABSTRACT			:	'abstract';
ASSERT				:	'assert';
BOOLEAN_TYPE	:	'boolean';
BREAK					:	'break';
BYTE					:	'byte';
CASE					:	'case';
CATCH					:	'catch';
CHAR_TYPE			:	'char';
CLASS					:	'class';
CONTINUE			:	'continue';
CONST					:	'const';
DEFAULT				:	'default';
DO						:	'do';
DOUBLE_TYPE		:	'double';
ELSE					:	'else';
ENUM					:	'enum';
EXPORTS				:	'exports';
EXTENDS				:	'extends';
FALSE					:	'false';
FINAL					:	'final';
FINALLY				:	'finally';
FLOAT_TYPE		:	'float';
FOR						:	'for';
GOTO					:	'goto';
IF						:	'if';
IMPLEMENTS		:	'implements';
IMPORT				:	'import';
INSTANCEOF		:	'instanceof';
INT_TYPE			:	'int';
INTERFACE			:	'interface';
LONG_TYPE			:	'long';
MODULE				:	'module';
NATIVE				:	'native';
NEW						:	'new';
NULL					: 'null';
PACKAGE				:	'package';
PRIVATE				:	'private';
PROTECTED			:	'protected';
PUBLIC				:	'public';
REQUIRES			:	'requires';
RETURN				:	'return';
SHORT_TYPE		:	'short';
STATIC				:	'static';
STRICTFP			:	'strictfp';
STRING_TYPE		:	'String';				
SUPER					:	'super';
SWITCH				:	'switch';
SYNCHRONIZED	:	'synchronized';
THIS					:	'this';
THROW					:	'throw';
THROWS				:	'throws';
TRANSIENT			:	'transient';
TRUE 					: 'true';
TRY						:	'try';
VAR						:	'var';
VOID					:	'void';
VOLATILE			:	'volatile';
WHILE					:	'while';


ID  :	(LETTER|'_') (LETTER|DIGIT|'_')*
    ;


INT :	DIGIT+
    ;

FLOAT
    :   DIGIT+ '.' DIGIT* EXPONENT?
    |   '.' DIGIT+ EXPONENT?
    |   DIGIT+ EXPONENT
    ;

COMMENT
    :   '//' ~('\n'|'\r')* '\r'? '\n' {$channel=HIDDEN;}
    |   '/*' ( options {greedy=false;} : . )* '*/' {$channel=HIDDEN;}
    ;

WS  :   ( ' '
        | '\t'
        | '\r'
        | '\n'
        ) {$channel=HIDDEN;}
    ;

STRING
    :  '"' ( ESC_SEQ | ~('\\'|'"') )* '"'
    ;

CHAR:  '\'' ( ESC_SEQ | ~('\''|'\\') ) '\''
    ;


fragment
EXPONENT 	: ('e'|'E') ('+'|'-')? DIGIT+ ;

fragment
HEX_DIGIT : (DIGIT|'a'..'f'|'A'..'F') ;

fragment
ESC_SEQ
    :   '\\' ('b'|'t'|'n'|'f'|'r'|'\"'|'\''|'\\')
    |   UNICODE_ESC
    |   OCTAL_ESC
    ;

fragment
OCTAL_ESC
    :   '\\' ('0'..'3') ('0'..'7') ('0'..'7')
    |   '\\' ('0'..'7') ('0'..'7')
    |   '\\' ('0'..'7')
    ;

fragment
UNICODE_ESC
    :   '\\' 'u' HEX_DIGIT HEX_DIGIT HEX_DIGIT HEX_DIGIT
    ;


/* GESTIONE DEGLI ERRORI LESSICALI */
ERROR_TOKEN 
	: 
		.   {	$channel = HIDDEN;	}
	;