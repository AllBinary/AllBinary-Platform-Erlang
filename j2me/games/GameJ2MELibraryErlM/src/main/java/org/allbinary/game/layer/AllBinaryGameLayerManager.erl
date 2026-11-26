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
% package org.allbinary.game.layer
% import org.allbinary.game.GameInfo
% import org.allbinary.game.input.NullPlayerGameInputComposite
% import org.allbinary.game.input.PlayerGameInputCompositeInterface
% import org.allbinary.graphics.ItemColorFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.layer.LayerProcessor
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.util.BasicArrayList

-module('AllBinaryGameLayerManager').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryLayerManager']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryLayerManager', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_ALLBINARY_LAYER_MANAGER'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({?MODULE, 'ID'}, (fun(Target_N66205) -> (erlang:get({Target_N66205, '$class'})):getAt(Target_N66205, 22) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, backgroundBasicColor, undefined),
    allbinary_java:init_field(This, foregroundBasicColor, undefined),
    allbinary_java:init_field(This, gameInfo, undefined),
    erlang:put({This, playerGameInputCompositeInterface}, erlang:get(allbinary_java:static_key('NullPlayerGameInputComposite', 'NULL_PLAYER_GAME_INPUT_COMPOSITE'))),
    ok.


getNullInstance() ->
        case (erlang:get(allbinary_java:static_key('AllBinaryGameLayerManager', 'NULL_ALLBINARY_LAYER_MANAGER')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('AllBinaryGameLayerManager', 'NULL_ALLBINARY_LAYER_MANAGER'), 'AllBinaryGameLayerManager':new(erlang:get({'BasicColorFactory':getInstance(), 'BLACK'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}), erlang:get(allbinary_java:static_key('GameInfo', 'NONE'))));
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('AllBinaryGameLayerManager', 'NULL_ALLBINARY_LAYER_MANAGER')).

new(BackgroundBasicColor, ForegroundBasicColor, GameInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BackgroundBasicColor, ForegroundBasicColor, GameInfo),
    This.

'$init'(This, BackgroundBasicColor, ForegroundBasicColor, GameInfo) ->
    'AllBinaryLayerManager':'$init'(This),
    init_fields(This),
        erlang:put({This, backgroundBasicColor}, BackgroundBasicColor),
        erlang:put({This, foregroundBasicColor}, ForegroundBasicColor),
        ItemColorFactory = 'ItemColorFactory':getInstance(),
        erlang:put({ItemColorFactory, 'INVERT_PAINT'}, (fun(Target_N66517) -> (erlang:get({Target_N66517, '$class'})):intValue(Target_N66517) end)(erlang:get({This, backgroundBasicColor}))),
        erlang:put({ItemColorFactory, 'PAINT'}, (fun(Target_N66561) -> (erlang:get({Target_N66561, '$class'})):intValue(Target_N66561) end)(erlang:get({This, foregroundBasicColor}))),
        erlang:put({This, gameInfo}, GameInfo).

getLayerManager(This) ->
        This.

init(This) ->
        ok.

getBackgroundBasicColor(This) ->
        erlang:get({This, backgroundBasicColor}).

setBackgroundBasicColor(This, BackgroundBasicColor) ->
        erlang:put({This, backgroundBasicColor}, BackgroundBasicColor),
        erlang:put({'ItemColorFactory':getInstance(), 'INVERT_PAINT'}, (fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):intValue(Target_N66869) end)(erlang:get({This, backgroundBasicColor}))).

getForegroundBasicColor(This) ->
        erlang:get({This, foregroundBasicColor}).

setForegroundBasicColor(This, ForegroundBasicColor) ->
        erlang:put({This, foregroundBasicColor}, ForegroundBasicColor),
        erlang:put({'ItemColorFactory':getInstance(), 'PAINT'}, (fun(Target_N67046) -> (erlang:get({Target_N67046, '$class'})):intValue(Target_N67046) end)(erlang:get({This, foregroundBasicColor}))).

getGameInfo(This) ->
        erlang:get({This, gameInfo}).

setGameInfo(This, GameInfo) ->
        erlang:put({This, gameInfo}, GameInfo).

setLayerProcessorList(This, List) ->
        erlang:put({local, ?MODULE, 'N67236', layerProcessorInterfaceArray}, array:new((erlang:get({List, '$class'})):size(List), {default, undefined})),
        Size = array:size(erlang:get({local, ?MODULE, 'N67236', layerProcessorInterfaceArray})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67236', layerProcessorInterfaceArray}, array:set(Index, array:get(Index, erlang:get({List, objectArray})), erlang:get({local, ?MODULE, 'N67236', layerProcessorInterfaceArray})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):setLayerProcessorArray(This, erlang:get({local, ?MODULE, 'N67236', layerProcessorInterfaceArray})).

setPlayerGameInputCompositeInterface(This, PlayerGameInputCompositeInterface) ->
        erlang:put({This, playerGameInputCompositeInterface}, PlayerGameInputCompositeInterface).

getPlayerGameInputCompositeInterface(This) ->
        erlang:get({This, playerGameInputCompositeInterface}).

