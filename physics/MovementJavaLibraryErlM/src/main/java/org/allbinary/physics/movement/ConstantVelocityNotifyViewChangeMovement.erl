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
% import org.allbinary.game.physics.velocity.BasicVelocityProperties
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.math.BasicDecimal
% import org.allbinary.logic.math.vector.AxisMathVectorUtil
% import org.allbinary.math.AngleFactory

-module('ConstantVelocityNotifyViewChangeMovement').
-allbinary_package('org.allbinary.physics.movement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Movement']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Movement', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, basicVelocityProperties, undefined),
    allbinary_java:init_field(This, speedBasicDecimal, undefined),
    erlang:put({This, axisMathVectorUtil}, 'AxisMathVectorUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Movement':'$init'(This),
    init_fields(This),
        erlang:put({This, speedBasicDecimal}, erlang:get(allbinary_java:static_key('BasicDecimal', 'ZERO_BIGDECIMAL'))),
        erlang:put({This, basicVelocityProperties}, 'BasicVelocityProperties':new()).

init(This, SpeedBasicDecimal, Angle, OtherAngle) when is_integer(Angle), is_integer(OtherAngle) ->
        erlang:put({This, speedBasicDecimal}, SpeedBasicDecimal),
        AngleFactory = 'AngleFactory':getInstance(),
        (fun(Target_N66060) -> (erlang:get({Target_N66060, '$class'})):setVelocityWithBigDecimal(Target_N66060, SpeedBasicDecimal, (erlang:get({AngleFactory, '$class'})):getAt(AngleFactory, Angle), (erlang:get({AngleFactory, '$class'})):getAt(AngleFactory, OtherAngle)) end)(erlang:get({This, basicVelocityProperties}));
init(This, Argument1, Argument2, Argument3) ->
    'Movement':init(This, Argument1, Argument2, Argument3).

moveOutsideRadius(This, Layer, Radius, Angle, OtherAngle) when is_integer(Radius), is_integer(Angle), is_integer(OtherAngle) ->
        ScaleFactorValue = (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):getScaledFactorValue(Target_N66259) end)(erlang:get({This, speedBasicDecimal})),
        XVector = trunc((allbinary_java:divide((fun(Target_N66311) -> (erlang:get({Target_N66311, '$class'})):calculateX(Target_N66311, Radius, Angle) end)(erlang:get({This, axisMathVectorUtil})), ScaleFactorValue))),
        YVector = trunc((allbinary_java:divide((fun(Target_N66397) -> (erlang:get({Target_N66397, '$class'})):calculateY(Target_N66397, Radius, Angle) end)(erlang:get({This, axisMathVectorUtil})), ScaleFactorValue))),
        ZVector = trunc((allbinary_java:divide((fun(Target_N66483) -> (erlang:get({Target_N66483, '$class'})):calculateZ(Target_N66483, Radius, OtherAngle) end)(erlang:get({This, axisMathVectorUtil})), ScaleFactorValue))),
        (erlang:get({Layer, '$class'})):moveDXYZ(Layer, XVector, YVector, ZVector);
moveOutsideRadius(This, Argument1, Argument2, Argument3, Argument4) ->
    'Movement':moveOutsideRadius(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
process(This, Layer) ->
        X = (fun(Target_N66690) -> (erlang:get({Target_N66690, '$class'})):getScaled(Target_N66690) end)((fun(Target_N66697) -> (erlang:get({Target_N66697, '$class'})):getVelocityXBasicDecimalP(Target_N66697) end)(erlang:get({This, basicVelocityProperties}))),
        Y = (fun(Target_N66740) -> (erlang:get({Target_N66740, '$class'})):getScaled(Target_N66740) end)((fun(Target_N66747) -> (erlang:get({Target_N66747, '$class'})):getVelocityYBasicDecimalP(Target_N66747) end)(erlang:get({This, basicVelocityProperties}))),
        Z = (fun(Target_N66790) -> (erlang:get({Target_N66790, '$class'})):getScaled(Target_N66790) end)((fun(Target_N66797) -> (erlang:get({Target_N66797, '$class'})):getVelocityZBasicDecimalP(Target_N66797) end)(erlang:get({This, basicVelocityProperties}))),
        (erlang:get({Layer, '$class'})):moveDXYZ(Layer, X, Y, Z),
        case (((X =/= 0) orelse (Y =/= 0)) orelse (Z =/= 0)) of
            true ->
            (erlang:get({Layer, '$class'})):onViewPositionChangeEvent(Layer);
            false -> ok
        end.

stop(This) ->
        (fun(Target_N67038) -> (erlang:get({Target_N67038, '$class'})):zero(Target_N67038) end)(erlang:get({This, basicVelocityProperties})).

