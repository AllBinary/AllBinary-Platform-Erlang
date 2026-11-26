% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.behavior.topview
% import org.allbinary.game.layer.behavior.GameLayerBehavior
% import org.allbinary.game.physics.acceleration.BasicAccelerationProperties
% import org.allbinary.game.physics.velocity.VelocityProperties

-module('TopViewGameLayerBehavior').
-allbinary_package('org.allbinary.game.behavior.topview').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameLayerBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameLayerBehavior', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, maxGravityActionIndex, 0),
    erlang:put({This, isJumpAction}, true),
    erlang:put({This, isJumpOver}, false),
    erlang:put({This, isFallingWithoutJumpAttempt}, false),
    erlang:put({This, gravityActionIndex}, 0),
    ok.


new(MaxGravityActionIndex) when is_integer(MaxGravityActionIndex) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MaxGravityActionIndex),
    This.

'$init'(This, MaxGravityActionIndex) when is_integer(MaxGravityActionIndex) ->
    'GameLayerBehavior':'$init'(This),
    init_fields(This),
        erlang:put({This, maxGravityActionIndex}, MaxGravityActionIndex).

gravity(This) ->
        case (erlang:get({This, gravityActionIndex}) =:= 0) of
            true ->
            erlang:put({This, gravityActionIndex}, erlang:get({This, gravityActionIndex}) + 1),
            erlang:put({This, isFallingWithoutJumpAttempt}, true);
            false -> ok
        end.

land(This, VelocityProperties) ->
        (fun(Target_N66050) -> (erlang:get({Target_N66050, '$class'})):setint(Target_N66050, 0) end)((erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties)),
        (erlang:get({This, '$class'})):landReset(This).

landReset(This) ->
        erlang:put({This, gravityActionIndex}, 0),
        erlang:put({This, isFallingWithoutJumpAttempt}, false),
        erlang:put({This, isJumpAction}, true),
        erlang:put({This, isJumpOver}, false).

up(This, VelocityProperties, Acceleration, JumpBehavior, AccelerationMultiplier) when is_integer(AccelerationMultiplier) ->
        case (not erlang:get({This, isJumpOver})) of
            true ->
            case (erlang:get({This, gravityActionIndex}) < erlang:get({This, maxGravityActionIndex})) of
                true ->
                Acceleration2 = ((-(erlang:get({Acceleration, '$class'})):getForward(Acceleration)) * AccelerationMultiplier),
                (fun(Target_N66406) -> (erlang:get({Target_N66406, '$class'})):addint(Target_N66406, Acceleration2) end)((erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties)),
                (erlang:get({VelocityProperties, '$class'})):limitXYToForwardAndReverseMaxVelocity(VelocityProperties),
                erlang:put({This, gravityActionIndex}, erlang:get({This, gravityActionIndex}) + 1);
                false ->
                ok
            end;
            false ->
            ok
        end,
        case erlang:get({This, isJumpAction}) of
            true ->
            (erlang:get({JumpBehavior, '$class'})):process(JumpBehavior),
            erlang:put({This, isJumpAction}, false);
            false -> ok
        end;
up(This, Argument1, Argument2, Argument3, Argument4) ->
    'GameLayerBehavior':up(This, Argument1, Argument2, Argument3, Argument4).

inputFrames(This, VelocityProperties) ->
        case ((erlang:get({This, gravityActionIndex}) > 0) andalso ((fun(Target_N66721) -> (erlang:get({Target_N66721, '$class'})):getUnscaled(Target_N66721) end)((erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties)) > 0)) of
            true ->
            erlang:put({This, isJumpOver}, true);
            false -> ok
        end.

