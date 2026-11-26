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
% package org.allbinary.game.configuration.event
% import org.allbinary.game.configuration.feature.Feature
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BaseChangedGameFeatureListener').
-allbinary_package('org.allbinary.game.configuration.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameFeatureListenerInterface
-allbinary_implements(['GameFeatureListenerInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, gameFeatureUtil}, 'GameFeatureUtil':getInstance()),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, changed}, true),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'}), This).

onGameFeatureChange(This, GameFeatureEvent) ->
        (fun(Target_N66244) -> (erlang:get({Target_N66244, '$class'})):putF(Target_N66244, (fun(Target_N66264) -> (erlang:get({Target_N66264, '$class'})):toString(Target_N66264) end)((fun(Target_N66271) -> (erlang:get({Target_N66271, '$class'})):append(Target_N66271, (erlang:get({GameFeatureEvent, '$class'})):getWhatChanged(GameFeatureEvent)) end)((fun(Target_N66278) -> (erlang:get({Target_N66278, '$class'})):append(Target_N66278, erlang:get({erlang:get({This, gameFeatureUtil}), 'GAME_FEATURE_CHANGED'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameFeatureUtil}), 'ON_GAME_FEATURE_CHANGE'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):add(Target_N66369, (erlang:get({GameFeatureEvent, '$class'})):getGameOption(GameFeatureEvent)) end)(erlang:get({This, list})),
        (erlang:get({This, '$class'})):setChanged(This, true).

add(This, GameFeature) ->
        (fun(Target_N66496) -> (erlang:get({Target_N66496, '$class'})):add(Target_N66496, GameFeature) end)(erlang:get({This, list})).

remove(This, GameFeature) ->
        (fun(Target_N66582) -> (erlang:get({Target_N66582, '$class'})):remove(Target_N66582, GameFeature) end)(erlang:get({This, list})).

setChanged(This, Initialized) when is_boolean(Initialized) ->
        erlang:put({This, changed}, Initialized),
        case (not (erlang:get({This, '$class'})):isChanged(This)) of
            true ->
            (fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):clear(Target_N66720) end)(erlang:get({This, list}));
            false -> ok
        end.

isChangedFeature(This, GameFeature) ->
        IsChanged = (fun(Target_N66809) -> (erlang:get({Target_N66809, '$class'})):contains(Target_N66809, GameFeature) end)(erlang:get({This, list})),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "GameFeature: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66944) -> (erlang:get({Target_N66944, '$class'})):toString(Target_N66944, GameFeature) end)('StringUtil':getInstance())),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isFeature: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (fun(Target_N67029) -> (erlang:get({Target_N67029, '$class'})):isFeature(Target_N67029, GameFeature) end)('Features':getInstance())),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isChanged: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, IsChanged),
        (fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):putF(Target_N67128, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "isChanged") end)(erlang:get({This, logUtil})),
        IsChanged.

isChanged(This) ->
        erlang:get({This, changed}).

