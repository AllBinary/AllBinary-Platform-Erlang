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
% package org.allbinary.time
% import java.util.Calendar

-module('TimeUtil').
-allbinary_package('org.allbinary.time').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TimeUtil':new()),
    erlang:put({?MODULE, calendar}, 'JavaCalendar':getInstance()),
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
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('TimeUtil', instance)).

setCalendar(This, Calendar, YearString, MonthString, DayString, HourString) when (is_list(YearString) orelse YearString =:= undefined), (is_list(MonthString) orelse MonthString =:= undefined), (is_list(DayString) orelse DayString =:= undefined), (is_list(HourString) orelse HourString =:= undefined) ->
        Year = (erlang:get({YearString, '$class'})):intValue(YearString),
        Month = (erlang:get({MonthString, '$class'})):intValue(MonthString),
        Day = (erlang:get({DayString, '$class'})):intValue(DayString),
        Hour = (erlang:get({HourString, '$class'})):intValue(HourString),
        (erlang:get({Calendar, '$class'})):set(Calendar, Year, Month, Day, Hour, 0).

setCalendarWithTime(This, Calendar, YearString, MonthString, DayString, HourString, MinuteString, SecondString) when (is_list(YearString) orelse YearString =:= undefined), (is_list(MonthString) orelse MonthString =:= undefined), (is_list(DayString) orelse DayString =:= undefined), (is_list(HourString) orelse HourString =:= undefined), (is_list(MinuteString) orelse MinuteString =:= undefined), (is_list(SecondString) orelse SecondString =:= undefined) ->
        Year = (erlang:get({YearString, '$class'})):intValue(YearString),
        Month = (erlang:get({MonthString, '$class'})):intValue(MonthString),
        Day = (erlang:get({DayString, '$class'})):intValue(DayString),
        Hour = (erlang:get({HourString, '$class'})):intValue(HourString),
        Minute = (erlang:get({MinuteString, '$class'})):intValue(MinuteString),
        Second = (erlang:get({SecondString, '$class'})):intValue(SecondString),
        (erlang:get({Calendar, '$class'})):set(Calendar, Year, Month, Day, Hour, Minute, Second).

setExpirationCalendar(This, Calendar, YearsString, MonthsString, DaysString, HoursString, MinutesString, SecondsString) when (is_list(YearsString) orelse YearsString =:= undefined), (is_list(MonthsString) orelse MonthsString =:= undefined), (is_list(DaysString) orelse DaysString =:= undefined), (is_list(HoursString) orelse HoursString =:= undefined), (is_list(MinutesString) orelse MinutesString =:= undefined), (is_list(SecondsString) orelse SecondsString =:= undefined) ->
        Year = ((erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'YEAR'()) + (erlang:get({YearsString, '$class'})):intValue(YearsString)),
        Month = ((erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'MONTH'()) + (erlang:get({MonthsString, '$class'})):intValue(MonthsString)),
        Day = ((erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'DAY_OF_MONTH'()) + (erlang:get({DaysString, '$class'})):intValue(DaysString)),
        Hour = ((erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'HOUR'()) + (erlang:get({HoursString, '$class'})):intValue(HoursString)),
        Minute = ((erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'MINUTE'()) + (erlang:get({MinutesString, '$class'})):intValue(MinutesString)),
        Second = ((erlang:get({Calendar, '$class'})):get(Calendar, 'JavaCalendar':'SECOND'()) + (erlang:get({SecondsString, '$class'})):intValue(SecondsString)),
        (erlang:get({Calendar, '$class'})):set(Calendar, Year, Month, Day, Hour, Minute, Second).

getTotalTime(This, YearString, MonthString, DayString, HourString, MinuteString, SecondString) when (is_list(YearString) orelse YearString =:= undefined), (is_list(MonthString) orelse MonthString =:= undefined), (is_list(DayString) orelse DayString =:= undefined), (is_list(HourString) orelse HourString =:= undefined), (is_list(MinuteString) orelse MinuteString =:= undefined), (is_list(SecondString) orelse SecondString =:= undefined) ->
        Time = (fun(Target_N67487) -> (erlang:get({Target_N67487, '$class'})):getTimeInMillis(Target_N67487) end)(erlang:get(allbinary_java:static_key('TimeUtil', calendar))),
        (erlang:get({This, '$class'})):setExpirationCalendar(This, erlang:get(allbinary_java:static_key('TimeUtil', calendar)), YearString, MonthString, DayString, HourString, MinuteString, SecondString),
        TimeDelta = (fun(Target_N67616) -> (erlang:get({Target_N67616, '$class'})):getTimeInMillis(Target_N67616) end)(erlang:get(allbinary_java:static_key('TimeUtil', calendar))),
        (TimeDelta - Time).

