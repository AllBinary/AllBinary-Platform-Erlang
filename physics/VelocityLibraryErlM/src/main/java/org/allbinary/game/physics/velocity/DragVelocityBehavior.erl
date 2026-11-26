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
% import org.allbinary.logic.math.BasicDecimal

-module('DragVelocityBehavior').
-allbinary_package('org.allbinary.game.physics.velocity').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['VelocityBehaviorBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('VelocityBehaviorBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'DragVelocityBehavior':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'VelocityBehaviorBase':'$init'(This),
    init_fields(This).


reduce(This, VelocityProperties, Nominator, Denominator) when is_integer(Nominator), is_integer(Denominator) ->
        case ((fun(Target_N65702) -> (erlang:get({Target_N65702, '$class'})):getUnscaled(Target_N65702) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties)) =/= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N65687', basicDecimal}, (erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties)),
            (fun(Target_N65789) -> (erlang:get({Target_N65789, '$class'})):multiplyint(Target_N65789, Nominator) end)(erlang:get({local, ?MODULE, 'N65687', basicDecimal})),
            (fun(Target_N65820) -> (erlang:get({Target_N65820, '$class'})):divideint(Target_N65820, Denominator) end)(erlang:get({local, ?MODULE, 'N65687', basicDecimal}));
            false -> ok
        end,
        case ((fun(Target_N65862) -> (erlang:get({Target_N65862, '$class'})):getUnscaled(Target_N65862) end)((erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties)) =/= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N65687', basicDecimal}, (erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties)),
            (fun(Target_N65949) -> (erlang:get({Target_N65949, '$class'})):multiplyint(Target_N65949, Nominator) end)(erlang:get({local, ?MODULE, 'N65687', basicDecimal})),
            (fun(Target_N65980) -> (erlang:get({Target_N65980, '$class'})):divideint(Target_N65980, Denominator) end)(erlang:get({local, ?MODULE, 'N65687', basicDecimal}));
            false -> ok
        end;
reduce(This, Argument1, Argument2, Argument3) ->
    'VelocityBehaviorBase':reduce(This, Argument1, Argument2, Argument3).

reduceX(This, VelocityProperties, Nominator, Denominator) when is_integer(Nominator), is_integer(Denominator) ->
        BasicDecimal = (erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties),
        case ((erlang:get({BasicDecimal, '$class'})):getUnscaled(BasicDecimal) =/= 0) of
            true ->
            (erlang:get({BasicDecimal, '$class'})):multiplyint(BasicDecimal, Nominator),
            (erlang:get({BasicDecimal, '$class'})):divideint(BasicDecimal, Denominator);
            false -> ok
        end;
reduceX(This, Argument1, Argument2, Argument3) ->
    'VelocityBehaviorBase':reduceX(This, Argument1, Argument2, Argument3).

reduceY(This, VelocityProperties, Nominator, Denominator) when is_integer(Nominator), is_integer(Denominator) ->
        case ((fun(Target_N66372) -> (erlang:get({Target_N66372, '$class'})):getUnscaled(Target_N66372) end)((erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties)) =/= 0) of
            true ->
            BasicDecimal = (erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties),
            (erlang:get({BasicDecimal, '$class'})):multiplyint(BasicDecimal, Nominator),
            (erlang:get({BasicDecimal, '$class'})):divideint(BasicDecimal, Denominator);
            false -> ok
        end;
reduceY(This, Argument1, Argument2, Argument3) ->
    'VelocityBehaviorBase':reduceY(This, Argument1, Argument2, Argument3).

