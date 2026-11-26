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
% package org.allbinary.game.input
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('Input').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, id, 0),
    erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(Id, Name) when is_integer(Id), (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Name),
    This.

'$init'(This, Id, Name) when is_integer(Id), (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setId(This, Id),
        (erlang:get({This, '$class'})):setName(This, Name).

getId(This) ->
        erlang:get({This, id}).

setId(This, Key) when is_integer(Key) ->
        erlang:put({This, id}, Key).

getName(This) ->
        erlang:get({This, name}).

setName(This, KeyName) when (is_list(KeyName) orelse KeyName =:= undefined) ->
        erlang:put({This, name}, KeyName).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Name: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Id: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getId(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

