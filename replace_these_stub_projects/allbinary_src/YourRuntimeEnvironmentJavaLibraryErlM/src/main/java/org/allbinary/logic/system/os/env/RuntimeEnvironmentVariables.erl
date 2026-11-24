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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getTest1(This) ->
        'System':getProperty("java.java.home").

getVariable(This, Var) when (is_list(Var) orelse Var =:= undefined) ->
        EnvironmentVariables = (get({This, '$class'})):get(This),
        (get({EnvironmentVariables, '$class'})):getProperty(EnvironmentVariables, Var).

get(This) ->
        try
        try
            put({local, process}, undefined),
            EnvironmentVariables = 'Properties':new(),
            OperatingSystemInterface = (fun(Target_N66304) -> (get({Target_N66304, '$class'})):getOperatingSystemInstance(Target_N66304) end)('OperatingSystemFactory':getInstance()),
            OsName = (get({OperatingSystemInterface, '$class'})):getName(OperatingSystemInterface),
            LinuxCommand = "env",
            WindowsCommand = "cmd.exe /c set",
            SolarisCommand = LinuxCommand,
            OperatingSystems = 'OperatingSystems':getInstance(),
            case ((get({OsName, '$class'})):compareTo(OsName, get({OperatingSystems, 'LINUX'})) =:= 0) of
                true ->
                put({local, process}, (fun(Target_N66831) -> (get({Target_N66831, '$class'})):exec(Target_N66831, LinuxCommand) end)('Runtime':getRuntime()));
                false ->
                case (allbinary_java:index_of(OsName, get({OperatingSystems, 'WINDOWS'})) >= 0) of
                true ->
                put({local, process}, (fun(Target_N66771) -> (get({Target_N66771, '$class'})):exec(Target_N66771, WindowsCommand) end)('Runtime':getRuntime()));
                false ->
                case ((get({OsName, '$class'})):compareTo(OsName, get({OperatingSystems, 'SOLARIS'})) =:= 0) of
                true ->
                put({local, process}, (fun(Target_N66711) -> (get({Target_N66711, '$class'})):exec(Target_N66711, SolarisCommand) end)('Runtime':getRuntime()));
                false ->
                erlang:error({'Exception'})
            end
            end
            end,
            ProcessInputStreamReader = 'InputStreamReader':new((get({get({local, process}), '$class'})):getInputStream(get({local, process}))),
            BufferedReader = 'BufferedReader':new(ProcessInputStreamReader),
            put({local, keyValuePair}, undefined),
            (fun Loop() -> case ((begin put({local, keyValuePair}, (get({BufferedReader, '$class'})):readLine(BufferedReader)), get({local, keyValuePair}) end) =/= undefined) of true ->
                Index = allbinary_java:index_of(get({local, keyValuePair}), $=),
                Key = string:slice(get({local, keyValuePair}), 0, (Index) - (0)),
                Value = string:slice(get({local, keyValuePair}), (Index + 1)),
                (get({EnvironmentVariables, '$class'})):put(EnvironmentVariables, Key, Value),
                Loop();
            false -> ok end end)(),
            throw({'$return', EnvironmentVariables})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67291) -> (get({Target_N67291, '$class'})):contains(Target_N67291, get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "get()", E);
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
            case (fun(Target_N67528) -> (get({Target_N67528, '$class'})):contains(Target_N67528, get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getTempDir()", E);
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
            case (fun(Target_N67765) -> (get({Target_N67765, '$class'})):contains(Target_N67765, get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getLibraryPath()", E);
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
            case (fun(Target_N68002) -> (get({Target_N68002, '$class'})):contains(Target_N68002, get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getClassPath()", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateLibraryPath(This, LibPath) when (is_list(LibPath) orelse LibPath =:= undefined) ->
        try
            ExistingPath = (get({This, '$class'})):getLibraryPath(This),
            'System':setProperty("java.library.path", allbinary_java:string_concat([allbinary_java:string_concat([LibPath, ":"]), ExistingPath]))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68307) -> (get({Target_N68307, '$class'})):contains(Target_N68307, get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "updateLibraryPath()", E);
                false -> ok
            end
        end.

getUserHome(This) ->
        try
        try
            throw({'$return', 'System':getProperty("user.home")})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68557) -> (get({Target_N68557, '$class'})):contains(Target_N68557, get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getUserHome()", E);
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
            case (fun(Target_N68794) -> (get({Target_N68794, '$class'})):contains(Target_N68794, get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getUserDir()", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

set(This) ->
        try
            ok
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69000) -> (get({Target_N69000, '$class'})):contains(Target_N69000, get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "get()", E);
                false -> ok
            end
        end.

setVariable(This, Var, Val) when (is_list(Var) orelse Var =:= undefined), (is_list(Val) orelse Val =:= undefined) ->
        try
            put({local, process}, undefined),
            OperatingSystemInterface = (fun(Target_N69222) -> (get({Target_N69222, '$class'})):getOperatingSystemInstance(Target_N69222) end)('OperatingSystemFactory':getInstance()),
            OperatingSystems = 'OperatingSystems':getInstance(),
            OsName = (get({OperatingSystemInterface, '$class'})):getName(OperatingSystemInterface),
            WindowsCommand = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["cmd.exe /c set", Var]), "="]), Val]),
            case ((get({OsName, '$class'})):compareTo(OsName, get({OperatingSystems, 'LINUX'})) =:= 0) of
                true ->
                erlang:error({'Exception'});
                false ->
                case (allbinary_java:index_of(OsName, get({OperatingSystems, 'WINDOWS'})) >= 0) of
                true ->
                put({local, process}, (fun(Target_N69626) -> (get({Target_N69626, '$class'})):exec(Target_N69626, WindowsCommand) end)('Runtime':getRuntime()));
                false ->
                case ((get({OsName, '$class'})):compareTo(OsName, get({OperatingSystems, 'SOLARIS'})) =:= 0) of
                true ->
                erlang:error({'Exception'});
                false ->
                erlang:error({'Exception'})
            end
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69709) -> (get({Target_N69709, '$class'})):contains(Target_N69709, get({'LogConfigTypeFactory':getInstance(), 'OSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "setVariable()", E);
                false -> ok
            end
        end.

