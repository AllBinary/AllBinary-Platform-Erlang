% Generated Code Do Not Modify
% package org.allbinary.time
% import java.util.Calendar
% import java.util.TimeZone

-module('TimeTypeUtil').
-allbinary_package('org.allbinary.time').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TimeTypeUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NIGHT'}, "Night"),
    erlang:put({This, 'DAY'}, "Day"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('TimeTypeUtil', instance)).

isNight(This) ->
        HoursOfDay = (erlang:get({This, '$class'})):getHourOfDay(This),
        ((HoursOfDay < 6) orelse (HoursOfDay > 18)).

getHourOfDay(This) ->
        Calendar = 'JavaCalendar':getInstance(),
        (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'HOUR_OF_DAY'()).

getNightOrDay(This) ->
        case (erlang:get({This, '$class'})):isNight(This) of true -> erlang:get({This, 'NIGHT'}); false -> erlang:get({This, 'DAY'}) end.

getHourOfDay(This, TimeInMillis) when is_integer(TimeInMillis) ->
        Calendar = 'JavaCalendar':getInstance(),
        (erlang:get({Calendar, '$class'})):setTimeInMillis(Calendar, TimeInMillis),
        (erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'HOUR_OF_DAY'()).

isNight(This, TimeInMillis) when is_integer(TimeInMillis) ->
        HoursOfDay = (erlang:get({This, '$class'})):getHourOfDay(This, TimeInMillis),
        ((HoursOfDay < 6) orelse (HoursOfDay > 18)).

getNightOrDay(This, TimeInMillis) when is_integer(TimeInMillis) ->
        case (erlang:get({This, '$class'})):isNight(This, TimeInMillis) of true -> erlang:get({This, 'NIGHT'}); false -> erlang:get({This, 'DAY'}) end.

