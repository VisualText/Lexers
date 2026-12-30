###############################################
# FILE: listItems.pat
# SUBJ: comment
# AUTH: David de Hilster
# CREATED: 07/Nov/19 17:06:47
# MODIFIED:
###############################################

@PATH _ROOT _keyValue _match _value _list

@POST
if (X2.list)
	L.list = X2.list;
else
	L.list = G.lists;
L.list = makeconcept(L.list,N1.$text);
if (!X2.list) X2.list = L.list;

@RULES
_xNIL <-
    _xWILD [group="_listItem" plus fails=(\| \) \()] ### (2)	### (2)
    _xWILD [fails=(\| \) \()]	### (3)
    @@
