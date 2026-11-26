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
% package org.allbinary.physics.movement
% import org.allbinary.game.layer.AllBinaryGameLayer
% import org.allbinary.game.physics.acceleration.GravityUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.BasicDecimal

-module('CustomGravityConstantVelocityMovement').
-allbinary_package('org.allbinary.physics.movement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicConstantVelocityMovement']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicConstantVelocityMovement', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, customGravity, 0),
    erlang:put({This, gravityUtil}, 'GravityUtil':getInstance()),
    ok.


new(SpeedBasicDecimal, CustomGravity) when is_integer(CustomGravity) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SpeedBasicDecimal, CustomGravity),
    This.

'$init'(This, SpeedBasicDecimal, CustomGravity) when is_integer(CustomGravity) ->
        'BasicConstantVelocityMovement':'$init'(This, SpeedBasicDecimal, 'VelocityProperties':new(trunc((erlang:get({SpeedBasicDecimal, '$class'})):getUnscaled(SpeedBasicDecimal)), trunc((erlang:get({SpeedBasicDecimal, '$class'})):getUnscaled(SpeedBasicDecimal)))),
        init_fields(This),
        erlang:put({This, customGravity}, CustomGravity).

% throws Exception
process(This, Layer) ->
        'BasicConstantVelocityMovement':process(This, Layer),
        (fun(Target_N66003) -> (erlang:get({Target_N66003, '$class'})):process(Target_N66003, (erlang:get({This, '$class'})):getVelocityProperties(This), erlang:get({This, customGravity})) end)(erlang:get({This, gravityUtil})),
        VelocityProperties = (erlang:get({This, '$class'})):getVelocityProperties(This),
        (erlang:get({VelocityProperties, '$class'})):limitMaxYForwardVelocity(VelocityProperties).

