%{
open Ast
%}

%token <int> INT
%token <float> FLOAT
%token <string> ID
%token TRUE
%token FALSE
%token LEQ
%token GEQ
%token TIMES
%token TIMES_F
%token DIVIDE
%token DIVIDE_F
%token PLUS
%token PLUS_F
%token MINUS
%token MINUS_F
%token LPAREN
%token RPAREN
%token LET
%token EQUALS
%token IN
%token IF
%token THEN
%token ELSE
%token COLON
%token INT_TYPE
%token FLOAT_TYPE
%token BOOL_TYPE
%token EOF

%nonassoc IN
%nonassoc ELSE
%left LEQ
%left GEQ
%left PLUS
%left PLUS_F
%left MINUS
%left MINUS_F
%left DIVIDE
%left DIVIDE_F
%left TIMES
%left TIMES_F



%start <Ast.expr> prog

%%

prog:
	| e = expr; EOF { e }
	;
	
expr:
        | i = INT { Int i }
        | f = FLOAT { Float f }
  	| x = ID { Var x }
  	| TRUE { Bool true }
  	| FALSE { Bool false }
        | e1 = expr; LEQ; e2 = expr { Binop (Leq, e1, e2) }
        | e1 = expr; GEQ; e2 = expr { Binop (Geq, e1, e2) }
        | e1 = expr; TIMES; e2 = expr { Binop (Mult, e1, e2) }
        | e1 = expr; TIMES_F; e2 = expr { Binop (Mult_f, e1, e2) }
        | e1 = expr; DIVIDE; e2 = expr { Binop (Divide, e1, e2) }
        | e1 = expr; DIVIDE_F; e2 = expr { Binop (Divide_f, e1, e2) }
        | e1 = expr; PLUS; e2 = expr { Binop (Add, e1, e2) }
        | e1 = expr; PLUS_F; e2 = expr { Binop (Add_f, e1, e2) }
        | e1 = expr; MINUS; e2 = expr { Binop (Minus, e1, e2) }
        | e1 = expr; MINUS_F; e2 = expr { Binop (Minus_f, e1, e2) }
  	| LET; x = ID; COLON; t = typ; EQUALS; e1 = expr; IN; e2 = expr 
		{ Let (x, t, e1, e2) }
  	| IF; e1 = expr; THEN; e2 = expr; ELSE; e3 = expr { If (e1, e2, e3) }
  	| LPAREN; e=expr; RPAREN {e}
	;

typ: 
        | INT_TYPE { TInt }
        | FLOAT_TYPE { TFloat }
	| BOOL_TYPE { TBool }
