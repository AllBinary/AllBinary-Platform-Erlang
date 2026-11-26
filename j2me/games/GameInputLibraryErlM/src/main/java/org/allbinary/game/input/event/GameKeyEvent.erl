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
% package org.allbinary.game.input.event
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('GameKeyEvent').
-allbinary_package('org.allbinary.game.input.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NONE'}, 'GameKeyEvent':new(erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'}), (-1), (-1), (-1), (-1), false)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, sourceId, 0),
    allbinary_java:init_field(This, repeated, false),
    allbinary_java:init_field(This, key, 0),
    allbinary_java:init_field(This, gameActionKey, 0),
    allbinary_java:init_field(This, originalKey, 0),
    ok.


createEvent(AnyType, SourceId, Key) when is_integer(SourceId), is_integer(Key) ->
        'GameKeyEvent':new(AnyType, SourceId, 0, 0, Key, false);
createEvent(Argument1, Argument2, Argument3) ->
    'AllBinaryEventObject':createEvent(Argument1, Argument2, Argument3).

new(AnyType, SourceId, OriginalKey, GameActionKey, Key, Repeated) when is_integer(SourceId), is_integer(OriginalKey), is_integer(GameActionKey), is_integer(Key), is_boolean(Repeated) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType, SourceId, OriginalKey, GameActionKey, Key, Repeated),
    This.

'$init'(This, AnyType, SourceId, OriginalKey, GameActionKey, Key, Repeated) when is_integer(SourceId), is_integer(OriginalKey), is_integer(GameActionKey), is_integer(Key), is_boolean(Repeated) ->
        'AllBinaryEventObject':'$init'(This, AnyType),
        init_fields(This),
        erlang:put({This, sourceId}, SourceId),
        (erlang:get({This, '$class'})):setOriginalKey(This, OriginalKey),
        erlang:put({This, key}, Key),
        (erlang:get({This, '$class'})):setGameActionKey(This, GameActionKey),
        (erlang:get({This, '$class'})):setRepeatEvents(This, Repeated).

init(This, AnyType) ->
        (erlang:get({This, '$class'})):setSource(This, AnyType).

setRepeatEvents(This, Repeated) when is_boolean(Repeated) ->
        erlang:put({This, repeated}, Repeated);
setRepeatEvents(This, Argument1) ->
    'AllBinaryEventObject':setRepeatEvents(This, Argument1).

hasRepeatEvents(This) ->
        erlang:get({This, repeated}).

getKey(This) ->
        erlang:get({This, key}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nKey: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getKey(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getOriginalKey(This) ->
        erlang:get({This, originalKey}).

setOriginalKey(This, OriginalKey) when is_integer(OriginalKey) ->
        erlang:put({This, originalKey}, OriginalKey);
setOriginalKey(This, Argument1) ->
    'AllBinaryEventObject':setOriginalKey(This, Argument1).

getGameActionKey(This) ->
        erlang:get({This, gameActionKey}).

setGameActionKey(This, GameActionKey) when is_integer(GameActionKey) ->
        erlang:put({This, gameActionKey}, GameActionKey);
setGameActionKey(This, Argument1) ->
    'AllBinaryEventObject':setGameActionKey(This, Argument1).

getSourceId(This) ->
        erlang:get({This, sourceId}).

