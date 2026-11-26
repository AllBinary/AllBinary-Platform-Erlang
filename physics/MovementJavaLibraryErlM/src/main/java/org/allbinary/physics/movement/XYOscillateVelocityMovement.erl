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
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.BasicDecimal

-module('XYOscillateVelocityMovement').
-allbinary_package('org.allbinary.physics.movement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicConstantVelocityMovement']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicConstantVelocityMovement', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, oscillateMin, 0),
    allbinary_java:init_field(This, oscillateMax, 0),
    allbinary_java:init_field(This, oscillate, 0),
    allbinary_java:init_field(This, oscillatePositive, false),
    ok.


new(SpeedBasicDecimal, OscillateMin, OscillateMax) when is_integer(OscillateMin), is_integer(OscillateMax) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SpeedBasicDecimal, OscillateMin, OscillateMax),
    This.

'$init'(This, SpeedBasicDecimal, OscillateMin, OscillateMax) when is_integer(OscillateMin), is_integer(OscillateMax) ->
        'BasicConstantVelocityMovement':'$init'(This, SpeedBasicDecimal, 'VelocityProperties':new(trunc((erlang:get({SpeedBasicDecimal, '$class'})):getUnscaled(SpeedBasicDecimal)), trunc((erlang:get({SpeedBasicDecimal, '$class'})):getUnscaled(SpeedBasicDecimal)))),
        init_fields(This),
        erlang:put({This, oscillateMin}, OscillateMin),
        erlang:put({This, oscillateMax}, OscillateMax).

% throws Exception
process(This, Layer) ->
        'BasicConstantVelocityMovement':process(This, Layer),
        case (erlang:get({This, oscillate}) < erlang:get({This, oscillateMin})) of
            true ->
            erlang:put({This, oscillatePositive}, true),
            (fun(Target_N66192) -> (erlang:get({Target_N66192, '$class'})):addint(Target_N66192, 3000) end)((fun(Target_N66199) -> (erlang:get({Target_N66199, '$class'})):getVelocityYBasicDecimalP(Target_N66199) end)((erlang:get({This, '$class'})):getVelocityProperties(This)));
            false ->
            case (erlang:get({This, oscillate}) > erlang:get({This, oscillateMax})) of
            true ->
            erlang:put({This, oscillatePositive}, false),
            (fun(Target_N66122) -> (erlang:get({Target_N66122, '$class'})):subtractint(Target_N66122, 3000) end)((fun(Target_N66129) -> (erlang:get({Target_N66129, '$class'})):getVelocityYBasicDecimalP(Target_N66129) end)((erlang:get({This, '$class'})):getVelocityProperties(This)));
            false -> ok
        end
        end,
        case erlang:get({This, oscillatePositive}) of
            true ->
            erlang:put({This, oscillate}, erlang:get({This, oscillate}) + 1),
            (fun(Target_N66337) -> (erlang:get({Target_N66337, '$class'})):addint(Target_N66337, 5000) end)((fun(Target_N66344) -> (erlang:get({Target_N66344, '$class'})):getVelocityXBasicDecimalP(Target_N66344) end)((erlang:get({This, '$class'})):getVelocityProperties(This)));
            false ->
            erlang:put({This, oscillate}, erlang:get({This, oscillate}) - 1),
            (fun(Target_N66272) -> (erlang:get({Target_N66272, '$class'})):subtractint(Target_N66272, 5000) end)((fun(Target_N66279) -> (erlang:get({Target_N66279, '$class'})):getVelocityXBasicDecimalP(Target_N66279) end)((erlang:get({This, '$class'})):getVelocityProperties(This)))
        end.

