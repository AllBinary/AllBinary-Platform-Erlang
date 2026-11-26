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
% package org.allbinary.logic.communication.http.request

-module('NameSpaceRequestParamData').
-allbinary_package('org.allbinary.logic.communication.http.request').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "NAMESPACE_REQUESTDATA_NAME"),
    erlang:put({?MODULE, 'VALUE'}, "INPUT_VALUE"),
    erlang:put({?MODULE, 'PROPERTIES'}, "_PROPERTIES_"),
    erlang:put({?MODULE, 'SEP'}, "_DOT_"),
    erlang:put({?MODULE, 'PROPERTIESSEPARATOR'}, "_PROPDOT_"),
    erlang:put({?MODULE, 'DOCUMENT'}, "NAMESPACE_REQUESTDATA_DOCUMENT"),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

