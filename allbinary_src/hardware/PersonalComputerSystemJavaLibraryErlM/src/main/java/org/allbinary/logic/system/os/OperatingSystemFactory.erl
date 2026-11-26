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
% package org.allbinary.logic.system.os
% import org.allbinary.logic.communication.log.Log
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.os.linux.LinuxOperatingSystemFactory
% import org.allbinary.logic.system.os.solaris.SolarisOperatingSystemFactory
% import org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory
% import org.allbinary.string.CommonStrings

-module('OperatingSystemFactory').
-allbinary_package('org.allbinary.logic.system.os').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OperatingSystemFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, genericOperatingSystem}, erlang:get(allbinary_java:static_key('NoOperatingSystem', 'NO_OPERATING_SYSTEM'))),
    erlang:put({This, hasDetected}, false),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('OperatingSystemFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getOperatingSystemInstance(This) ->
        try
        try
            OperatingSystems = 'OperatingSystems':getInstance(),
            SystemProperties = 'SystemProperties':getInstance(),
            OsName = (erlang:get({SystemProperties, '$class'})):getName(SystemProperties),
            OsArch = (erlang:get({SystemProperties, '$class'})):getArch(SystemProperties),
            OsVersion = (erlang:get({SystemProperties, '$class'})):getVersion(SystemProperties),
            case (not erlang:get({This, hasDetected})) of
                true ->
                (fun(Target_N66583) -> (erlang:get({Target_N66583, '$class'})):putF(Target_N66583, allbinary_java:string_concat(["osName: ", OsName]), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
                erlang:put({This, hasDetected}, true),
                case (allbinary_java:index_of(OsName, erlang:get({OperatingSystems, 'LINUX'})) >= 0) of
                    true ->
                    case (fun(Target_N67230) -> (erlang:get({Target_N67230, '$class'})):contains(Target_N67230, erlang:get({'LogConfigTypeFactory':getInstance(), 'FACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N67289) -> (erlang:get({Target_N67289, '$class'})):putF(Target_N67289, "Found a Linux OS", This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    erlang:put({This, genericOperatingSystem}, (fun(Target_N67359) -> (erlang:get({Target_N67359, '$class'})):getOperatingSystemInstance(Target_N67359) end)('LinuxOperatingSystemFactory':getInstance()));
                    false ->
                    case (allbinary_java:index_of(OsName, erlang:get({OperatingSystems, 'WINDOWS'})) >= 0) of
                    true ->
                    case (fun(Target_N67064) -> (erlang:get({Target_N67064, '$class'})):contains(Target_N67064, erlang:get({'LogConfigTypeFactory':getInstance(), 'FACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N67123) -> (erlang:get({Target_N67123, '$class'})):putF(Target_N67123, "Found a Windows OS", This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    erlang:put({This, genericOperatingSystem}, (fun(Target_N67193) -> (erlang:get({Target_N67193, '$class'})):getOperatingSystemInstance(Target_N67193) end)('WindowsOperatingSystemFactory':getInstance()));
                    false ->
                    case (allbinary_java:index_of(OsName, erlang:get({OperatingSystems, 'SOLARIS'})) >= 0) of
                    true ->
                    case (fun(Target_N66898) -> (erlang:get({Target_N66898, '$class'})):contains(Target_N66898, erlang:get({'LogConfigTypeFactory':getInstance(), 'FACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N66957) -> (erlang:get({Target_N66957, '$class'})):putF(Target_N66957, "Found a Solaris OS", This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    erlang:put({This, genericOperatingSystem}, (fun(Target_N67027) -> (erlang:get({Target_N67027, '$class'})):getOperatingSystemInstance(Target_N67027) end)('SolarisOperatingSystemFactory':getInstance()));
                    false ->
                    erlang:error({'Exception', (fun(Target_N66831) -> (erlang:get({Target_N66831, '$class'})):toString(Target_N66831) end)((fun(Target_N66838) -> (erlang:get({Target_N66838, '$class'})):append(Target_N66838, OsName) end)((fun(Target_N66845) -> (erlang:get({Target_N66845, '$class'})):append(Target_N66845, "OS Not Supported: ") end)('StringMaker':new())))})
                end
                end
                end,
                Log = 'LogFactory':getInstanceF((fun(Target_N67416) -> (erlang:get({Target_N67416, '$class'})):toString(Target_N67416) end)((fun(Target_N67423) -> (erlang:get({Target_N67423, '$class'})):append(Target_N67423, (fun(Target_N67459) -> (erlang:get({Target_N67459, '$class'})):toString(Target_N67459, erlang:get({This, genericOperatingSystem})) end)('StringUtil':getInstance())) end)((fun(Target_N67430) -> (erlang:get({Target_N67430, '$class'})):append(Target_N67430, "OperatingSystem Info: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})),
                io:format("~ts~n", [allbinary_java:to_string((erlang:get({Log, '$class'})):toString(Log))]),
                (fun(Target_N67590) -> (erlang:get({Target_N67590, '$class'})):putL(Target_N67590, Log) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({This, genericOperatingSystem})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67654) -> (erlang:get({Target_N67654, '$class'})):contains(Target_N67654, erlang:get({'LogConfigTypeFactory':getInstance(), 'FACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67713) -> (erlang:get({Target_N67713, '$class'})):put(Target_N67713, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('NoOperatingSystem', 'NO_OPERATING_SYSTEM'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

