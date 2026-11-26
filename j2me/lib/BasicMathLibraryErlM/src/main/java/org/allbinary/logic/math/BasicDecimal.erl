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
% package org.allbinary.logic.math

-module('BasicDecimal').
-allbinary_package('org.allbinary.logic.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'ZERO_BIGDECIMAL'}, 'BasicDecimal':new(0)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, units, 0),
    allbinary_java:init_field(This, scaled, 0),
    erlang:put({This, factor}, erlang:get({'ScaleFactorFactory':getInstance(), 'DEFAULT_SCALE_FACTOR'})),
    erlang:put({This, factorValue}, erlang:get({'ScaleFactorFactory':getInstance(), 'DEFAULT_SCALE_VALUE'})),
    ok.


createBigDecimal(BigDecimal) ->
        'BasicDecimal':new((erlang:get({BigDecimal, '$class'})):getUnscaled(BigDecimal)).

new(Units) when is_integer(Units) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Units),
    This.

'$init'(This, Units) when is_integer(Units) ->
    init_fields(This),
        erlang:put({This, units}, Units),
        (erlang:get({This, '$class'})):updateScaled(This).

setint(This, Value) when is_integer(Value) ->
        erlang:put({This, units}, Value),
        (erlang:get({This, '$class'})):updateScaled(This).

setlong(This, Value) when is_integer(Value) ->
        erlang:put({This, units}, Value),
        (erlang:get({This, '$class'})):updateScaled(This).

set(This, BigDecimal) ->
        erlang:put({This, units}, (erlang:get({BigDecimal, '$class'})):getUnscaled(BigDecimal)),
        (erlang:get({This, '$class'})):updateScaled(This).

addint(This, Value) when is_integer(Value) ->
        erlang:put({This, units}, (erlang:get({This, units}) + Value)),
        (erlang:get({This, '$class'})):updateScaled(This).

addlong(This, Value) when is_integer(Value) ->
        erlang:put({This, units}, (erlang:get({This, units}) + Value)),
        (erlang:get({This, '$class'})):updateScaled(This).

add(This, BigDecimal) ->
        erlang:put({This, units}, (erlang:get({This, units}) + (erlang:get({BigDecimal, '$class'})):getUnscaled(BigDecimal))),
        (erlang:get({This, '$class'})):updateScaled(This).

subtractint(This, Value) when is_integer(Value) ->
        erlang:put({This, units}, (erlang:get({This, units}) - Value)),
        (erlang:get({This, '$class'})):updateScaled(This).

subtractlong(This, Value) when is_integer(Value) ->
        erlang:put({This, units}, (erlang:get({This, units}) - Value)),
        (erlang:get({This, '$class'})):updateScaled(This).

subtract(This, BigDecimal) ->
        erlang:put({This, units}, (erlang:get({This, units}) - (erlang:get({BigDecimal, '$class'})):getUnscaled(BigDecimal))),
        (erlang:get({This, '$class'})):updateScaled(This).

multiplyint(This, Value) when is_integer(Value) ->
        erlang:put({This, units}, (erlang:get({This, units}) * Value)),
        (erlang:get({This, '$class'})):updateScaled(This).

multiplylong(This, Value) when is_integer(Value) ->
        erlang:put({This, units}, (erlang:get({This, units}) * Value)),
        (erlang:get({This, '$class'})):updateScaled(This).

multiply(This, BigDecimal) ->
        erlang:put({This, units}, (erlang:get({This, units}) * (erlang:get({BigDecimal, '$class'})):getUnscaled(BigDecimal))),
        (erlang:get({This, '$class'})):updateScaled(This).

divideint(This, Value) when is_integer(Value) ->
        erlang:put({This, units}, (erlang:get({This, units}) div Value)),
        (erlang:get({This, '$class'})):updateScaled(This).

dividelong(This, Value) when is_integer(Value) ->
        erlang:put({This, units}, (erlang:get({This, units}) div Value)),
        (erlang:get({This, '$class'})):updateScaled(This).

divide(This, BigDecimal) ->
        erlang:put({This, units}, allbinary_java:divide(erlang:get({This, units}), (erlang:get({BigDecimal, '$class'})):getUnscaled(BigDecimal))),
        (erlang:get({This, '$class'})):updateScaled(This).

getUnscaled(This) ->
        erlang:get({This, units}).

updateScaled(This) ->
        erlang:put({This, scaled}, ((erlang:get({This, units}) div erlang:get({This, factorValue})))).

getScaled(This) ->
        erlang:get({This, scaled}).

toString(This) ->
        allbinary_java:to_string(erlang:get({This, units})).

getScaledFactor(This) ->
        erlang:get({This, factor}).

getScaledFactorValue(This) ->
        erlang:get({This, factorValue}).

