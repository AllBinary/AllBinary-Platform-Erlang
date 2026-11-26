% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.data.tree.dom

-module('URIResolverStrings').
-allbinary_package('org.allbinary.data.tree.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'URIResolverStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'IMPORT_URL'}, "/{import url}"),
    erlang:put({This, 'ATTEMPT'}, "attempt to use xsl:import: href="),
    erlang:put({This, 'BASE'}, "\nBase= "),
    erlang:put({This, 'NEW_PATH'}, "\nNew path= "),
    erlang:put({This, 'NOTE'}, "\nNote: "),
    erlang:put({This, 'URL_GLOBAL'}, " is a urlglobal"),
    erlang:put({This, 'REQUIRED_EXTENSION'}, "\nRequired Extension: "),
    erlang:put({This, 'RESOLVE'}, "resolve"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('URIResolverStrings', instance)).

