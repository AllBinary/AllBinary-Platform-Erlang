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
% package org.allbinary.logic
% import jsinterop.annotations.JsType
% import jsinterop.annotations.JsProperty
% import jsinterop.annotations.JsMethod
% import org.allbinary.util.ABHashMap
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.ABStack
% import org.allbinary.util.ABVector

-module('StdUtil').
-allbinary_package('org.allbinary.logic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'StdUtil':new()),
    ok.

init_fields(This) ->
    put({This, 'EMPTY_VECTOR'}, (get({This, '$class'})):createVector(This)),
    put({This, 'NULL_TABLE'}, (get({This, '$class'})):createHashtable(This)),
    put({This, 'NULL_MAP'}, (get({This, '$class'})):createHashMap(This)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('StdUtil', instance)).

createStack(This) ->
        'ABStack':new().

createVector(This) ->
        'ABVector':new().

createHashtable(This) ->
        'ABHashtable':new().

createHashMap(This) ->
        'ABHashMap':new().

