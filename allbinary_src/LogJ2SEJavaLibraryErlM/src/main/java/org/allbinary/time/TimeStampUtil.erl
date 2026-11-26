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
% import java.text.SimpleDateFormat
% import java.util.Calendar
% import java.util.Date

-module('TimeStampUtil').
-allbinary_package('org.allbinary.time').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TimeStampUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, simpleDataFormat}, 'SimpleDateFormat':new("yyyy-MM-dd HH:mm:ss.SSS")),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TimeStampUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getAsString(This) ->
        Calendar = 'JavaCalendar':getInstance(),
        Date = (erlang:get({Calendar, '$class'})):getTime(Calendar),
        (fun(Target_N65932) -> (erlang:get({Target_N65932, '$class'})):format(Target_N65932, Date) end)(erlang:get({This, simpleDataFormat})).

