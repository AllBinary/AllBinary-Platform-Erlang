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
% import org.allbinary.logic.math.BasicDecimal
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper

-module('DelayedConstantVelocityMovement').
-allbinary_package('org.allbinary.physics.movement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicConstantVelocityMovement']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicConstantVelocityMovement', Function, Arguments).

init_fields(This) ->
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(60)),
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
        case (fun(Target_N65964) -> (erlang:get({Target_N65964, '$class'})):isTime(Target_N65964, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            'BasicConstantVelocityMovement':process(This, Layer);
            false -> ok
        end.

