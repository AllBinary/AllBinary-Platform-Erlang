% 
% AllBinary Open License Version 1 
% Copyright (c) 2019 AllBinary 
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
% package org.allbinary.android
% import java.util.List
% import android.app.ActivityManager
% import android.app.ActivityManager.RunningServiceInfo
% import android.content.ComponentName
% import android.content.Context
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.logic.communication.log.LogUtil

-module('AndroidServicesUtil').
-allbinary_package('org.allbinary.android').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AndroidServicesUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, resourceUtil}, 'ResourceUtil':getInstance()),
    erlang:put({This, 'SERVICE_LIMIT_MAX'}, 1000),
    erlang:put({This, 'IS_SERVICE_RUNNING'}, "isServiceRunning"),
    erlang:put({This, 'SERVICE_NOT_FOUND_RUNNING'}, "Service not found Running: "),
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
        erlang:get(allbinary_java:static_key('AndroidServicesUtil', instance)).

isServiceRunning(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        ActivityManager = (fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):getSystemService(Target_N66107, erlang:get(allbinary_java:static_key('Context', 'ACTIVITY_SERVICE'))) end)((fun(Target_N66114) -> (erlang:get({Target_N66114, '$class'})):getContext(Target_N66114) end)(erlang:get({This, resourceUtil}))),
        RunningServicesList = (erlang:get({ActivityManager, '$class'})):getRunningServices(ActivityManager, erlang:get({This, 'SERVICE_LIMIT_MAX'})),
        erlang:put({local, ?MODULE, 'N66078', runningServiceInfo}, undefined),
        erlang:put({local, ?MODULE, 'N66078', serviceComponent}, undefined),
        erlang:put({local, ?MODULE, 'N66078', serviceName}, undefined),
        Size = (erlang:get({RunningServicesList, '$class'})):size(RunningServicesList),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66078', runningServiceInfo}, (erlang:get({RunningServicesList, '$class'})):get(RunningServicesList, Index)),
            erlang:put({local, ?MODULE, 'N66078', serviceComponent}, erlang:get({erlang:get({local, ?MODULE, 'N66078', runningServiceInfo}), service})),
            erlang:put({local, ?MODULE, 'N66078', serviceName}, (fun(Target_N66484) -> (erlang:get({Target_N66484, '$class'})):toString(Target_N66484) end)(erlang:get({local, ?MODULE, 'N66078', serviceComponent}))),
            case (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66078', serviceName}), Name) >= 0) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (fun(Target_N66634) -> (erlang:get({Target_N66634, '$class'})):putF(Target_N66634, allbinary_java:string_concat([erlang:get({This, 'SERVICE_NOT_FOUND_RUNNING'}), Name]), This, erlang:get({This, 'IS_SERVICE_RUNNING'})) end)(erlang:get({This, logUtil})),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

