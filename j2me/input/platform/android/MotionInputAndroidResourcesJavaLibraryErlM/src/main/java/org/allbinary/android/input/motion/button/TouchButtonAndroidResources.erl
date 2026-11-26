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
% package org.allbinary.android.input.motion.button
% import org.allbinary.AndroidResources
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.init.JInit
% import org.allbinary.input.motion.button.CommonButtons
% import org.allbinary.input.motion.button.TouchButtonBlankResource
% import org.allbinary.input.motion.button.TouchButtonDownResource
% import org.allbinary.input.motion.button.TouchButtonGenericActionResource
% import org.allbinary.input.motion.button.TouchButtonResource
% import org.allbinary.input.motion.button.TouchButtonStartResource
% import org.allbinary.input.motion.button.TouchButtonStrafeLeftResource
% import org.allbinary.input.motion.button.TouchButtonStrafeRightResource
% import org.allbinary.input.motion.button.TouchButtonTurnLeftResource
% import org.allbinary.input.motion.button.TouchButtonTurnRightResource
% import org.allbinary.input.motion.button.TouchButtonUpResource
% import org.allbinary.logic.system.os.OperatingSystemFactory

-module('TouchButtonAndroidResources').
-allbinary_package('org.allbinary.android.input.motion.button').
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
        ResourceUtil = 'ResourceUtil':getInstance(),
        AndroidResources = 'AndroidResources':getInstance(),
        RESOURCE_STRING_ARRAY = array:from_list(['TouchButtonBlankResource':getInstance(), 'TouchButtonGenericActionResource':getInstance(), 'TouchButtonStartResource':getInstance(), 'TouchButtonUpResource':getInstance(), 'TouchButtonDownResource':getInstance(), 'TouchButtonTurnLeftResource':getInstance(), 'TouchButtonTurnRightResource':getInstance(), 'TouchButtonStrafeLeftResource':getInstance(), 'TouchButtonStrafeRightResource':getInstance()]),
        erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:new(array:size(RESOURCE_STRING_ARRAY), {default, 0})),
        case (erlang:get({'CommonButtons':getInstance(), 'STANDARD_BUTTON_SIZE'}) =:= 128) of
            true ->
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(0, erlang:get({erlang:get({AndroidResources, raw}), touch_button_128_by_128}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(1, erlang:get({erlang:get({AndroidResources, raw}), touch_button_generic_action_128_by_128}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(2, erlang:get({erlang:get({AndroidResources, raw}), touch_button_start_128_by_128}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(3, erlang:get({erlang:get({AndroidResources, raw}), touch_button_up_arrow_128_by_128}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(4, erlang:get({erlang:get({AndroidResources, raw}), touch_button_down_arrow_128_by_128}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(5, erlang:get({erlang:get({AndroidResources, raw}), touch_button_turn_left_arrow_128_by_128}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(6, erlang:get({erlang:get({AndroidResources, raw}), touch_button_turn_right_arrow_128_by_128}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(7, erlang:get({erlang:get({AndroidResources, raw}), touch_button_strafe_left_arrow_128_by_128}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(8, erlang:get({erlang:get({AndroidResources, raw}), touch_button_strafe_right_arrow_128_by_128}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            case (fun(Target_N67402) -> (erlang:get({Target_N67402, '$class'})):isOverScan(Target_N67402) end)((fun(Target_N67409) -> (erlang:get({Target_N67409, '$class'})):getOperatingSystemInstance(Target_N67409) end)('OperatingSystemFactory':getInstance())) of
                true ->
                (erlang:get({ResourceUtil, '$class'})):addResource(ResourceUtil, erlang:get({array:get(2, RESOURCE_STRING_ARRAY), 'HINT'}), allbinary_java:to_string(erlang:get({erlang:get({AndroidResources, raw}), ouya_o})));
                false -> ok
            end;
            false ->
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(0, erlang:get({erlang:get({AndroidResources, raw}), touch_button_64_by_64}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(1, erlang:get({erlang:get({AndroidResources, raw}), touch_button_generic_action_64_by_64}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(2, erlang:get({erlang:get({AndroidResources, raw}), touch_button_start_64_by_64}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(3, erlang:get({erlang:get({AndroidResources, raw}), touch_button_up_arrow_64_by_64}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(4, erlang:get({erlang:get({AndroidResources, raw}), touch_button_down_arrow_64_by_64}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(5, erlang:get({erlang:get({AndroidResources, raw}), touch_button_turn_left_arrow_64_by_64}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(6, erlang:get({erlang:get({AndroidResources, raw}), touch_button_turn_right_arrow_64_by_64}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(7, erlang:get({erlang:get({AndroidResources, raw}), touch_button_strafe_left_arrow_64_by_64}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))),
            erlang:put({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}, array:set(8, erlang:get({erlang:get({AndroidResources, raw}), touch_button_strafe_right_arrow_64_by_64}), erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'})))
        end,
        lists:foreach(fun(Index) ->
            (erlang:get({ResourceUtil, '$class'})):addResource(ResourceUtil, erlang:get({array:get(Index, RESOURCE_STRING_ARRAY), 'RESOURCE'}), allbinary_java:to_string(array:get(Index, erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'}))))
        end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N66101', 'RESOURCE_ARRAY'})) - 1)).

