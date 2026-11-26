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

-module('NullUtil').
-allbinary_package('org.allbinary.logic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'NullUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NULL_OBJECT'}, 'Any':new()),
    erlang:put({This, 'NULL_CLASS'}, erlang:get({erlang:get({This, 'NULL_OBJECT'}), '$class'})),
    erlang:put({This, 'NULL_OBJECT_ARRAY'}, array:new(0, {default, undefined})),
    erlang:put({This, 'NULL_CHAR_ARRAY'}, array:new(0, {default, 0})),
    erlang:put({This, 'NULL_BYTE_ARRAY'}, array:new(0, {default, 0})),
    erlang:put({This, 'NULL_SHORT_ARRAY_ARRAY'}, array:new(0, {default, array:new(0, {default, 0})})),
    erlang:put({This, 'NULL_INT_ARRAY'}, array:new(0, {default, 0})),
    erlang:put({This, 'NULL_INT_ARRAY_ARRAY'}, array:new(0, {default, array:new(0, {default, 0})})),
    erlang:put({This, 'NULL_INT_ARRAY_ARRAY_ARRAY'}, array:new(0, {default, array:new(0, {default, array:new(0, {default, 0})})})),
    erlang:put({This, 'NULL_FLOAT_ARRAY'}, array:new(0, {default, 0.0})),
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
        erlang:get(allbinary_java:static_key('NullUtil', instance)).

