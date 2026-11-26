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
% import org.allbinary.game.input.GameKeyEventSourceInterface
% import org.allbinary.game.input.Input
% import org.allbinary.game.input.InputFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil

-module('GameKeyEventFactory').
-allbinary_package('org.allbinary.game.input.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'TOUCH_BUTTON_SOURCE_ID'}, 2),
    erlang:put({This, 'MOTION_GESTURE_SOURCE_ID'}, 3),
    erlang:put({This, 'MAX_SOURCES'}, 4),
    erlang:put({This, 'ARRAY'}, array:new(erlang:get({This, 'MAX_SOURCES'}), {default, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})})),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('GameKeyEventFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GameKeyEventFactory', instance), 'GameKeyEventFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GameKeyEventFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This) ->
        NullUtil = 'NullUtil':getInstance(),
        Size = erlang:get({'InputFactory':getInstance(), 'MAX'}),
        erlang:put({local, ?MODULE, 'N66231', index}, erlang:get({This, 'MAX_SOURCES'})),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66231', index}, erlang:get({local, ?MODULE, 'N66231', index}) - 1), erlang:get({local, ?MODULE, 'N66231', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66231', index2}, Size),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66231', index2}, erlang:get({local, ?MODULE, 'N66231', index2}) - 1), erlang:get({local, ?MODULE, 'N66231', index2}) end >= 0) of true ->
                erlang:put({This, 'ARRAY'}, array:set(erlang:get({local, ?MODULE, 'N66231', index}), array:set(erlang:get({local, ?MODULE, 'N66231', index2}), 'GameKeyEvent':createEvent(erlang:get({NullUtil, 'NULL_OBJECT'}), erlang:get({local, ?MODULE, 'N66231', index}), erlang:get({local, ?MODULE, 'N66231', index2})), array:get(erlang:get({local, ?MODULE, 'N66231', index}), erlang:get({This, 'ARRAY'}))), erlang:get({This, 'ARRAY'}))),
                Loop();
            false -> ok end end)(),
            Loop();
        false -> ok end end)().

% throws Exception
getInstanceForKey(This, AnyType, Key) when is_integer(Key) ->
        GameKeyEvent = array:get(Key, array:get((erlang:get({AnyType, '$class'})):getSourceId(AnyType), erlang:get({This, 'ARRAY'}))),
        GameKeyEvent.

% throws Exception
getInstanceForInput(This, AnyType, Input) ->
        GameKeyEvent = array:get((erlang:get({Input, '$class'})):getId(Input), array:get((erlang:get({AnyType, '$class'})):getSourceId(AnyType), erlang:get({This, 'ARRAY'}))),
        GameKeyEvent.

