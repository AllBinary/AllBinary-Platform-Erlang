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
% import javax.microedition.lcdui.Canvas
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
    erlang:put({This, isSingleKeyProcessing}, ((fun(Target_N66597) -> (erlang:get({Target_N66597, '$class'})):isFeature(Target_N66597, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'})) end)('Features':getInstance()) orelse (fun(Target_N66648) -> (erlang:get({Target_N66648, '$class'})):isFeature(Target_N66648, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_PRESS'})) end)('Features':getInstance()))),
    erlang:put({This, selectedRTSLayersList}, 'BasicArrayListD':new()),
    erlang:put({This, preSelectedRTSLayersList}, 'BasicArrayListD':new()),
    erlang:put({This, paintSelectedRTSLayersList}, (fun(Target_N66810) -> (erlang:get({Target_N66810, '$class'})):getImmutableInstance(Target_N66810) end)('BasicArrayListUtil':getInstance())),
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
        (fun(Target_N67868) -> (erlang:get({Target_N67868, '$class'})):setBasicColorP(Target_N67868, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, upgradeGameNotificationEvent})),
        (fun(Target_N67910) -> (erlang:get({Target_N67910, '$class'})):setBasicColorP(Target_N67910, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, noMoneyGameNotificationEvent})),
        (fun(Target_N67952) -> (erlang:get({Target_N67952, '$class'})):setBasicColorP(Target_N67952, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, downgradeGameNotificationEvent})).

isSelected(This, RtsLayer) ->
        try
        case (fun(Target_N68057) -> (erlang:get({Target_N68057, '$class'})):contains(Target_N68057, RtsLayer) end)(erlang:get({This, selectedRTSLayersList})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
upgrade(This) ->
        erlang:put({local, ?MODULE, 'N68156', anyChanged}, false),
        lists:foreach(fun(Index) ->
            RtsLayer = (fun(Target_N68213) -> (erlang:get({Target_N68213, '$class'})):get(Target_N68213, Index) end)(erlang:get({This, selectedRTSLayersList})),
            case (erlang:get({RtsLayer, '$class'})):isUpgradeable(RtsLayer) of
                true ->
                Capital = (fun(Target_N68303) -> (erlang:get({Target_N68303, '$class'})):getCapital(Target_N68303) end)(erlang:get({This, rtsPlayerLayerInterface})),
                UpgradeCost = (erlang:get({RtsLayer, '$class'})):getUpgradeCost(RtsLayer),
                case (UpgradeCost =< (erlang:get({Capital, '$class'})):getTotalMoney(Capital)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68156', anyChanged}, true),
                    (fun(Target_N68568) -> (erlang:get({Target_N68568, '$class'})):add(Target_N68568, 'UpgradeSound':getInstance()) end)(erlang:get({This, rtsPlayerLayerInterface})),
                    (erlang:get({RtsLayer, '$class'})):upgrade(RtsLayer),
                    (erlang:get({Capital, '$class'})):removeMoney(Capital, UpgradeCost),
                    case (not (fun(Target_N68665) -> (erlang:get({Target_N68665, '$class'})):implmentsArtificialIntelligenceCompositeInterface(Target_N68665) end)(erlang:get({This, rtsPlayerLayerInterface}))) of
                        true ->
                        (fun(Target_N68693) -> (erlang:get({Target_N68693, '$class'})):fireEvent(Target_N68693, erlang:get({This, upgradeGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                        false -> ok
                    end;
                    false ->
                    (fun(Target_N68417) -> (erlang:get({Target_N68417, '$class'})):add(Target_N68417, 'ErrorSound':getInstance()) end)(erlang:get({This, rtsPlayerLayerInterface})),
                    case (not (fun(Target_N68463) -> (erlang:get({Target_N68463, '$class'})):implmentsArtificialIntelligenceCompositeInterface(Target_N68463) end)(erlang:get({This, rtsPlayerLayerInterface}))) of
                        true ->
                        (fun(Target_N68491) -> (erlang:get({Target_N68491, '$class'})):fireEvent(Target_N68491, erlang:get({This, noMoneyGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                        false -> ok
                    end
                end;
                false -> ok
            end
        end, lists:seq(((fun(Target_N68778) -> (erlang:get({Target_N68778, '$class'})):size(Target_N68778) end)(erlang:get({This, selectedRTSLayersList})) - 1), 0, -1)),
        case erlang:get({local, ?MODULE, 'N68156', anyChanged}) of
            true ->
            RtsPlayerGameInput = ((fun(Target_N68871) -> (erlang:get({Target_N68871, '$class'})):getPlayerGameInput(Target_N68871) end)(erlang:get({This, rtsPlayerLayerInterface}))),
            (erlang:get({RtsPlayerGameInput, '$class'})):updatePaintable(RtsPlayerGameInput);
            false -> ok
        end.

% throws Exception
downgrade(This) ->
        erlang:put({local, ?MODULE, 'N68971', anyChanged}, false),
        erlang:put({local, ?MODULE, 'N68971', index}, (fun(Target_N69424) -> (erlang:get({Target_N69424, '$class'})):size(Target_N69424) end)(erlang:get({This, selectedRTSLayersList}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N68971', index}, erlang:get({local, ?MODULE, 'N68971', index}) - 1), erlang:get({local, ?MODULE, 'N68971', index}) end >= 0) of true ->
            RtsLayer = (fun(Target_N69028) -> (erlang:get({Target_N69028, '$class'})):get(Target_N69028, erlang:get({local, ?MODULE, 'N68971', index})) end)(erlang:get({This, selectedRTSLayersList})),
            case (erlang:get({RtsLayer, '$class'})):isDowngradeable(RtsLayer) of
                true ->
                erlang:put({local, ?MODULE, 'N68971', anyChanged}, true),
                (fun(Target_N69131) -> (erlang:get({Target_N69131, '$class'})):add(Target_N69131, 'DowngradeSound':getInstance()) end)(erlang:get({This, rtsPlayerLayerInterface})),
                DowngradeCost = (erlang:get({RtsLayer, '$class'})):getDowngradeCost(RtsLayer),
                (erlang:get({RtsLayer, '$class'})):downgrade(RtsLayer),
                Capital = (fun(Target_N69240) -> (erlang:get({Target_N69240, '$class'})):getCapital(Target_N69240) end)(erlang:get({This, rtsPlayerLayerInterface})),
                (erlang:get({Capital, '$class'})):addMoney(Capital, DowngradeCost),
                case (not (fun(Target_N69313) -> (erlang:get({Target_N69313, '$class'})):implmentsArtificialIntelligenceCompositeInterface(Target_N69313) end)(erlang:get({This, rtsPlayerLayerInterface}))) of
                    true ->
                    (fun(Target_N69341) -> (erlang:get({Target_N69341, '$class'})):fireEvent(Target_N69341, erlang:get({This, downgradeGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                    false -> ok
                end;
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        case erlang:get({local, ?MODULE, 'N68971', anyChanged}) of
            true ->
            RtsPlayerGameInput = ((fun(Target_N69496) -> (erlang:get({Target_N69496, '$class'})):getPlayerGameInput(Target_N69496) end)(erlang:get({This, rtsPlayerLayerInterface}))),
            (erlang:get({RtsPlayerGameInput, '$class'})):updatePaintable(RtsPlayerGameInput);
            false -> ok
        end.

initInputProcessors(This) ->
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')), 'SelectedRTSLayersPlayerUpgradeGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM3')), 'SelectedRTSLayersPlayerDowngradeGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        'GameInputProcessorUtil':init(erlang:get({This, inputProcessorArray})).

% throws Exception
processInputKey(This, Key) when is_integer(Key) ->
        case (erlang:get({This, selectedRTSLayersList}) =/= undefined) of
            true ->
            (fun(Target_N69809) -> (erlang:get({Target_N69809, '$class'})):processEvent(Target_N69809, 'AllBinaryGameLayerManager':getNullInstance(), erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(array:get(Key, erlang:get({This, inputProcessorArray})));
            false -> ok
        end;
processInputKey(This, Argument1) ->
    'PlayerGameInput':processInputKey(This, Argument1).

% throws Exception
processInput(This, LayerManager) ->
        try
            Size = (fun(Target_N69950) -> (erlang:get({Target_N69950, '$class'})):size(Target_N69950) end)(erlang:get({This, list})),
            erlang:put({local, ?MODULE, 'N69923', key}, 0),
            lists:foreach(fun(Index) ->
                GameKeyEvent = (fun(Target_N70030) -> (erlang:get({Target_N70030, '$class'})):get(Target_N70030, Index) end)(erlang:get({This, list})),
                erlang:put({local, ?MODULE, 'N69923', key}, (erlang:get({GameKeyEvent, '$class'})):getKey(GameKeyEvent)),
                (erlang:get({This, '$class'})):processInputKey(This, erlang:get({local, ?MODULE, 'N69923', key}))
            end, lists:seq(0, Size - 1)),
            case erlang:get({This, isSingleKeyProcessing}) of
                true ->
                (erlang:get({This, '$class'})):clear(This);
                false ->
                (erlang:get({This, '$class'})):update(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70284) -> (erlang:get({Target_N70284, '$class'})):put(Target_N70284, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_INPUT'}), E) end)(erlang:get({This, logUtil}))
        end.

getSelectedBasicArrayList(This) ->
        erlang:get({This, selectedRTSLayersList}).

addSelectedRTSLayer(This, SelectedLayer) ->
        erlang:put({This, paintSelectedRTSLayersList}, (fun(Target_N70501) -> (erlang:get({Target_N70501, '$class'})):getImmutableInstance(Target_N70501) end)('BasicArrayListUtil':getInstance())),
        case (SelectedLayer =:= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            (erlang:get({This, '$class'})):deselectAll(This),
            (fun(Target_N70669) -> (erlang:get({Target_N70669, '$class'})):clear(Target_N70669) end)(erlang:get({This, selectedRTSLayersList}));
            false ->
            case (not (fun(Target_N70571) -> (erlang:get({Target_N70571, '$class'})):contains(Target_N70571, SelectedLayer) end)(erlang:get({This, selectedRTSLayersList}))) of
                true ->
                (fun(Target_N70610) -> (erlang:get({Target_N70610, '$class'})):add(Target_N70610, SelectedLayer) end)(erlang:get({This, selectedRTSLayersList}));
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
        (fun(Target_N70914) -> (erlang:get({Target_N70914, '$class'})):putF(Target_N70914, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "setSelectedRTSLayer") end)(erlang:get({This, logUtil})),
        erlang:put({This, paintSelectedRTSLayersList}, (fun(Target_N70978) -> (erlang:get({Target_N70978, '$class'})):getImmutableInstance(Target_N70978) end)('BasicArrayListUtil':getInstance())),
        (fun(Target_N71007) -> (erlang:get({Target_N71007, '$class'})):visit(Target_N71007, SelectedLayer) end)(erlang:get({This, selectRTSLayerVisitorInterface})),
        (erlang:get({This, '$class'})):deselectAll(This),
        case ((fun(Target_N71060) -> (erlang:get({Target_N71060, '$class'})):size(Target_N71060) end)(erlang:get({This, selectedRTSLayersList})) > 0) of
            true ->
            (fun(Target_N71092) -> (erlang:get({Target_N71092, '$class'})):clear(Target_N71092) end)((erlang:get({This, '$class'})):getPreSelectedRTSLayersList(This)),
            TempList = (erlang:get({This, '$class'})):getPreSelectedRTSLayersList(This),
            erlang:put({This, preSelectedRTSLayersList}, erlang:get({This, selectedRTSLayersList})),
            erlang:put({This, selectedRTSLayersList}, TempList),
            (fun(Target_N71219) -> (erlang:get({Target_N71219, '$class'})):putF(Target_N71219, (fun(Target_N71239) -> (erlang:get({Target_N71239, '$class'})):toString(Target_N71239) end)((fun(Target_N71246) -> (erlang:get({Target_N71246, '$class'})):append(Target_N71246, (fun(Target_N71282) -> (erlang:get({Target_N71282, '$class'})):toString(Target_N71282) end)(erlang:get({This, preSelectedRTSLayersList}))) end)((fun(Target_N71253) -> (erlang:get({Target_N71253, '$class'})):append(Target_N71253, "Preselected: ") end)('StringMaker':new()))), This, "setSelectedRTSLayer") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case (SelectedLayer =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            (fun(Target_N71361) -> (erlang:get({Target_N71361, '$class'})):add(Target_N71361, SelectedLayer) end)(erlang:get({This, selectedRTSLayersList}));
            false -> ok
        end,
        erlang:put({This, paintSelectedRTSLayersList}, erlang:get({This, selectedRTSLayersList})).

getLastSelectedRtsLayer(This) ->
        try
        case (erlang:get({This, '$class'})):isAnyRTSLayerSelected(This) of
            true ->
            throw({'$return', (fun(Target_N71527) -> (erlang:get({Target_N71527, '$class'})):get(Target_N71527, ((fun(Target_N71551) -> (erlang:get({Target_N71551, '$class'})):size(Target_N71551) end)(erlang:get({This, selectedRTSLayersList})) - 1)) end)(erlang:get({This, selectedRTSLayersList}))});
            false ->
            throw({'$return', 'CollidableDestroyableDamageableLayer':getNullInstance()})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

selectAllPreselected(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Select all Preselected: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71713) -> (erlang:get({Target_N71713, '$class'})):toString(Target_N71713) end)(erlang:get({This, preSelectedRTSLayersList}))),
        (fun(Target_N71738) -> (erlang:get({Target_N71738, '$class'})):putF(Target_N71738, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "selectAllPreselected") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            RtsLayer = (fun(Target_N71806) -> (erlang:get({Target_N71806, '$class'})):get(Target_N71806, Index) end)(erlang:get({This, preSelectedRTSLayersList})),
            (erlang:get({RtsLayer, '$class'})):select(RtsLayer)
        end, lists:seq(((fun(Target_N71914) -> (erlang:get({Target_N71914, '$class'})):size(Target_N71914) end)(erlang:get({This, preSelectedRTSLayersList})) - 1), 0, -1)).

deselectAllPreselected(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Deselect all Preselected: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N72085) -> (erlang:get({Target_N72085, '$class'})):toString(Target_N72085) end)(erlang:get({This, preSelectedRTSLayersList}))),
        (fun(Target_N72110) -> (erlang:get({Target_N72110, '$class'})):putF(Target_N72110, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "deselectAllPreselected") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            RtsLayer = (fun(Target_N72178) -> (erlang:get({Target_N72178, '$class'})):get(Target_N72178, Index) end)(erlang:get({This, preSelectedRTSLayersList})),
            (erlang:get({RtsLayer, '$class'})):deselect(RtsLayer)
        end, lists:seq(((fun(Target_N72286) -> (erlang:get({Target_N72286, '$class'})):size(Target_N72286) end)(erlang:get({This, preSelectedRTSLayersList})) - 1), 0, -1)),
        (fun(Target_N72342) -> (erlang:get({Target_N72342, '$class'})):clear(Target_N72342) end)(erlang:get({This, preSelectedRTSLayersList})).

deselectAll(This) ->
        lists:foreach(fun(Index) ->
            RtsLayer = (fun(Target_N72409) -> (erlang:get({Target_N72409, '$class'})):get(Target_N72409, Index) end)(erlang:get({This, selectedRTSLayersList})),
            (erlang:get({RtsLayer, '$class'})):deselect(RtsLayer)
        end, lists:seq(((fun(Target_N72517) -> (erlang:get({Target_N72517, '$class'})):size(Target_N72517) end)(erlang:get({This, selectedRTSLayersList})) - 1), 0, -1)).

isAnyRTSLayerSelected(This) ->
        try
        case ((fun(Target_N72602) -> (erlang:get({Target_N72602, '$class'})):size(Target_N72602) end)(erlang:get({This, selectedRTSLayersList})) =:= 0) of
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

