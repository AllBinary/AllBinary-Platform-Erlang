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
% package org.allbinary.game.resource
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureControlledInterface
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('FeaturedResourceFactory').
-allbinary_package('org.allbinary.game.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'ANIMATION_FEATURES'}, "Animation Features: Vector: "),
    erlang:put({This, 'IMAGE_LABEL'}, " Image: "),
    erlang:put({This, 'IMAGE_GRAPHICS_ARRAY'}, "Image Array: "),
    erlang:put({This, 'IMAGE_GRAPHICS_ROTATION'}, "Image Rotate: "),
    erlang:put({This, 'SPRITE_QUARTER'}, " Sprite Quarter: "),
    erlang:put({This, 'SPRITE_FULL'}, " Sprite Full: "),
    erlang:put({This, 'IS_LOADING_LEVEL_LABEL'}, " isLoadingLevel "),
    erlang:put({This, 'IS_FEATURE'}, " isFeature: "),
    erlang:put({This, 'GAME_FEATURE_CONTROLLED'}, "GameFeatureControlledInterface: "),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
init(This, Level) when is_integer(Level) ->
        Size = (fun(Target_N66437) -> (erlang:get({Target_N66437, '$class'})):size(Target_N66437) end)(erlang:get({This, list})),
        lists:foreach(fun(Index) ->
            FeatureInterface = array:get(Index, erlang:get({erlang:get({This, list}), objectArray})),
            IsLoadingLevel = (erlang:get({FeatureInterface, '$class'})):isLoadingLevel(FeatureInterface, Level),
            IsFeature = (erlang:get({FeatureInterface, '$class'})):isFeature(FeatureInterface),
            (fun(Target_N66638) -> (erlang:get({Target_N66638, '$class'})):putF(Target_N66638, (fun(Target_N66658) -> (erlang:get({Target_N66658, '$class'})):toString(Target_N66658) end)((fun(Target_N66665) -> (erlang:get({Target_N66665, '$class'})):appendboolean(Target_N66665, IsFeature) end)((fun(Target_N66672) -> (erlang:get({Target_N66672, '$class'})):append(Target_N66672, erlang:get({This, 'IS_FEATURE'})) end)((fun(Target_N66679) -> (erlang:get({Target_N66679, '$class'})):appendboolean(Target_N66679, IsLoadingLevel) end)((fun(Target_N66686) -> (erlang:get({Target_N66686, '$class'})):append(Target_N66686, erlang:get({'CommonSeps':getInstance(), 'COLON_SEP'})) end)((fun(Target_N66693) -> (erlang:get({Target_N66693, '$class'})):append(Target_N66693, (fun(Target_N66785) -> (erlang:get({Target_N66785, '$class'})):getLevelString(Target_N66785, Level) end)('ResourceLoadingLevelFactory':getInstance())) end)((fun(Target_N66700) -> (erlang:get({Target_N66700, '$class'})):append(Target_N66700, erlang:get({This, 'IS_LOADING_LEVEL_LABEL'})) end)((fun(Target_N66707) -> (erlang:get({Target_N66707, '$class'})):append(Target_N66707, (erlang:get({FeatureInterface, '$class'})):toString(FeatureInterface)) end)((fun(Target_N66714) -> (erlang:get({Target_N66714, '$class'})):append(Target_N66714, erlang:get({This, 'GAME_FEATURE_CONTROLLED'})) end)('StringMaker':new()))))))))), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
            case (IsLoadingLevel andalso IsFeature) of
                true ->
                (erlang:get({FeatureInterface, '$class'})):init(FeatureInterface, Level);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Features = 'Features':getInstance(),
        GraphicsFeatureFactory = 'GraphicsFeatureFactory':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'ANIMATION_FEATURES'})),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'VECTOR_GRAPHICS'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IMAGE_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_GRAPHICS'}))),
        (fun(Target_N67360) -> (erlang:get({Target_N67360, '$class'})):putF(Target_N67360, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_GRAPHICS'})) of
            true ->
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IMAGE_GRAPHICS_ARRAY'})),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_TO_ARRAY_GRAPHICS'}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IMAGE_GRAPHICS_ROTATION'})),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_TO_ARRAY_GRAPHICS'}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPRITE_QUARTER'})),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'SPRITE_QUARTER_ROTATION_GRAPHICS'}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPRITE_FULL'})),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'SPRITE_FULL_GRAPHICS'}))),
            (fun(Target_N67878) -> (erlang:get({Target_N67878, '$class'})):putF(Target_N67878, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

clear(This) ->
        (fun(Target_N67997) -> (erlang:get({Target_N67997, '$class'})):clear(Target_N67997) end)(erlang:get({This, list})).

add(This, FeatureInterface) ->
        (fun(Target_N68045) -> (erlang:get({Target_N68045, '$class'})):putF(Target_N68045, (fun(Target_N68065) -> (erlang:get({Target_N68065, '$class'})):toString(Target_N68065) end)((fun(Target_N68072) -> (erlang:get({Target_N68072, '$class'})):append(Target_N68072, (fun(Target_N68128) -> (erlang:get({Target_N68128, '$class'})):toString(Target_N68128, FeatureInterface) end)('StringUtil':getInstance())) end)((fun(Target_N68079) -> (erlang:get({Target_N68079, '$class'})):append(Target_N68079, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'ADD'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N68194) -> (erlang:get({Target_N68194, '$class'})):add(Target_N68194, FeatureInterface) end)(erlang:get({This, list})).

getList(This) ->
        erlang:get({This, list}).

