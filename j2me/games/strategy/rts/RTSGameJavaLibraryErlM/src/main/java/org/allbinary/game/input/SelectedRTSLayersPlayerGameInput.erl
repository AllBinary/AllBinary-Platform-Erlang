% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.layer.RTSGameStrings
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.RTSLayerInfoPaintable
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.game.layer.capital.Capital
% import org.allbinary.media.audio.DowngradeSound
% import org.allbinary.media.audio.UpgradeSound
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.hud.event.GameNotificationEvent
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.util.visitor.Visitor
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.audio.ErrorSound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface

-module('SelectedRTSLayersPlayerGameInput').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlayerGameInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlayerGameInput', Function, Arguments).

init_fields(This) ->
    erlang:put({This, inputProcessorArray}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    allbinary_java:init_field(This, list, undefined),
    erlang:put({This, isSingleKeyProcessing}, ((fun(Target_N66598) -> (erlang:get({Target_N66598, '$class'})):isFeature(Target_N66598, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'})) end)('Features':getInstance()) orelse (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):isFeature(Target_N66649, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_PRESS'})) end)('Features':getInstance()))),
    erlang:put({This, selectedRTSLayersList}, 'BasicArrayListD':new()),
    erlang:put({This, preSelectedRTSLayersList}, 'BasicArrayListD':new()),
    erlang:put({This, paintSelectedRTSLayersList}, (fun(Target_N66811) -> (erlang:get({Target_N66811, '$class'})):getImmutableInstance(Target_N66811) end)('BasicArrayListUtil':getInstance())),
    allbinary_java:init_field(This, rtsPlayerLayerInterface, undefined),
    allbinary_java:init_field(This, selectRTSLayerVisitorInterface, undefined),
    allbinary_java:init_field(This, upgradeGameNotificationEvent, undefined),
    allbinary_java:init_field(This, noMoneyGameNotificationEvent, undefined),
    allbinary_java:init_field(This, downgradeGameNotificationEvent, undefined),
    ok.


new(TowerInfoPaintable, RtsPlayerLayerInterface, List, PlayerInputId, SelectRTSLayerVisitorFactoryInterface) when is_integer(PlayerInputId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TowerInfoPaintable, RtsPlayerLayerInterface, List, PlayerInputId, SelectRTSLayerVisitorFactoryInterface),
    This.

'$init'(This, TowerInfoPaintable, RtsPlayerLayerInterface, List, PlayerInputId, SelectRTSLayerVisitorFactoryInterface) when is_integer(PlayerInputId) ->
        'PlayerGameInput':'$init'(This, List, 'BasicArrayListD':new(), PlayerInputId),
        init_fields(This),
        (erlang:get({This, '$class'})):initInputProcessors(This),
        erlang:put({This, rtsPlayerLayerInterface}, RtsPlayerLayerInterface),
        erlang:put({This, list}, List),
        erlang:put({This, selectRTSLayerVisitorInterface}, (erlang:get({SelectRTSLayerVisitorFactoryInterface, '$class'})):create(SelectRTSLayerVisitorFactoryInterface, This)),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        erlang:put({This, upgradeGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'UPGRADE'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, noMoneyGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'NO_MONEY'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, downgradeGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'DOWNGRADE'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        GeographicMapCompositeInterface = AllBinaryGameLayerManager,
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        (fun(Target_N67869) -> (erlang:get({Target_N67869, '$class'})):setBasicColorP(Target_N67869, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, upgradeGameNotificationEvent})),
        (fun(Target_N67911) -> (erlang:get({Target_N67911, '$class'})):setBasicColorP(Target_N67911, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, noMoneyGameNotificationEvent})),
        (fun(Target_N67953) -> (erlang:get({Target_N67953, '$class'})):setBasicColorP(Target_N67953, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, downgradeGameNotificationEvent})).

isSelected(This, RtsLayer) ->
        try
        case (fun(Target_N68058) -> (erlang:get({Target_N68058, '$class'})):contains(Target_N68058, RtsLayer) end)(erlang:get({This, selectedRTSLayersList})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
upgrade(This) ->
        erlang:put({local, ?MODULE, 'N68157', anyChanged}, false),
        lists:foreach(fun(Index) ->
            RtsLayer = (fun(Target_N68214) -> (erlang:get({Target_N68214, '$class'})):get(Target_N68214, Index) end)(erlang:get({This, selectedRTSLayersList})),
            case (erlang:get({RtsLayer, '$class'})):isUpgradeable(RtsLayer) of
                true ->
                Capital = (fun(Target_N68304) -> (erlang:get({Target_N68304, '$class'})):getCapital(Target_N68304) end)(erlang:get({This, rtsPlayerLayerInterface})),
                UpgradeCost = (erlang:get({RtsLayer, '$class'})):getUpgradeCost(RtsLayer),
                case (UpgradeCost =< (erlang:get({Capital, '$class'})):getTotalMoney(Capital)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68157', anyChanged}, true),
                    (fun(Target_N68569) -> (erlang:get({Target_N68569, '$class'})):add(Target_N68569, 'UpgradeSound':getInstance()) end)(erlang:get({This, rtsPlayerLayerInterface})),
                    (erlang:get({RtsLayer, '$class'})):upgrade(RtsLayer),
                    (erlang:get({Capital, '$class'})):removeMoney(Capital, UpgradeCost),
                    case (not (fun(Target_N68666) -> (erlang:get({Target_N68666, '$class'})):implmentsArtificialIntelligenceCompositeInterface(Target_N68666) end)(erlang:get({This, rtsPlayerLayerInterface}))) of
                        true ->
                        (fun(Target_N68694) -> (erlang:get({Target_N68694, '$class'})):fireEvent(Target_N68694, erlang:get({This, upgradeGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                        false -> ok
                    end;
                    false ->
                    (fun(Target_N68418) -> (erlang:get({Target_N68418, '$class'})):add(Target_N68418, 'ErrorSound':getInstance()) end)(erlang:get({This, rtsPlayerLayerInterface})),
                    case (not (fun(Target_N68464) -> (erlang:get({Target_N68464, '$class'})):implmentsArtificialIntelligenceCompositeInterface(Target_N68464) end)(erlang:get({This, rtsPlayerLayerInterface}))) of
                        true ->
                        (fun(Target_N68492) -> (erlang:get({Target_N68492, '$class'})):fireEvent(Target_N68492, erlang:get({This, noMoneyGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                        false -> ok
                    end
                end;
                false -> ok
            end
        end, lists:seq(((fun(Target_N68779) -> (erlang:get({Target_N68779, '$class'})):size(Target_N68779) end)(erlang:get({This, selectedRTSLayersList})) - 1), 0, -1)),
        case erlang:get({local, ?MODULE, 'N68157', anyChanged}) of
            true ->
            RtsPlayerGameInput = ((fun(Target_N68872) -> (erlang:get({Target_N68872, '$class'})):getPlayerGameInput(Target_N68872) end)(erlang:get({This, rtsPlayerLayerInterface}))),
            (erlang:get({RtsPlayerGameInput, '$class'})):updatePaintable(RtsPlayerGameInput);
            false -> ok
        end.

% throws Exception
downgrade(This) ->
        erlang:put({local, ?MODULE, 'N68972', anyChanged}, false),
        erlang:put({local, ?MODULE, 'N68972', index}, (fun(Target_N69425) -> (erlang:get({Target_N69425, '$class'})):size(Target_N69425) end)(erlang:get({This, selectedRTSLayersList}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N68972', index}, erlang:get({local, ?MODULE, 'N68972', index}) - 1), erlang:get({local, ?MODULE, 'N68972', index}) end >= 0) of true ->
            RtsLayer = (fun(Target_N69029) -> (erlang:get({Target_N69029, '$class'})):get(Target_N69029, erlang:get({local, ?MODULE, 'N68972', index})) end)(erlang:get({This, selectedRTSLayersList})),
            case (erlang:get({RtsLayer, '$class'})):isDowngradeable(RtsLayer) of
                true ->
                erlang:put({local, ?MODULE, 'N68972', anyChanged}, true),
                (fun(Target_N69132) -> (erlang:get({Target_N69132, '$class'})):add(Target_N69132, 'DowngradeSound':getInstance()) end)(erlang:get({This, rtsPlayerLayerInterface})),
                DowngradeCost = (erlang:get({RtsLayer, '$class'})):getDowngradeCost(RtsLayer),
                (erlang:get({RtsLayer, '$class'})):downgrade(RtsLayer),
                Capital = (fun(Target_N69241) -> (erlang:get({Target_N69241, '$class'})):getCapital(Target_N69241) end)(erlang:get({This, rtsPlayerLayerInterface})),
                (erlang:get({Capital, '$class'})):addMoney(Capital, DowngradeCost),
                case (not (fun(Target_N69314) -> (erlang:get({Target_N69314, '$class'})):implmentsArtificialIntelligenceCompositeInterface(Target_N69314) end)(erlang:get({This, rtsPlayerLayerInterface}))) of
                    true ->
                    (fun(Target_N69342) -> (erlang:get({Target_N69342, '$class'})):fireEvent(Target_N69342, erlang:get({This, downgradeGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                    false -> ok
                end;
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        case erlang:get({local, ?MODULE, 'N68972', anyChanged}) of
            true ->
            RtsPlayerGameInput = ((fun(Target_N69497) -> (erlang:get({Target_N69497, '$class'})):getPlayerGameInput(Target_N69497) end)(erlang:get({This, rtsPlayerLayerInterface}))),
            (erlang:get({RtsPlayerGameInput, '$class'})):updatePaintable(RtsPlayerGameInput);
            false -> ok
        end.

initInputProcessors(This) ->
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), 'SelectedRTSLayersPlayerUpgradeGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM3')), 'SelectedRTSLayersPlayerDowngradeGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        'GameInputProcessorUtil':init(erlang:get({This, inputProcessorArray})).

% throws Exception
processInputKey(This, Key) when is_integer(Key) ->
        case (erlang:get({This, selectedRTSLayersList}) =/= undefined) of
            true ->
            (fun(Target_N69812) -> (erlang:get({Target_N69812, '$class'})):processEvent(Target_N69812, 'AllBinaryGameLayerManager':getNullInstance(), erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(array:get(Key, erlang:get({This, inputProcessorArray})));
            false -> ok
        end;
processInputKey(This, Argument1) ->
    'PlayerGameInput':processInputKey(This, Argument1).

% throws Exception
processInput(This, LayerManager) ->
        try
            Size = (fun(Target_N69953) -> (erlang:get({Target_N69953, '$class'})):size(Target_N69953) end)(erlang:get({This, list})),
            erlang:put({local, ?MODULE, 'N69926', key}, 0),
            lists:foreach(fun(Index) ->
                GameKeyEvent = (fun(Target_N70033) -> (erlang:get({Target_N70033, '$class'})):get(Target_N70033, Index) end)(erlang:get({This, list})),
                erlang:put({local, ?MODULE, 'N69926', key}, (erlang:get({GameKeyEvent, '$class'})):getKey(GameKeyEvent)),
                (erlang:get({This, '$class'})):processInputKey(This, erlang:get({local, ?MODULE, 'N69926', key}))
            end, lists:seq(0, Size - 1)),
            case erlang:get({This, isSingleKeyProcessing}) of
                true ->
                (erlang:get({This, '$class'})):clear(This);
                false ->
                (erlang:get({This, '$class'})):update(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70287) -> (erlang:get({Target_N70287, '$class'})):put(Target_N70287, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_INPUT'}), E) end)(erlang:get({This, logUtil}))
        end.

getSelectedBasicArrayList(This) ->
        erlang:get({This, selectedRTSLayersList}).

addSelectedRTSLayer(This, SelectedLayer) ->
        erlang:put({This, paintSelectedRTSLayersList}, (fun(Target_N70504) -> (erlang:get({Target_N70504, '$class'})):getImmutableInstance(Target_N70504) end)('BasicArrayListUtil':getInstance())),
        case (SelectedLayer =:= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            (erlang:get({This, '$class'})):deselectAll(This),
            (fun(Target_N70672) -> (erlang:get({Target_N70672, '$class'})):clear(Target_N70672) end)(erlang:get({This, selectedRTSLayersList}));
            false ->
            case (not (fun(Target_N70574) -> (erlang:get({Target_N70574, '$class'})):contains(Target_N70574, SelectedLayer) end)(erlang:get({This, selectedRTSLayersList}))) of
                true ->
                (fun(Target_N70613) -> (erlang:get({Target_N70613, '$class'})):add(Target_N70613, SelectedLayer) end)(erlang:get({This, selectedRTSLayersList}));
                false -> ok
            end
        end,
        erlang:put({This, paintSelectedRTSLayersList}, erlang:get({This, selectedRTSLayersList})).

setSelectedRTSLayer(This, SelectedLayer) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Selected Layer: "),
        case (SelectedLayer =/= undefined) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({SelectedLayer, '$class'})):getName(SelectedLayer));
            false -> ok
        end,
        (fun(Target_N70917) -> (erlang:get({Target_N70917, '$class'})):putF(Target_N70917, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "setSelectedRTSLayer") end)(erlang:get({This, logUtil})),
        erlang:put({This, paintSelectedRTSLayersList}, (fun(Target_N70981) -> (erlang:get({Target_N70981, '$class'})):getImmutableInstance(Target_N70981) end)('BasicArrayListUtil':getInstance())),
        (fun(Target_N71010) -> (erlang:get({Target_N71010, '$class'})):visit(Target_N71010, SelectedLayer) end)(erlang:get({This, selectRTSLayerVisitorInterface})),
        (erlang:get({This, '$class'})):deselectAll(This),
        case ((fun(Target_N71063) -> (erlang:get({Target_N71063, '$class'})):size(Target_N71063) end)(erlang:get({This, selectedRTSLayersList})) > 0) of
            true ->
            (fun(Target_N71095) -> (erlang:get({Target_N71095, '$class'})):clear(Target_N71095) end)((erlang:get({This, '$class'})):getPreSelectedRTSLayersList(This)),
            TempList = (erlang:get({This, '$class'})):getPreSelectedRTSLayersList(This),
            erlang:put({This, preSelectedRTSLayersList}, erlang:get({This, selectedRTSLayersList})),
            erlang:put({This, selectedRTSLayersList}, TempList),
            (fun(Target_N71222) -> (erlang:get({Target_N71222, '$class'})):putF(Target_N71222, (fun(Target_N71242) -> (erlang:get({Target_N71242, '$class'})):toString(Target_N71242) end)((fun(Target_N71249) -> (erlang:get({Target_N71249, '$class'})):append(Target_N71249, (fun(Target_N71285) -> (erlang:get({Target_N71285, '$class'})):toString(Target_N71285) end)(erlang:get({This, preSelectedRTSLayersList}))) end)((fun(Target_N71256) -> (erlang:get({Target_N71256, '$class'})):append(Target_N71256, "Preselected: ") end)('StringMaker':new()))), This, "setSelectedRTSLayer") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case (SelectedLayer =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            (fun(Target_N71364) -> (erlang:get({Target_N71364, '$class'})):add(Target_N71364, SelectedLayer) end)(erlang:get({This, selectedRTSLayersList}));
            false -> ok
        end,
        erlang:put({This, paintSelectedRTSLayersList}, erlang:get({This, selectedRTSLayersList})).

getLastSelectedRtsLayer(This) ->
        try
        case (erlang:get({This, '$class'})):isAnyRTSLayerSelected(This) of
            true ->
            throw({'$return', (fun(Target_N71530) -> (erlang:get({Target_N71530, '$class'})):get(Target_N71530, ((fun(Target_N71554) -> (erlang:get({Target_N71554, '$class'})):size(Target_N71554) end)(erlang:get({This, selectedRTSLayersList})) - 1)) end)(erlang:get({This, selectedRTSLayersList}))});
            false ->
            throw({'$return', 'CollidableDestroyableDamageableLayer':getNullInstance()})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

selectAllPreselected(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Select all Preselected: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71716) -> (erlang:get({Target_N71716, '$class'})):toString(Target_N71716) end)(erlang:get({This, preSelectedRTSLayersList}))),
        (fun(Target_N71741) -> (erlang:get({Target_N71741, '$class'})):putF(Target_N71741, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selectAllPreselected") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            RtsLayer = (fun(Target_N71809) -> (erlang:get({Target_N71809, '$class'})):get(Target_N71809, Index) end)(erlang:get({This, preSelectedRTSLayersList})),
            (erlang:get({RtsLayer, '$class'})):select(RtsLayer)
        end, lists:seq(((fun(Target_N71917) -> (erlang:get({Target_N71917, '$class'})):size(Target_N71917) end)(erlang:get({This, preSelectedRTSLayersList})) - 1), 0, -1)).

deselectAllPreselected(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Deselect all Preselected: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N72088) -> (erlang:get({Target_N72088, '$class'})):toString(Target_N72088) end)(erlang:get({This, preSelectedRTSLayersList}))),
        (fun(Target_N72113) -> (erlang:get({Target_N72113, '$class'})):putF(Target_N72113, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "deselectAllPreselected") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            RtsLayer = (fun(Target_N72181) -> (erlang:get({Target_N72181, '$class'})):get(Target_N72181, Index) end)(erlang:get({This, preSelectedRTSLayersList})),
            (erlang:get({RtsLayer, '$class'})):deselect(RtsLayer)
        end, lists:seq(((fun(Target_N72289) -> (erlang:get({Target_N72289, '$class'})):size(Target_N72289) end)(erlang:get({This, preSelectedRTSLayersList})) - 1), 0, -1)),
        (fun(Target_N72345) -> (erlang:get({Target_N72345, '$class'})):clear(Target_N72345) end)(erlang:get({This, preSelectedRTSLayersList})).

deselectAll(This) ->
        lists:foreach(fun(Index) ->
            RtsLayer = (fun(Target_N72412) -> (erlang:get({Target_N72412, '$class'})):get(Target_N72412, Index) end)(erlang:get({This, selectedRTSLayersList})),
            (erlang:get({RtsLayer, '$class'})):deselect(RtsLayer)
        end, lists:seq(((fun(Target_N72520) -> (erlang:get({Target_N72520, '$class'})):size(Target_N72520) end)(erlang:get({This, selectedRTSLayersList})) - 1), 0, -1)).

isAnyRTSLayerSelected(This) ->
        try
        case ((fun(Target_N72605) -> (erlang:get({Target_N72605, '$class'})):size(Target_N72605) end)(erlang:get({This, selectedRTSLayersList})) =:= 0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getPaintSelectedRTSLayersList(This) ->
        erlang:get({This, paintSelectedRTSLayersList}).

getPreSelectedRTSLayersList(This) ->
        erlang:get({This, preSelectedRTSLayersList}).

