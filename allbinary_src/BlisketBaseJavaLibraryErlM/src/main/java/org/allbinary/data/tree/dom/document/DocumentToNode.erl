%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.data.tree.dom.document
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.regex.replace.Replace

-module('DocumentToNode').
-allbinary_package('org.allbinary.data.tree.dom.document').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, 'XMLROOT'}, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"),
    put({?MODULE, 'XMLROOTSTART'}, "<?xml"),
    put({?MODULE, 'XMLROOTEND'}, "?>"),
    put({?MODULE, 'XMLJSPROOTSTART'}, "<jsp:root"),
    put({?MODULE, 'XMLEND'}, ">"),
    put({?MODULE, 'XMLJSPROOTENDSTART'}, "</jsp:root"),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
convertDocumentToNodeString(DocumentString) when (is_list(DocumentString) orelse DocumentString =:= undefined) ->
        put({local, documentString}, DocumentString),
        put({local, documentString}, 'DocumentToNode':remove(get({local, documentString}), get(allbinary_java:static_key('DocumentToNode', 'XMLJSPROOTSTART')), get(allbinary_java:static_key('DocumentToNode', 'XMLEND')))),
        put({local, documentString}, 'DocumentToNode':remove(get({local, documentString}), get(allbinary_java:static_key('DocumentToNode', 'XMLJSPROOTENDSTART')), get(allbinary_java:static_key('DocumentToNode', 'XMLEND')))),
        ReplaceXmlRoot = 'Replace':new(get(allbinary_java:static_key('DocumentToNode', 'XMLROOT')), get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        (get({ReplaceXmlRoot, '$class'})):all(ReplaceXmlRoot, get({local, documentString})).

removeXmlDefinitionFromDocumentString(DocumentString) when (is_list(DocumentString) orelse DocumentString =:= undefined) ->
        'DocumentToNode':remove(DocumentString, get(allbinary_java:static_key('DocumentToNode', 'XMLROOTSTART')), get(allbinary_java:static_key('DocumentToNode', 'XMLROOTEND'))).

remove(DocumentString, Start, End) when (is_list(DocumentString) orelse DocumentString =:= undefined), (is_list(Start) orelse Start =:= undefined), (is_list(End) orelse End =:= undefined) ->
        try
        put({local, startIndex}, 0),
        (fun Loop() -> case ((begin put({local, startIndex}, allbinary_java:index_of(DocumentString, Start)), get({local, startIndex}) end) =/= (-1)) of true ->
            case (get({local, startIndex}) >= 0) of
                true ->
                EndIndex = (get({DocumentString, '$class'})):indexOf(DocumentString, End, get({local, startIndex})),
                case (EndIndex >= 0) of
                    true ->
                    StartString = string:slice(DocumentString, 0, (get({local, startIndex})) - (0)),
                    ResultString = string:slice(DocumentString, (EndIndex + 1)),
                    throw({'$return', allbinary_java:string_concat([StartString, ResultString])});
                    false -> ok
                end;
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        DocumentString
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

