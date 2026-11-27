% Generated Code Do Not Modify
% package org.allbinary.time.TimeTypeTest
% import java.util.Calendar
% import org.junit.jupiter.api.Assertions
% import org.junit.jupiter.api.DisplayName
% import org.junit.jupiter.api.Test
% import org.allbinary.time.TimeTypeTest

-module('TestableTimeTypeUtil').
-allbinary_package('org.allbinary.time.TimeTypeTest').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TimeTypeUtil']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TimeTypeUtil', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, hour, 0),
    ok.


new(Hour) when is_integer(Hour) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hour),
    This.

'$init'(This, Hour) when is_integer(Hour) ->
    'TimeTypeUtil':'$init'(This),
    init_fields(This),
        erlang:put({This, hour}, Hour).

getHourOfDay(This) ->
        erlang:get({This, hour}).

