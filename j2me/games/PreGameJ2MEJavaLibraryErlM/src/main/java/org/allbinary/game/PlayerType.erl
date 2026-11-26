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
% package org.allbinary.game
% import org.allbinary.logic.string.StringUtil

-module('PlayerType').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, id, 0),
    erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(Name, Value) when (is_list(Name) orelse Name =:= undefined), is_integer(Value) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Value),
    This.

'$init'(This, Name, Value) when (is_list(Name) orelse Name =:= undefined), is_integer(Value) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, id}, Value).

getId(This) ->
        erlang:get({This, id}).

getName(This) ->
        erlang:get({This, name}).

toString(This) ->
        (erlang:get({This, '$class'})):getName(This).

