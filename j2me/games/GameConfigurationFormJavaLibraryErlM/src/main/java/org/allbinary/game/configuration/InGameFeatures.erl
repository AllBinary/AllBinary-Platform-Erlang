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
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JInit':'$init'(This),
    init_fields(This).


init(This) ->
        LABEL = "Screen Buttons",
        OrientationData = 'OrientationData':getInstance(),
        ExclusiveOrientationSensorVector = (fun(Target_N65993) -> (get({Target_N65993, '$class'})):get(Target_N65993, get({OrientationData, 'ORIENTATION_SENSOR_INPUT'})) end)((fun(Target_N66000) -> (get({Target_N66000, '$class'})):get(Target_N66000) end)('GameFeatureChoiceGroups':getExclusiveInstance())),
        InGameFeatureChoiceGroups = 'InGameFeatureChoiceGroups':getExclusiveInstance(),
        case (ExclusiveOrientationSensorVector =/= undefined) of
            true ->
            InGameExclusiveOrientationSensorVectorCanBeNull = (fun(Target_N66173) -> (get({Target_N66173, '$class'})):get(Target_N66173, get({OrientationData, 'ORIENTATION_SENSOR_INPUT'})) end)((get({InGameFeatureChoiceGroups, '$class'})):get(InGameFeatureChoiceGroups)),
            case (InGameExclusiveOrientationSensorVectorCanBeNull =:= undefined) of
                true ->
                (get({This, '$class'})):addToInGameMenu(This);
                false ->
                InGameExclusiveOrientationSensorVector = InGameExclusiveOrientationSensorVectorCanBeNull,
                case ((get({InGameExclusiveOrientationSensorVector, '$class'})):size(InGameExclusiveOrientationSensorVector) =:= 0) of
                    true ->
                    (get({This, '$class'})):addToInGameMenu(This);
                    false -> ok
                end
            end;
            false -> ok
        end,
        Features = 'Features':getInstance(),
        case (((get({Features, '$class'})):isFeature(Features, get({'TouchFeatureFactory':getInstance(), 'SHOW_SCREEN_BUTTONS'})) orelse (get({Features, '$class'})):isFeature(Features, get({'TouchFeatureFactory':getInstance(), 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'}))) orelse (get({Features, '$class'})):isFeature(Features, get({'TouchFeatureFactory':getInstance(), 'HIDE_SCREEN_BUTTONS'}))) of
            true ->
            ExclusiveScreenButtonsVector = 'BasicArrayListD':new(),
            TouchFeatureFactory = 'TouchFeatureFactory':getInstance(),
            (get({ExclusiveScreenButtonsVector, '$class'})):add(ExclusiveScreenButtonsVector, get({TouchFeatureFactory, 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'})),
            (get({ExclusiveScreenButtonsVector, '$class'})):add(ExclusiveScreenButtonsVector, get({TouchFeatureFactory, 'SHOW_SCREEN_BUTTONS'})),
            (get({ExclusiveScreenButtonsVector, '$class'})):add(ExclusiveScreenButtonsVector, get({TouchFeatureFactory, 'HIDE_SCREEN_BUTTONS'})),
            (get({InGameFeatureChoiceGroups, '$class'})):add(InGameFeatureChoiceGroups, LABEL, ExclusiveScreenButtonsVector);
            false -> ok
        end.

addToInGameMenu(This) ->
        OrientationData = 'OrientationData':getInstance(),
        InGameExclusiveOrientationSensorVector = 'BasicArrayListD':new(),
        (get({InGameExclusiveOrientationSensorVector, '$class'})):add(InGameExclusiveOrientationSensorVector, get({'SensorFeatureFactory':getInstance(), 'ORIENTATION_SENSORS'})),
        (get({InGameExclusiveOrientationSensorVector, '$class'})):add(InGameExclusiveOrientationSensorVector, get({'SensorFeatureFactory':getInstance(), 'NO_ORIENTATION'})),
        (fun(Target_N67082) -> (get({Target_N67082, '$class'})):add(Target_N67082, get({OrientationData, 'ORIENTATION_SENSOR_INPUT'}), InGameExclusiveOrientationSensorVector) end)('InGameFeatureChoiceGroups':getExclusiveInstance()).

isAny(This) ->
        try
        Features = 'Features':getInstance(),
        TouchFeatureFactory = 'TouchFeatureFactory':getInstance(),
        case (((get({Features, '$class'})):isFeature(Features, get({TouchFeatureFactory, 'SHOW_SCREEN_BUTTONS'})) orelse (get({Features, '$class'})):isFeature(Features, get({TouchFeatureFactory, 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'}))) orelse (get({Features, '$class'})):isFeature(Features, get({TouchFeatureFactory, 'HIDE_SCREEN_BUTTONS'}))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        ExclusiveOrientationSensorVector = (fun(Target_N67414) -> (get({Target_N67414, '$class'})):get(Target_N67414, get({'OrientationData':getInstance(), 'ORIENTATION_SENSOR_INPUT'})) end)((fun(Target_N67421) -> (get({Target_N67421, '$class'})):get(Target_N67421) end)('GameFeatureChoiceGroups':getExclusiveInstance())),
        case (ExclusiveOrientationSensorVector =/= undefined) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

