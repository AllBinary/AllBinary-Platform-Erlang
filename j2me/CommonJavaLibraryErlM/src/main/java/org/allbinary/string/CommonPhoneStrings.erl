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
% package org.allbinary.string
% import jsinterop.annotations.JsType

-module('CommonPhoneStrings').
-allbinary_package('org.allbinary.string').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CommonPhoneStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'UP'}, "UP"),
    erlang:put({This, 'DOWN'}, "DOWN"),
    erlang:put({This, 'LEFT'}, "LEFT"),
    erlang:put({This, 'RIGHT'}, "RIGHT"),
    erlang:put({This, 'ZERO'}, "0"),
    erlang:put({This, 'ONE'}, "1"),
    erlang:put({This, 'TWO'}, "2"),
    erlang:put({This, 'THREE'}, "3"),
    erlang:put({This, 'FOUR'}, "4"),
    erlang:put({This, 'FIVE'}, "5"),
    erlang:put({This, 'SIX'}, "6"),
    erlang:put({This, 'SEVEN'}, "7"),
    erlang:put({This, 'EIGHT'}, "8"),
    erlang:put({This, 'NINE'}, "9"),
    erlang:put({This, 'POUND'}, "#"),
    erlang:put({This, 'STAR'}, "*"),
    erlang:put({This, 'FIRE'}, "FIRE"),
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
        erlang:get(allbinary_java:static_key('CommonPhoneStrings', instance)).

