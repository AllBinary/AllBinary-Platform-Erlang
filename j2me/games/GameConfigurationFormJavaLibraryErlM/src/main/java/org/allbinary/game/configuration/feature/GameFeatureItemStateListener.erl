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
% import javax.microedition.lcdui.MidpItem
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
        case (not (fun(Target_N66508) -> (erlang:get({Target_N66508, '$class'})):contains(Target_N66508, GameFeature) end)(erlang:get(allbinary_java:static_key('GameFeatureItemStateListener', toggleList)))) of
            true ->
            (fun(Target_N66552) -> (erlang:get({Target_N66552, '$class'})):add(Target_N66552, GameFeature) end)(erlang:get(allbinary_java:static_key('GameFeatureItemStateListener', toggleList)));
            false -> ok
        end.

itemStateChanged(This, Item) ->
        try
            ItemLabel = (erlang:get({Item, '$class'})):getLabel(Item),
            (fun(Target_N66694) -> (erlang:get({Target_N66694, '$class'})):putF(Target_N66694, (fun(Target_N66714) -> (erlang:get({Target_N66714, '$class'})):toString(Target_N66714) end)((fun(Target_N66721) -> (erlang:get({Target_N66721, '$class'})):append(Target_N66721, ItemLabel) end)((fun(Target_N66728) -> (erlang:get({Target_N66728, '$class'})):append(Target_N66728, erlang:get({'CommonLabels':getInstance(), 'ITEM_LABEL'})) end)('StringMaker':new()))), This, "itemStateChanged") end)(erlang:get({This, logUtil})),
            case allbinary_java:instance_of(Item, 'GameConfigurationGauge') of
                true ->
                (fun(Target_N67034) -> (erlang:get({Target_N67034, '$class'})):change(Target_N67034, erlang:get({This, gameOptionsForm}), Item) end)('GameConfigurationUtil':getInstance());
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
            (fun(Target_N67161) -> (erlang:get({Target_N67161, '$class'})):put(Target_N67161, erlang:get({CommonStrings, 'EXCEPTION'}), This, "itemStateChanged", E) end)(erlang:get({This, logUtil}))
        end.

