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
% package org.allbinary.input.motion.button
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyEventSourceInterface
% import org.allbinary.game.input.Input
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.input.mapping.InputToGameKeyMapping
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('TouchButtonInput').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameKeyEventSourceInterface
-allbinary_super(['Input']).
-allbinary_implements(['GameKeyEventSourceInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Input', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, gameKeyEventFactory}, 'GameKeyEventFactory':getInstance()),
    erlang:put({This, 'TOUCH_BUTTON_SOURCE_ID'}, erlang:get({erlang:get({This, gameKeyEventFactory}), 'TOUCH_BUTTON_SOURCE_ID'})),
    erlang:put({This, gameKeyEvent}, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))),
    ok.


new(Id, Name) when is_integer(Id), (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Name),
    This.

'$init'(This, Id, Name) when is_integer(Id), (is_list(Name) orelse Name =:= undefined) ->
        'Input':'$init'(This, Id, Name),
        init_fields(This),
        InputFactory = 'InputFactory':getInstance(),
        (erlang:get({InputFactory, '$class'})):add(InputFactory, (erlang:get({This, '$class'})):getId(This), This).

update(This, InputToGameKeyMapping) ->
        try
            GameKey = (erlang:get({InputToGameKeyMapping, '$class'})):getInstance(InputToGameKeyMapping, (erlang:get({This, '$class'})):getId(This)),
            erlang:put({This, gameKeyEvent}, (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):getInstanceForInput(Target_N66347, This, GameKey) end)(erlang:get({This, gameKeyEventFactory})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66447) -> (erlang:get({Target_N66447, '$class'})):put(Target_N66447, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'UPDATE'}), E) end)(erlang:get({This, logUtil}))
        end.

getSourceId(This) ->
        erlang:get({This, 'TOUCH_BUTTON_SOURCE_ID'}).

getGameKeyEvent(This) ->
        erlang:get({This, gameKeyEvent}).

