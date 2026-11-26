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
% package org.allbinary.game.configuration
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
% import org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups
% import org.allbinary.game.configuration.feature.SensorFeatureFactory
% import org.allbinary.game.configuration.feature.TouchFeatureFactory
% import org.allbinary.init.JInit
% import org.allbinary.input.gyro.OrientationData
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('InGameFeatures').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JInit']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JInit', Function, Arguments).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JInit':'$init'(This),
    init_fields(This).


init(This) ->
        LABEL = "Screen Buttons",
        OrientationData = 'OrientationData':getInstance(),
        ExclusiveOrientationSensorVector = (fun(Target_N65993) -> (erlang:get({Target_N65993, '$class'})):get(Target_N65993, erlang:get({OrientationData, 'ORIENTATION_SENSOR_INPUT'})) end)((fun(Target_N66000) -> (erlang:get({Target_N66000, '$class'})):get(Target_N66000) end)('GameFeatureChoiceGroups':getExclusiveInstance())),
        InGameFeatureChoiceGroups = 'InGameFeatureChoiceGroups':getExclusiveInstance(),
        case (ExclusiveOrientationSensorVector =/= undefined) of
            true ->
            InGameExclusiveOrientationSensorVectorCanBeNull = (fun(Target_N66173) -> (erlang:get({Target_N66173, '$class'})):get(Target_N66173, erlang:get({OrientationData, 'ORIENTATION_SENSOR_INPUT'})) end)((erlang:get({InGameFeatureChoiceGroups, '$class'})):get(InGameFeatureChoiceGroups)),
            case (InGameExclusiveOrientationSensorVectorCanBeNull =:= undefined) of
                true ->
                (erlang:get({This, '$class'})):addToInGameMenu(This);
                false ->
                InGameExclusiveOrientationSensorVector = InGameExclusiveOrientationSensorVectorCanBeNull,
                case ((erlang:get({InGameExclusiveOrientationSensorVector, '$class'})):size(InGameExclusiveOrientationSensorVector) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):addToInGameMenu(This);
                    false -> ok
                end
            end;
            false -> ok
        end,
        Features = 'Features':getInstance(),
        case (((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'TouchFeatureFactory':getInstance(), 'SHOW_SCREEN_BUTTONS'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'TouchFeatureFactory':getInstance(), 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'}))) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'TouchFeatureFactory':getInstance(), 'HIDE_SCREEN_BUTTONS'}))) of
            true ->
            ExclusiveScreenButtonsVector = 'BasicArrayListD':new(),
            TouchFeatureFactory = 'TouchFeatureFactory':getInstance(),
            (erlang:get({ExclusiveScreenButtonsVector, '$class'})):add(ExclusiveScreenButtonsVector, erlang:get({TouchFeatureFactory, 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'})),
            (erlang:get({ExclusiveScreenButtonsVector, '$class'})):add(ExclusiveScreenButtonsVector, erlang:get({TouchFeatureFactory, 'SHOW_SCREEN_BUTTONS'})),
            (erlang:get({ExclusiveScreenButtonsVector, '$class'})):add(ExclusiveScreenButtonsVector, erlang:get({TouchFeatureFactory, 'HIDE_SCREEN_BUTTONS'})),
            (erlang:get({InGameFeatureChoiceGroups, '$class'})):add(InGameFeatureChoiceGroups, LABEL, ExclusiveScreenButtonsVector);
            false -> ok
        end.

addToInGameMenu(This) ->
        OrientationData = 'OrientationData':getInstance(),
        InGameExclusiveOrientationSensorVector = 'BasicArrayListD':new(),
        (erlang:get({InGameExclusiveOrientationSensorVector, '$class'})):add(InGameExclusiveOrientationSensorVector, erlang:get({'SensorFeatureFactory':getInstance(), 'ORIENTATION_SENSORS'})),
        (erlang:get({InGameExclusiveOrientationSensorVector, '$class'})):add(InGameExclusiveOrientationSensorVector, erlang:get({'SensorFeatureFactory':getInstance(), 'NO_ORIENTATION'})),
        (fun(Target_N67082) -> (erlang:get({Target_N67082, '$class'})):add(Target_N67082, erlang:get({OrientationData, 'ORIENTATION_SENSOR_INPUT'}), InGameExclusiveOrientationSensorVector) end)('InGameFeatureChoiceGroups':getExclusiveInstance()).

isAny(This) ->
        try
        Features = 'Features':getInstance(),
        TouchFeatureFactory = 'TouchFeatureFactory':getInstance(),
        case (((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({TouchFeatureFactory, 'SHOW_SCREEN_BUTTONS'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({TouchFeatureFactory, 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'}))) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({TouchFeatureFactory, 'HIDE_SCREEN_BUTTONS'}))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        ExclusiveOrientationSensorVector = (fun(Target_N67414) -> (erlang:get({Target_N67414, '$class'})):get(Target_N67414, erlang:get({'OrientationData':getInstance(), 'ORIENTATION_SENSOR_INPUT'})) end)((fun(Target_N67421) -> (erlang:get({Target_N67421, '$class'})):get(Target_N67421) end)('GameFeatureChoiceGroups':getExclusiveInstance())),
        case (ExclusiveOrientationSensorVector =/= undefined) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

