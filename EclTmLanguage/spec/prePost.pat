###############################################
# FILE: listItems.pat
# SUBJ: comment
# AUTH: David de Hilster
# CREATED: 07/Nov/19 17:06:47
# MODIFIED:
###############################################

@PATH _ROOT _keyValue _match _value

@POST
X2.pre = N2.$text;
X2.post = N4.$text;
"preposts.txt" << X2.$text << "\n";
"preposts.txt" << N2.$text << " ==== " << N4.$text << "\n";
group(2,2,"_pre");
group(4,4,"_post");
	
@RULES
_xNIL <-
    _xSTART					### (1)
    _xWILD [fail=(_list)]	### (2)
    _list [trig]			### (3)
    _xWILD [plus]			### (4)
    _xEND					### (5)
    @@
