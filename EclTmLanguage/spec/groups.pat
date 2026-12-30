###############################################
# FILE: groups.pat
# SUBJ: comment
# AUTH: David de Hilster
# CREATED: 07/Nov/19 14:19:06
# MODIFIED:
###############################################

@NODES _ROOT

@CHECK
if (N1.level != N3.level) fail();
@POST
S.key = N1.$text;
single();

@RULES
_keyGroup <-
    _key [s]											### (1)
    \[ [s lookahead]									### (2)
    _xWILD [plus match=(_value _group _keyGroup _keyValue \,)]	### (3)
    \] [s]												### (4)
    @@
	
@CHECK
if (N1.level != N3.level) fail();
@POST
S.key = N1.text;
single();
	
@RULES
_keyGroup <-
    _key [s]													### (1)
    \{ [s lookahead]											### (2)
    _xWILD [plus match=(_value _group _keyGroup _keyValue \,)]	### (3)
    \} [s]														### (4)
    @@

@CHECK
if (N2.level != N4.level) fail();
@POST
singler(2,4);

@RULES
_group <-
    _xWILD [one matches=(\[ \{ \,)]			### (1)
    \{ [s lookahead]						### (2)
    _xWILD [plus match=(_value _group _keyGroup _keyValue \,)]	### (3)
    \} [s]									### (4)
    @@
	
@CHECK
if (N2.level != N4.level) fail();
@POST
singler(2,4);

@RULES
_group <-
    _xWILD [one matches=(\[ \{ \,)]								### (1)
    \[ [s lookahead]											### (2)
    _xWILD [plus match=(_value _group _keyGroup _keyValue \,)]	### (3)
    \] [s]														### (4)
    @@