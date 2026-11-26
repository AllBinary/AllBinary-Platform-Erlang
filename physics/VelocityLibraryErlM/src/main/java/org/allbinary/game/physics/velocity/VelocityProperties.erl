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
% package org.allbinary.game.physics.velocity

-module('VelocityProperties').
-allbinary_package('org.allbinary.game.physics.velocity').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements VelocityInterface
-allbinary_super(['BasicVelocityProperties']).
-allbinary_implements(['VelocityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicVelocityProperties', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_VELOCITY_PROPERTIES'}, 'VelocityProperties':new(0, 0)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, maxForwardVelocity, 0),
    allbinary_java:init_field(This, maxReverseVelocity, 0),
    ok.


new(MaxForwardVelocity, MaxReverseVelocity) when is_integer(MaxForwardVelocity), is_integer(MaxReverseVelocity) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MaxForwardVelocity, MaxReverseVelocity),
    This.

'$init'(This, MaxForwardVelocity, MaxReverseVelocity) when is_integer(MaxForwardVelocity), is_integer(MaxReverseVelocity) ->
    'BasicVelocityProperties':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):setMaxForwardVelocity(This, MaxForwardVelocity),
        (erlang:get({This, '$class'})):setMaxReverseVelocity(This, MaxReverseVelocity).

getMaxForwardVelocity(This) ->
        erlang:get({This, maxForwardVelocity}).

setMaxForwardVelocity(This, MaxForwardVelocity) when is_integer(MaxForwardVelocity) ->
        erlang:put({This, maxForwardVelocity}, MaxForwardVelocity);
setMaxForwardVelocity(This, Argument1) ->
    'BasicVelocityProperties':setMaxForwardVelocity(This, Argument1).

getMaxReverseVelocity(This) ->
        erlang:get({This, maxReverseVelocity}).

setMaxReverseVelocity(This, MaxReverseVelocity) when is_integer(MaxReverseVelocity) ->
        erlang:put({This, maxReverseVelocity}, MaxReverseVelocity);
setMaxReverseVelocity(This, Argument1) ->
    'BasicVelocityProperties':setMaxReverseVelocity(This, Argument1).

limitMaxXYForwardVelocity(This) ->
        (erlang:get({This, '$class'})):limitMaxXYVelocity(This, (erlang:get({This, '$class'})):getMaxForwardVelocity(This)).

limitMaxXYReverseVelocity(This) ->
        (erlang:get({This, '$class'})):limitMaxXYVelocity(This, (erlang:get({This, '$class'})):getMaxReverseVelocity(This)).

limitMaxYForwardVelocity(This) ->
        (erlang:get({This, '$class'})):limitMaxYVelocity(This, (erlang:get({This, '$class'})):getMaxForwardVelocity(This)).

limitMaxYReverseVelocity(This) ->
        (erlang:get({This, '$class'})):limitMaxYVelocity(This, (erlang:get({This, '$class'})):getMaxReverseVelocity(This)).

limitMaxXForwardVelocity(This) ->
        (erlang:get({This, '$class'})):limitMaxXVelocity(This, (erlang:get({This, '$class'})):getMaxForwardVelocity(This)).

limitMaxXReverseVelocity(This) ->
        (erlang:get({This, '$class'})):limitMaxXVelocity(This, (erlang:get({This, '$class'})):getMaxReverseVelocity(This)).

isOverXYMaxForwardVelocity(This) ->
        (erlang:get({This, '$class'})):isOverXYMaxVelocity(This, (erlang:get({This, '$class'})):getMaxForwardVelocity(This)).

isOverXYMaxReverseVelocity(This) ->
        (erlang:get({This, '$class'})):isOverXYMaxVelocity(This, (erlang:get({This, '$class'})):getMaxReverseVelocity(This)).

limitXYToForwardAndReverseMaxVelocity(This) ->
        (erlang:get({This, '$class'})):limitMaxXYForwardVelocity(This),
        (erlang:get({This, '$class'})):limitMaxXYReverseVelocity(This).

limitMaxXYVelocity(This, MaxVelocity) when is_integer(MaxVelocity) ->
        (erlang:get({This, '$class'})):limitMaxXVelocity(This, MaxVelocity),
        (erlang:get({This, '$class'})):limitMaxYVelocity(This, MaxVelocity);
limitMaxXYVelocity(This, Argument1) ->
    'BasicVelocityProperties':limitMaxXYVelocity(This, Argument1).

limitMaxPositiveYVelocity(This, MaxVelocity) when is_integer(MaxVelocity) ->
        case ((fun(Target_N66744) -> (erlang:get({Target_N66744, '$class'})):getUnscaled(Target_N66744) end)(erlang:get({This, velocityYBasicDecimal})) > MaxVelocity) of
            true ->
            (fun(Target_N66780) -> (erlang:get({Target_N66780, '$class'})):setint(Target_N66780, MaxVelocity) end)(erlang:get({This, velocityYBasicDecimal}));
            false -> ok
        end;
limitMaxPositiveYVelocity(This, Argument1) ->
    'BasicVelocityProperties':limitMaxPositiveYVelocity(This, Argument1).

limitMaxNegativeYVelocity(This, MaxVelocity) when is_integer(MaxVelocity) ->
        case ((fun(Target_N66862) -> (erlang:get({Target_N66862, '$class'})):getUnscaled(Target_N66862) end)(erlang:get({This, velocityYBasicDecimal})) < (-MaxVelocity)) of
            true ->
            (fun(Target_N66903) -> (erlang:get({Target_N66903, '$class'})):setint(Target_N66903, (-MaxVelocity)) end)(erlang:get({This, velocityYBasicDecimal}));
            false -> ok
        end;
limitMaxNegativeYVelocity(This, Argument1) ->
    'BasicVelocityProperties':limitMaxNegativeYVelocity(This, Argument1).

limitMaxYVelocity(This, MaxVelocity) when is_integer(MaxVelocity) ->
        (erlang:get({This, '$class'})):limitMaxPositiveYVelocity(This, MaxVelocity),
        (erlang:get({This, '$class'})):limitMaxNegativeYVelocity(This, MaxVelocity);
limitMaxYVelocity(This, Argument1) ->
    'BasicVelocityProperties':limitMaxYVelocity(This, Argument1).

limitMaxXVelocity(This, MaxVelocity) when is_integer(MaxVelocity) ->
        case ((fun(Target_N67083) -> (erlang:get({Target_N67083, '$class'})):getUnscaled(Target_N67083) end)(erlang:get({This, velocityXBasicDecimal})) > MaxVelocity) of
            true ->
            (fun(Target_N67119) -> (erlang:get({Target_N67119, '$class'})):setint(Target_N67119, MaxVelocity) end)(erlang:get({This, velocityXBasicDecimal}));
            false -> ok
        end,
        case ((fun(Target_N67160) -> (erlang:get({Target_N67160, '$class'})):getUnscaled(Target_N67160) end)(erlang:get({This, velocityXBasicDecimal})) < (-MaxVelocity)) of
            true ->
            (fun(Target_N67201) -> (erlang:get({Target_N67201, '$class'})):setint(Target_N67201, (-MaxVelocity)) end)(erlang:get({This, velocityXBasicDecimal}));
            false -> ok
        end;
limitMaxXVelocity(This, Argument1) ->
    'BasicVelocityProperties':limitMaxXVelocity(This, Argument1).

isOverXYMaxVelocity(This, MaxVelocity) when is_integer(MaxVelocity) ->
        try
        case ((fun(Target_N67288) -> (erlang:get({Target_N67288, '$class'})):getUnscaled(Target_N67288) end)(erlang:get({This, velocityXBasicDecimal})) > MaxVelocity) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        case ((fun(Target_N67339) -> (erlang:get({Target_N67339, '$class'})):getUnscaled(Target_N67339) end)(erlang:get({This, velocityXBasicDecimal})) < (-MaxVelocity)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        case ((fun(Target_N67395) -> (erlang:get({Target_N67395, '$class'})):getUnscaled(Target_N67395) end)(erlang:get({This, velocityYBasicDecimal})) > MaxVelocity) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        case ((fun(Target_N67446) -> (erlang:get({Target_N67446, '$class'})):getUnscaled(Target_N67446) end)(erlang:get({This, velocityYBasicDecimal})) < (-MaxVelocity)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isOverXYMaxVelocity(This, Argument1) ->
    'BasicVelocityProperties':isOverXYMaxVelocity(This, Argument1).

setVelocityi(This, Magnitude, Angle, OtherAngle) when is_integer(Magnitude), is_integer(Angle), is_integer(OtherAngle) ->
        'BasicVelocityProperties':setVelocityi(This, Magnitude, Angle, OtherAngle),
        (erlang:get({This, '$class'})):limitXYToForwardAndReverseMaxVelocity(This);
setVelocityi(This, Argument1, Argument2, Argument3) ->
    'BasicVelocityProperties':setVelocityi(This, Argument1, Argument2, Argument3).

addVelocityi(This, Magnitude, Angle, OtherAngle) when is_integer(Magnitude), is_integer(Angle), is_integer(OtherAngle) ->
        'BasicVelocityProperties':addVelocityi(This, Magnitude, Angle, OtherAngle),
        (erlang:get({This, '$class'})):limitXYToForwardAndReverseMaxVelocity(This);
addVelocityi(This, Argument1, Argument2, Argument3) ->
    'BasicVelocityProperties':addVelocityi(This, Argument1, Argument2, Argument3).

