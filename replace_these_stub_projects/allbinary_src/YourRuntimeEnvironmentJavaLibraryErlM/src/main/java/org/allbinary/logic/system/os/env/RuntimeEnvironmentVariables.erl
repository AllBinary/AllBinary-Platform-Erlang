% Generated Code Do Not Modify
% package org.allbinary.logic.system.os.env
% import java.io.BufferedReader
% import java.io.InputStreamReader
% import java.util.Properties
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.logic.system.os.OperatingSystems
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('RuntimeEnvironmentVariables').
-allbinary_package('org.allbinary.logic.system.os.env').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getTest1(This) ->
        'System':getProperty("java.java.home").

getVariable(This, Var) when (is_list(Var) orelse Var =:= undefined) ->
        EnvironmentVariables = (erlang:get({This, '$class'})):get(This),
        (erlang:get({EnvironmentVariables, '$class'})):getProperty(EnvironmentVariables, Var).

get(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66211', process}, undefined),
            EnvironmentVariables = 'Properties':new(),
            OperatingSystemInterface = (fun(Target_N66304) -> (erlang:get({Target_N66304, '$class'})):getOperatingSystemInstance(Target_N66304) end)('OperatingSystemFactory':getInstance()),
            OsName = (erlang:get({OperatingSystemInterface, '$class'})):getName(OperatingSystemInterface),
            LinuxCommand = "env",
            WindowsCommand = "cmd.exe /c set",
            SolarisCommand = LinuxCommand,
            OperatingSystems = 'OperatingSystems':getInstance(),
            case ((erlang:get({OsName, '$class'})):compareTo(OsName, erlang:get({OperatingSystems, 'LINUX'})) =:= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N66211', process}, (fun(Target_N66831) -> (erlang:get({Target_N66831, '$class'})):exec(Target_N66831, LinuxCommand) end)('Runtime':getRuntime()));
                false ->
                case (allbinary_java:index_of(OsName, erlang:get({OperatingSystems, 'WINDOWS'})) >= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N66211', process}, (fun(Target_N66771) -> (erlang:get({Target_N66771, '$class'})):exec(Target_N66771, WindowsCommand) end)('Runtime':getRuntime()));
                false ->
                case ((erlang:get({OsName, '$class'})):compareTo(OsName, erlang:get({OperatingSystems, 'SOLARIS'})) =:= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N66211', process}, (fun(Target_N66711) -> (erlang:get({Target_N66711, '$class'})):exec(Target_N66711, SolarisCommand) end)('Runtime':getRuntime()));
                false ->
                erlang:error({'Exception'})
            end
            end
            end,
            ProcessInputStreamReader = 'InputStreamReader':new((fun(Target_N66895) -> (erlang:get({Target_N66895, '$class'})):getInputStream(Target_N66895) end)(erlang:get({local, ?MODULE, 'N66211', process}))),
            BufferedReader = 'BufferedReader':new(ProcessInputStreamReader),
            erlang:put({local, ?MODULE, 'N66211', keyValuePair}, undefined),
            (fun Loop() -> case ((begin erlang:put({local, ?MODULE, 'N66211', keyValuePair}, (erlang:get({BufferedReader, '$class'})):readLine(BufferedReader)), erlang:get({local, ?MODULE, 'N66211', keyValuePair}) end) =/= undefined) of true ->
                Index = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66211', keyValuePair}), $=),
                Key = string:slice(erlang:get({local, ?MODULE, 'N66211', keyValuePair}), 0, (Index) - (0)),
                Value = string:slice(erlang:get({local, ?MODULE, 'N66211', keyValuePair}), (Index + 1)),
                (erlang:get({EnvironmentVariables, '$class'})):put(EnvironmentVariables, Key, Value),
                Loop();
            false -> ok end end)(),
            throw({'$return', EnvironmentVariables})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67291) -> (erlang:get({Target_N67291, '$class'})):contains(Target_N67291, erlang:get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67350) -> (erlang:get({Target_N67350, '$class'})):put(Target_N67350, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "get()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getTempDir(This) ->
        try
        try
            throw({'$return', 'System':getProperty("java.io.tmpdir")})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67528) -> (erlang:get({Target_N67528, '$class'})):contains(Target_N67528, erlang:get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67587) -> (erlang:get({Target_N67587, '$class'})):put(Target_N67587, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getTempDir()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getLibraryPath(This) ->
        try
        try
            throw({'$return', 'System':getProperty("java.library.path")})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67765) -> (erlang:get({Target_N67765, '$class'})):contains(Target_N67765, erlang:get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67824) -> (erlang:get({Target_N67824, '$class'})):put(Target_N67824, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getLibraryPath()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getClassPath(This) ->
        try
        try
            throw({'$return', 'System':getProperty("java.class.path")})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68002) -> (erlang:get({Target_N68002, '$class'})):contains(Target_N68002, erlang:get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68061) -> (erlang:get({Target_N68061, '$class'})):put(Target_N68061, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getClassPath()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateLibraryPath(This, LibPath) when (is_list(LibPath) orelse LibPath =:= undefined) ->
        try
            ExistingPath = (erlang:get({This, '$class'})):getLibraryPath(This),
            'System':setProperty("java.library.path", allbinary_java:string_concat([allbinary_java:string_concat([LibPath, ":"]), ExistingPath]))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68307) -> (erlang:get({Target_N68307, '$class'})):contains(Target_N68307, erlang:get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68366) -> (erlang:get({Target_N68366, '$class'})):put(Target_N68366, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updateLibraryPath()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

getUserHome(This) ->
        try
        try
            throw({'$return', 'System':getProperty("user.home")})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68557) -> (erlang:get({Target_N68557, '$class'})):contains(Target_N68557, erlang:get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68616) -> (erlang:get({Target_N68616, '$class'})):put(Target_N68616, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getUserHome()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getUserDir(This) ->
        try
        try
            throw({'$return', 'System':getProperty("user.dir")})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68794) -> (erlang:get({Target_N68794, '$class'})):contains(Target_N68794, erlang:get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68853) -> (erlang:get({Target_N68853, '$class'})):put(Target_N68853, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getUserDir()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

set(This) ->
        try
            ok
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69000) -> (erlang:get({Target_N69000, '$class'})):contains(Target_N69000, erlang:get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69059) -> (erlang:get({Target_N69059, '$class'})):put(Target_N69059, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "get()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

setVariable(This, Var, Val) when (is_list(Var) orelse Var =:= undefined), (is_list(Val) orelse Val =:= undefined) ->
        try
            erlang:put({local, ?MODULE, 'N69168', process}, undefined),
            OperatingSystemInterface = (fun(Target_N69222) -> (erlang:get({Target_N69222, '$class'})):getOperatingSystemInstance(Target_N69222) end)('OperatingSystemFactory':getInstance()),
            OperatingSystems = 'OperatingSystems':getInstance(),
            OsName = (erlang:get({OperatingSystemInterface, '$class'})):getName(OperatingSystemInterface),
            WindowsCommand = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["cmd.exe /c set", Var]), "="]), Val]),
            case ((erlang:get({OsName, '$class'})):compareTo(OsName, erlang:get({OperatingSystems, 'LINUX'})) =:= 0) of
                true ->
                erlang:error({'Exception'});
                false ->
                case (allbinary_java:index_of(OsName, erlang:get({OperatingSystems, 'WINDOWS'})) >= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N69168', process}, (fun(Target_N69626) -> (erlang:get({Target_N69626, '$class'})):exec(Target_N69626, WindowsCommand) end)('Runtime':getRuntime()));
                false ->
                case ((erlang:get({OsName, '$class'})):compareTo(OsName, erlang:get({OperatingSystems, 'SOLARIS'})) =:= 0) of
                true ->
                erlang:error({'Exception'});
                false ->
                erlang:error({'Exception'})
            end
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69709) -> (erlang:get({Target_N69709, '$class'})):contains(Target_N69709, erlang:get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69768) -> (erlang:get({Target_N69768, '$class'})):put(Target_N69768, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setVariable()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

