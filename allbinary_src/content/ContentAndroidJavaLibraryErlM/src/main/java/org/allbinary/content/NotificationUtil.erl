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
% import android.app.Notification
% import android.app.NotificationManager
% import android.app.PendingIntent
% import android.content.Context
% import android.content.Intent
% import org.allbinary.android.AndroidInfoFactory
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('NotificationUtil').
-allbinary_package('org.allbinary.content').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'NotificationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, notificationManager}, (fun(Target_N65936) -> (erlang:get({Target_N65936, '$class'})):getSystemService(Target_N65936, erlang:get(allbinary_java:static_key('Context', 'NOTIFICATION_SERVICE'))) end)((fun(Target_N65943) -> (erlang:get({Target_N65943, '$class'})):getContext(Target_N65943) end)('ResourceUtil':getInstance()))),
    allbinary_java:init_field(This, notificationBuilder, undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('NotificationUtil', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        SDK_VERSION = (fun(Target_N66125) -> (erlang:get({Target_N66125, '$class'})):getVersion(Target_N66125) end)('AndroidInfoFactory':getInstance()),
        case (SDK_VERSION > 22) of
            true ->
            erlang:put({This, notificationBuilder}, 'NotificationBuilderAPI23':new());
            false ->
            erlang:put({This, notificationBuilder}, erlang:get(allbinary_java:static_key('NotificationBuilder', 'NULL_NOTIFICATION_BUILDER')))
        end.

notify(This, Command, Resource, Message) when (is_list(Resource) orelse Resource =:= undefined), (is_list(Message) orelse Message =:= undefined) ->
        try
        Context = (fun(Target_N66304) -> (erlang:get({Target_N66304, '$class'})):getContext(Target_N66304) end)('ResourceUtil':getInstance()),
        Intent = (fun(Target_N66362) -> (erlang:get({Target_N66362, '$class'})):getIntent(Target_N66362, Command) end)('CommandUriAction':getInstance()),
        Integer = (fun(Target_N66431) -> (erlang:get({Target_N66431, '$class'})):getResourceId(Target_N66431, Resource) end)('ResourceUtil':getInstance()),
        FLAG_IMMUTABLE = (1 bsl 26),
        SDK_VERSION = (fun(Target_N66547) -> (erlang:get({Target_N66547, '$class'})):getVersion(Target_N66547) end)('AndroidInfoFactory':getInstance()),
        PendingIntent = 'PendingIntent':getActivity(Context, 0, Intent, case (SDK_VERSION > 22) of true -> FLAG_IMMUTABLE; false -> 0 end),
        case (erlang:get({This, notificationBuilder}) =:= undefined) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66769) -> (erlang:get({Target_N66769, '$class'})):putF(Target_N66769, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'NOT_IMPLEMENTED'})) end)(erlang:get({This, logUtil})),
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N66836) -> (erlang:get({Target_N66836, '$class'})):build(Target_N66836, Context, Command, Message, Integer, PendingIntent) end)(erlang:get({This, notificationBuilder}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

