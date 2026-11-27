% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% package org.allbinary.game.input.form
% import org.allbinary.game.layer.RTSGameStrings
% import org.allbinary.game.layer.RTSInterface
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.game.layer.TechnologyRTSInterfaceImageItem
% import org.allbinary.game.layer.capital.Capital
% import org.allbinary.game.rts.technology.event.TechEventHandler
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.media.audio.BuildingSound
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.hud.event.GameNotificationEvent
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.audio.ErrorSound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface

-module('TechRTSFormInput').
-allbinary_package('org.allbinary.game.input.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RTSFormInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSFormInput', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'EVENT'}, 'AllBinaryEventObject':new(This)),
    allbinary_java:init_field(This, noMoneyGameNotificationEvent, undefined),
    ok.


new(GroupInterface) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GroupInterface),
    This.

'$init'(This, GroupInterface) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined) ->
        'RTSFormInput':'$init'(This, GroupInterface),
        init_fields(This),
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        erlang:put({This, noMoneyGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'NO_MONEY'}), (fun(Target_N66577) -> (erlang:get({Target_N66577, '$class'})):getAt(Target_N66577, 2) end)('SmallIntegerSingletonFactory':getInstance()), erlang:get({BasicColorFactory, 'WHITE'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        'RTSFormInput':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager),
        GeographicMapCompositeInterface = AllBinaryGameLayerManager,
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        (fun(Target_N66848) -> (erlang:get({Target_N66848, '$class'})):setBasicColorP(Target_N66848, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, noMoneyGameNotificationEvent})).

% throws Exception
processGameSpecific(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, ItemIndex) when is_integer(ItemIndex) ->
        'RTSFormInput':process(This, LayerManager),
        CommonStrings = 'CommonStrings':getInstance(),
        StringMaker = 'StringMaker':new(),
        TechnologyRTSInterfaceImageItem = Item,
        RtsInterface = (erlang:get({TechnologyRTSInterfaceImageItem, '$class'})):getRtsInterface(TechnologyRTSInterfaceImageItem),
        (fun(Target_N67190) -> (erlang:get({Target_N67190, '$class'})):putF(Target_N67190, (fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):toString(Target_N67210) end)((fun(Target_N67217) -> (erlang:get({Target_N67217, '$class'})):appendboolean(Target_N67217, (erlang:get({RtsInterface, '$class'})):isUpgradeable(RtsInterface)) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, "isUpgradeable: "))), This, erlang:get({CommonStrings, 'PROCESS'})) end)(erlang:get({This, logUtil})),
        case (erlang:get({RtsInterface, '$class'})):isUpgradeable(RtsInterface) of
            true ->
            Cost = (erlang:get({RtsInterface, '$class'})):getUpgradeCost(RtsInterface),
            Capital = (erlang:get({RtsPlayerLayerInterface, '$class'})):getCapital(RtsPlayerLayerInterface),
            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
            (fun(Target_N67456) -> (erlang:get({Target_N67456, '$class'})):putF(Target_N67456, (fun(Target_N67476) -> (erlang:get({Target_N67476, '$class'})):toString(Target_N67476) end)((fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):appendint(Target_N67483, trunc((erlang:get({Capital, '$class'})):getTotalMoney(Capital))) end)((fun(Target_N67490) -> (erlang:get({Target_N67490, '$class'})):append(Target_N67490, "<=") end)((erlang:get({StringMaker, '$class'})):appendint(StringMaker, Cost)))), This, erlang:get({CommonStrings, 'PROCESS'})) end)(erlang:get({This, logUtil})),
            case (Cost =< (erlang:get({Capital, '$class'})):getTotalMoney(Capital)) of
                true ->
                (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'BuildingSound':getInstance()),
                (erlang:get({Capital, '$class'})):removeMoney(Capital, Cost),
                (erlang:get({RtsInterface, '$class'})):upgrade(RtsInterface),
                (erlang:get({TechnologyRTSInterfaceImageItem, '$class'})):update(TechnologyRTSInterfaceImageItem),
                (fun(Target_N67845) -> (erlang:get({Target_N67845, '$class'})):fireEvent(Target_N67845, erlang:get({This, 'EVENT'})) end)('TechEventHandler':getInstance());
                false ->
                (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
                case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                    true ->
                    (fun(Target_N67683) -> (erlang:get({Target_N67683, '$class'})):fireEvent(Target_N67683, erlang:get({This, noMoneyGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                    false -> ok
                end
            end;
            false -> ok
        end;
processGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RTSFormInput':processGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5).

