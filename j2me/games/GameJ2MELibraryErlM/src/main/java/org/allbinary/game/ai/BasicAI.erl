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
% package org.allbinary.game.ai
% import org.allbinary.ai.ArtificialIntelligence
% import org.allbinary.game.displayable.canvas.CanvasUtil
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.input.GameKeyEventSourceInterface
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('BasicAI').
-allbinary_package('org.allbinary.game.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameKeyEventSourceInterface
-allbinary_super(['ArtificialIntelligence']).
-allbinary_implements(['GameKeyEventSourceInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ArtificialIntelligence', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'AI_VISITOR'}, (fun(Target_N65978) -> (erlang:get({Target_N65978, '$class'})):getAt(Target_N65978, 2) end)('SmallIntegerSingletonFactory':getInstance())),
    erlang:put({?MODULE, 'ID'}, (fun(Target_N66047) -> (erlang:get({Target_N66047, '$class'})):getAt(Target_N66047, 1) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, gameKeyEventFactory}, 'GameKeyEventFactory':getInstance()),
    allbinary_java:init_field(This, ownerLayerInterface, undefined),
    allbinary_java:init_field(This, gameInput, undefined),
    erlang:put({This, lastKey}, (-1)),
    ok.


new(OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayerInterface, GameInput),
    This.

'$init'(This, OwnerLayerInterface, GameInput) ->
    'ArtificialIntelligence':'$init'(This),
    init_fields(This),
        erlang:put({This, ownerLayerInterface}, OwnerLayerInterface),
        erlang:put({This, gameInput}, GameInput).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
processKeyAI(This, Key) when is_integer(Key) ->
        case (Key =/= (-1)) of
            true ->
            (fun(Target_N66611) -> (erlang:get({Target_N66611, '$class'})):add(Target_N66611, (fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):getInstanceForKey(Target_N66631, This, Key) end)(erlang:get({This, gameKeyEventFactory}))) end)(erlang:get({This, gameInput}));
            false -> ok
        end;
processKeyAI(This, Argument1) ->
    'ArtificialIntelligence':processKeyAI(This, Argument1).

setLastKey(This, LastKey) when is_integer(LastKey) ->
        erlang:put({This, lastKey}, LastKey);
setLastKey(This, Argument1) ->
    'ArtificialIntelligence':setLastKey(This, Argument1).

getLastKey(This) ->
        erlang:get({This, lastKey}).

getOwnerLayerInterface(This) ->
        erlang:get({This, ownerLayerInterface}).

getGameInput(This) ->
        erlang:get({This, gameInput}).

getName(This) ->
        'Class':getName(erlang:get({This, '$class'})).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " LastKey: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'CanvasUtil':getKeyName((erlang:get({This, '$class'})):getLastKey(This))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getSourceId(This) ->
        1.

