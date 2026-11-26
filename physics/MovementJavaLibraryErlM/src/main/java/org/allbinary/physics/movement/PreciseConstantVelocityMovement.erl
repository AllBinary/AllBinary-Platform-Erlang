% Generated Code Do Not Modify
% package org.allbinary.physics.movement
% import org.allbinary.game.layer.AllBinaryGameLayer
% import org.allbinary.game.physics.velocity.BasicVelocityProperties
% import org.allbinary.logic.math.BasicDecimal
% import org.allbinary.logic.math.MathUtil
% import org.allbinary.logic.math.ScaleFactorFactory

-module('PreciseConstantVelocityMovement').
-allbinary_package('org.allbinary.physics.movement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicConstantVelocityMovement']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicConstantVelocityMovement', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, accumulatedX, 0),
    allbinary_java:init_field(This, accumulatedY, 0),
    allbinary_java:init_field(This, accumulatedZ, 0),
    erlang:put({This, factorValue}, erlang:get({'ScaleFactorFactory':getInstance(), 'DEFAULT_SCALE_VALUE'})),
    ok.


new(BasicDecimal, VelocityProperties) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicDecimal, VelocityProperties),
    This.

'$init'(This, BasicDecimal, VelocityProperties) ->
        'BasicConstantVelocityMovement':'$init'(This, BasicDecimal, VelocityProperties),
        init_fields(This).

init(This, SpeedBasicDecimal, Angle, OtherAngle) when is_integer(Angle), is_integer(OtherAngle) ->
        ok;
init(This, Argument1, Argument2, Argument3) ->
    'BasicConstantVelocityMovement':init(This, Argument1, Argument2, Argument3).

% throws Exception
process(This, Layer) ->
        MathUtil = 'MathUtil':getInstance(),
        VelocityProperties = (erlang:get({This, '$class'})):getVelocityProperties(This),
        erlang:put({This, accumulatedX}, trunc(((erlang:get({This, accumulatedX}) + (fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):getUnscaled(Target_N66215) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties)))))),
        erlang:put({This, accumulatedY}, trunc(((erlang:get({This, accumulatedY}) + (fun(Target_N66287) -> (erlang:get({Target_N66287, '$class'})):getUnscaled(Target_N66287) end)((erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties)))))),
        erlang:put({This, accumulatedZ}, trunc(((erlang:get({This, accumulatedZ}) + (fun(Target_N66359) -> (erlang:get({Target_N66359, '$class'})):getUnscaled(Target_N66359) end)((erlang:get({VelocityProperties, '$class'})):getVelocityZBasicDecimalP(VelocityProperties)))))),
        (erlang:get({Layer, '$class'})):moveDXYZ(Layer, (erlang:get({This, accumulatedX}) div erlang:get({This, factorValue})), (erlang:get({This, accumulatedY}) div erlang:get({This, factorValue})), (erlang:get({This, accumulatedZ}) div erlang:get({This, factorValue}))),
        case ((erlang:get({MathUtil, '$class'})):abs(MathUtil, erlang:get({This, accumulatedX})) > erlang:get({This, factorValue})) of
            true ->
            erlang:put({This, accumulatedX}, 0);
            false -> ok
        end,
        case ((erlang:get({MathUtil, '$class'})):abs(MathUtil, erlang:get({This, accumulatedY})) > erlang:get({This, factorValue})) of
            true ->
            erlang:put({This, accumulatedY}, 0);
            false -> ok
        end,
        case ((erlang:get({MathUtil, '$class'})):abs(MathUtil, erlang:get({This, accumulatedZ})) > erlang:get({This, factorValue})) of
            true ->
            erlang:put({This, accumulatedZ}, 0);
            false -> ok
        end.

