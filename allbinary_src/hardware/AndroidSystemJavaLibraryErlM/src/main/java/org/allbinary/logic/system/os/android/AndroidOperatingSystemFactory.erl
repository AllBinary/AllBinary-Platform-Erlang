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
% package org.allbinary.logic.system.os.android
% import org.allbinary.TsUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.NoOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystems
% import org.allbinary.logic.system.os.SystemProperties
% import org.allbinary.string.CommonStrings

-module('AndroidOperatingSystemFactory').
-allbinary_package('org.allbinary.logic.system.os.android').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AndroidOperatingSystemFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AndroidOperatingSystemFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getOperatingSystemInstance(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66039', 'GenericOperatingSystem'}, undefined),
            SystemProperties = 'SystemProperties':getInstance(),
            OsName = (erlang:get({SystemProperties, '$class'})):getName(SystemProperties),
            case ((fun(Target_N66182) -> (erlang:get({Target_N66182, '$class'})):compareTo(Target_N66182, OsName, erlang:get({'OperatingSystems':getInstance(), 'ANDROID'})) end)(erlang:get({This, tsUtil})) =:= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N66039', 'GenericOperatingSystem'}, 'AndroidOS':new());
                false ->
                case (fun(Target_N66249) -> (erlang:get({Target_N66249, '$class'})):isUnknownSpecificOSAllowed(Target_N66249) end)('OperatingSystems':getInstance()) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66039', 'GenericOperatingSystem'}, 'AndroidOS':new());
                    false ->
                    erlang:error({'Exception', allbinary_java:string_concat(["Specific Android OS Not Supported: ", OsName])})
                end
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66039', 'GenericOperatingSystem'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66469) -> (erlang:get({Target_N66469, '$class'})):put(Target_N66469, "Failed to get OperatingSystem returning NoOperatingSystem", This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', erlang:get(allbinary_java:static_key('NoOperatingSystem', 'NO_OPERATING_SYSTEM'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

