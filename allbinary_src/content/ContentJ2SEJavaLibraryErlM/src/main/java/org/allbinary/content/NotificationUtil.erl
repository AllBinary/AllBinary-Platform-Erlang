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
% package org.allbinary.content
% import javax.microedition.lcdui.Command
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.TsUtil

-module('NotificationUtil').
-allbinary_package('org.allbinary.content').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'NotificationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, notificationManager}, (fun(Target_N65721) -> (erlang:get({Target_N65721, '$class'})):getSystemService(Target_N65721, erlang:get(allbinary_java:static_key('Context', 'NOTIFICATION_SERVICE'))) end)((fun(Target_N65728) -> (erlang:get({Target_N65728, '$class'})):getContext(Target_N65728) end)('ResourceUtil':getInstance()))),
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
        erlang:get(allbinary_java:static_key('NotificationUtil', 'SINGLETON')).

notify(This, Command, Resource, Message) when (is_list(Resource) orelse Resource =:= undefined), (is_list(Message) orelse Message =:= undefined) ->
        Context = (fun(Target_N65869) -> (erlang:get({Target_N65869, '$class'})):getContext(Target_N65869) end)('ResourceUtil':getInstance()),
        Intent = (fun(Target_N65920) -> (erlang:get({Target_N65920, '$class'})):getIntent(Target_N65920, Command) end)('CommandUriAction':getInstance()),
        Integer = (fun(Target_N65982) -> (erlang:get({Target_N65982, '$class'})):getResourceId(Target_N65982, Resource) end)('ResourceUtil':getInstance()),
        Notification = 'Notification':new((erlang:get({Integer, '$class'})):intValue(Integer), Message, erlang:system_time(millisecond)),
        PendingIntent = 'PendingIntent':getActivity(Context, 0, Intent, 0),
        (erlang:get({Notification, '$class'})):setLatestEventInfo(Notification, Context, (erlang:get({Command, '$class'})):getLabel(Command), Message, PendingIntent),
        (fun(Target_N66255) -> (erlang:get({Target_N66255, '$class'})):notify(Target_N66255, (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):hashCode(Target_N66275, Command) end)('TsUtil':getInstance()), Notification) end)(erlang:get({This, notificationManager})).

