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
% package org.allbinary.game.configuration.feature
% import javax.microedition.lcdui.ChoiceGroup
% import javax.microedition.lcdui.Item
% import javax.microedition.lcdui.ItemStateListener
% import org.allbinary.game.configuration.GameConfigurationGauge
% import org.allbinary.game.configuration.GameConfigurationUtil
% import org.allbinary.game.configuration.GameOptionsForm
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GameFeatureItemStateListener').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ItemStateListener
-allbinary_implements(['ItemStateListener']).

static_init() ->
    erlang:put({?MODULE, toggleList}, 'BasicArrayListD':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, gameOptionsForm, undefined),
    ok.


new(GameOptionsForm) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameOptionsForm),
    This.

'$init'(This, GameOptionsForm) ->
    init_fields(This),
        erlang:put({This, gameOptionsForm}, GameOptionsForm),
        GameFeatureFactory = 'GameFeatureFactory':getInstance(),
        'GameFeatureItemStateListener':add(erlang:get({GameFeatureFactory, 'ARTIFICIAL_INTELLEGENCE_PROCESSOR'})),
        'GameFeatureItemStateListener':add(erlang:get({GameFeatureFactory, 'COLLIDABLE_INTERFACE_LAYER_PROCESSOR'})),
        'GameFeatureItemStateListener':add(erlang:get({GameFeatureFactory, 'DAMAGE_FLOATERS'})),
        'GameFeatureItemStateListener':add(erlang:get({GameFeatureFactory, 'DROPPED_ITEMS'})),
        'GameFeatureItemStateListener':add(erlang:get({GameFeatureFactory, 'GAME_INPUT_LAYER_PROCESSOR'})),
        'GameFeatureItemStateListener':add(erlang:get({GameFeatureFactory, 'HEALTH_BARS'})),
        'GameFeatureItemStateListener':add(erlang:get({GameFeatureFactory, 'SOUND'})),
        'GameFeatureItemStateListener':add(erlang:get({GameFeatureFactory, 'TICKABLE_LAYER_PROCESSOR'})).

add(GameFeature) ->
        case (not (fun(Target_N66507) -> (erlang:get({Target_N66507, '$class'})):contains(Target_N66507, GameFeature) end)(erlang:get(allbinary_java:static_key('GameFeatureItemStateListener', toggleList)))) of
            true ->
            (fun(Target_N66551) -> (erlang:get({Target_N66551, '$class'})):add(Target_N66551, GameFeature) end)(erlang:get(allbinary_java:static_key('GameFeatureItemStateListener', toggleList)));
            false -> ok
        end.

itemStateChanged(This, Item) ->
        try
            ItemLabel = (erlang:get({Item, '$class'})):getLabel(Item),
            (fun(Target_N66693) -> (erlang:get({Target_N66693, '$class'})):putF(Target_N66693, (fun(Target_N66713) -> (erlang:get({Target_N66713, '$class'})):toString(Target_N66713) end)((fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):append(Target_N66720, ItemLabel) end)((fun(Target_N66727) -> (erlang:get({Target_N66727, '$class'})):append(Target_N66727, erlang:get({'CommonLabels':getInstance(), 'ITEM_LABEL'})) end)('StringMaker':new()))), This, "itemStateChanged") end)(erlang:get({This, logUtil})),
            case allbinary_java:instance_of(Item, 'GameConfigurationGauge') of
                true ->
                (fun(Target_N67033) -> (erlang:get({Target_N67033, '$class'})):change(Target_N67033, erlang:get({This, gameOptionsForm}), Item) end)('GameConfigurationUtil':getInstance());
                false ->
                case allbinary_java:instance_of(Item, 'ChoiceGroup') of
                true ->
                GameFeatureUtil = 'GameFeatureUtil':getInstance(),
                case (erlang:get({GameFeatureUtil, '$class'})):isExclusive(GameFeatureUtil, ItemLabel) of
                    true ->
                    (erlang:get({GameFeatureUtil, '$class'})):updateExclusiveForChoiceGroup(GameFeatureUtil, Item);
                    false ->
                    (erlang:get({GameFeatureUtil, '$class'})):updateMultiple(GameFeatureUtil, Item)
                end;
                false -> ok
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67160) -> (erlang:get({Target_N67160, '$class'})):put(Target_N67160, erlang:get({CommonStrings, 'EXCEPTION'}), This, "itemStateChanged", E) end)(erlang:get({This, logUtil}))
        end.

