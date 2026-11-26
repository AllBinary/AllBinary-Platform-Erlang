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

-module('GameMode').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NONE'}, 'GameMode':new(erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}))),
    erlang:put({?MODULE, 'SERVER'}, 'GameMode':new("Server")),
    erlang:put({?MODULE, 'CLIENT'}, 'GameMode':new("Client")),
    ok.

init_fields(This) ->
    erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

getName(This) ->
        erlang:get({This, name}).

toString(This) ->
        (erlang:get({This, '$class'})):getName(This).

