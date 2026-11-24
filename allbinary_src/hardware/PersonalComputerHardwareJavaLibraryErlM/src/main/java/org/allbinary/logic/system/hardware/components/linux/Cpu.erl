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
% package org.allbinary.logic.system.hardware.components.linux
% import java.io.FileReader
% import java.io.LineNumberReader
% import java.util.HashMap
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FilePathData
% import org.allbinary.logic.io.file.directory.SubDirectory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.hardware.components.interfaces.CpuInterface
% import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList

-module('Cpu').
-allbinary_package('org.allbinary.logic.system.hardware.components.linux').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CpuInterface
% implements HardwareComponentInterface
-allbinary_implements(['CpuInterface', 'HardwareComponentInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, 'CPUFILE'}, "/proc/cpuinfo"),
    allbinary_java:init_field(This, cpuHashMap, undefined),
    ok.


new(FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, FilePath),
    This.

'$init'(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
    init_fields(This),
        (get({This, '$class'})):init(This, FilePath).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (get({This, '$class'})):init(This, get({This, 'CPUFILE'})).

% throws Exception
init(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        LineNumberReader = undefined,
        try
            (get({This, '$class'})):init(This, LineNumberReader, FilePath)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66561) -> (get({Target_N66561, '$class'})):contains(Target_N66561, get({'LogConfigTypeFactory':getInstance(), 'OS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), (fun(Target_N66640) -> (get({Target_N66640, '$class'})):toString(Target_N66640) end)((fun(Target_N66647) -> (get({Target_N66647, '$class'})):append(Target_N66647, (get({This, '$class'})):toString(This)) end)((fun(Target_N66654) -> (get({Target_N66654, '$class'})):append(Target_N66654, "Cpu Data: ") end)('StringMaker':new()))), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}), E);
                false -> ok
            end,
            erlang:error(E)
        end.

% throws Exception
init(This, LineNumberReader, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        put({local, lineNumberReader}, LineNumberReader),
        try
            FileReader = 'FileReader':new(FilePath),
            put({local, lineNumberReader}, 'LineNumberReader':new(FileReader)),
            put({This, cpuHashMap}, (fun(Target_N66986) -> (get({Target_N66986, '$class'})):createHashMap(Target_N66986) end)('StdUtil':getInstance())),
            case (get({local, lineNumberReader}) =:= undefined) of
                true ->
                FileVector = (fun(Target_N67054) -> (get({Target_N67054, '$class'})):search(Target_N67054, FilePath, 'AbFile':createAbFile(get({'FilePathData':getInstance(), 'PATH_START'}))) end)('SubDirectory':getInstance()),
                case (fun(Target_N67155) -> (get({Target_N67155, '$class'})):contains(Target_N67155, get({'LogConfigTypeFactory':getInstance(), 'OS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N67234) -> (get({Target_N67234, '$class'})):toString(Target_N67234) end)((fun(Target_N67241) -> (get({Target_N67241, '$class'})):appendint(Target_N67241, (get({FileVector, '$class'})):size(FileVector)) end)((fun(Target_N67248) -> (get({Target_N67248, '$class'})):append(Target_N67248, "Cpu File BasicArrayList Size: ") end)('StringMaker':new()))), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
                    false -> ok
                end,
                case (not (get({FileVector, '$class'})):isEmpty(FileVector)) of
                    true ->
                    File = (get({FileVector, '$class'})):get(FileVector, 0),
                    put({local, lineNumberReader}, 'LineNumberReader':new('FileReader':new((get({File, '$class'})):getPath(File))));
                    false -> ok
                end;
                false -> ok
            end,
            case (get({local, lineNumberReader}) =/= undefined) of
                true ->
                put({local, nextLine}, (get({get({local, lineNumberReader}), '$class'})):readLine(get({local, lineNumberReader}))),
                (fun Loop() -> case (get({local, nextLine}) =/= undefined) of true ->
                    Index = allbinary_java:index_of(get({local, nextLine}), $:),
                    case (Index >= 0) of
                        true ->
                        Key = string:slice(get({local, nextLine}), 0, (Index) - (0)),
                        ValueIndex = (Index + 1),
                        Value = string:slice(get({local, nextLine}), ValueIndex, (string:length(get({local, nextLine}))) - (ValueIndex)),
                        case (allbinary_java:index_of(Key, (fun(Target_N67826) -> (get({Target_N67826, '$class'})):toString(Target_N67826) end)(get(allbinary_java:static_key('CpuInfo', 'PROCESSOR')))) >= 0) of
                            true ->
                            (get({get({This, cpuHashMap}), '$class'})):put(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'PROCESSOR')), Value);
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N67932) -> (get({Target_N67932, '$class'})):toString(Target_N67932) end)(get(allbinary_java:static_key('CpuInfo', 'VENDORID')))) >= 0) of
                            true ->
                            (get({get({This, cpuHashMap}), '$class'})):put(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'VENDORID')), Value);
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68038) -> (get({Target_N68038, '$class'})):toString(Target_N68038) end)(get(allbinary_java:static_key('CpuInfo', 'CPUFAMILY')))) >= 0) of
                            true ->
                            (get({get({This, cpuHashMap}), '$class'})):put(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'CPUFAMILY')), Value);
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68144) -> (get({Target_N68144, '$class'})):toString(Target_N68144) end)(get(allbinary_java:static_key('CpuInfo', 'MODEL')))) >= 0) of
                            true ->
                            (get({get({This, cpuHashMap}), '$class'})):put(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'MODEL')), Value);
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68250) -> (get({Target_N68250, '$class'})):toString(Target_N68250) end)(get(allbinary_java:static_key('CpuInfo', 'MODELNAME')))) >= 0) of
                            true ->
                            (get({get({This, cpuHashMap}), '$class'})):put(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'MODELNAME')), Value);
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68356) -> (get({Target_N68356, '$class'})):toString(Target_N68356) end)(get(allbinary_java:static_key('CpuInfo', 'STEPPING')))) >= 0) of
                            true ->
                            (get({get({This, cpuHashMap}), '$class'})):put(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'STEPPING')), Value);
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68462) -> (get({Target_N68462, '$class'})):toString(Target_N68462) end)(get(allbinary_java:static_key('CpuInfo', 'CPUMHZ')))) >= 0) of
                            true ->
                            (get({get({This, cpuHashMap}), '$class'})):put(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'CPUMHZ')), Value);
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68568) -> (get({Target_N68568, '$class'})):toString(Target_N68568) end)(get(allbinary_java:static_key('CpuInfo', 'CACHESIZE')))) >= 0) of
                            true ->
                            (get({get({This, cpuHashMap}), '$class'})):put(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'CACHESIZE')), Value);
                            false -> ok
                        end;
                        false -> ok
                    end,
                    put({local, nextLine}, (get({get({local, lineNumberReader}), '$class'})):readLine(get({local, lineNumberReader}))),
                    Loop();
                false -> ok end end)();
                false -> ok
            end
        after
            case (get({local, lineNumberReader}) =/= undefined) of
                true ->
                (get({get({local, lineNumberReader}), '$class'})):close(get({local, lineNumberReader}));
                false -> ok
            end
        end.

getProcessor(This) ->
        (get({get({This, cpuHashMap}), '$class'})):get(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'PROCESSOR'))).

getVendorId(This) ->
        (get({get({This, cpuHashMap}), '$class'})):get(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'VENDORID'))).

getCpuFamily(This) ->
        (get({get({This, cpuHashMap}), '$class'})):get(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'CPUFAMILY'))).

getModel(This) ->
        (get({get({This, cpuHashMap}), '$class'})):get(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'MODEL'))).

getModelName(This) ->
        (get({get({This, cpuHashMap}), '$class'})):get(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'MODELNAME'))).

getStepping(This) ->
        (get({get({This, cpuHashMap}), '$class'})):get(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'STEPPING'))).

getCpuSpeed(This) ->
        (get({get({This, cpuHashMap}), '$class'})):get(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'CPUMHZ'))).

getCacheSize(This) ->
        (get({get({This, cpuHashMap}), '$class'})):get(get({This, cpuHashMap}), get(allbinary_java:static_key('CpuInfo', 'CACHESIZE'))).

compareTo(This, CpuInterface) ->
        true
% unreachable Java overload compareTo(HardwareComponentInterface componentInterface) has the same guards as an earlier clause
.

compareTo__LCpuInterface_2(This, CpuInterface) ->
        true.

compareTo__LHardwareComponentInterface_2(This, ComponentInterface) ->
        true.


toString(This) ->
        CommonLabels = 'CommonLabels':getInstance(),
        CommonSeps = 'CommonSeps':getInstance(),
        StringMaker = 'StringMaker':new(),
        (fun(Target_N69717) -> (get({Target_N69717, '$class'})):append(Target_N69717, (get({This, '$class'})):getProcessor(This)) end)((fun(Target_N69724) -> (get({Target_N69724, '$class'})):append(Target_N69724, get({CommonLabels, 'COLON_SEP'})) end)((get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N69748) -> (get({Target_N69748, '$class'})):toString(Target_N69748) end)(get(allbinary_java:static_key('CpuInfo', 'PROCESSOR')))))),
        (get({StringMaker, '$class'})):append(StringMaker, get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N69852) -> (get({Target_N69852, '$class'})):append(Target_N69852, (get({This, '$class'})):getVendorId(This)) end)((fun(Target_N69859) -> (get({Target_N69859, '$class'})):append(Target_N69859, get({CommonLabels, 'COLON_SEP'})) end)((get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N69883) -> (get({Target_N69883, '$class'})):toString(Target_N69883) end)(get(allbinary_java:static_key('CpuInfo', 'VENDORID')))))),
        (get({StringMaker, '$class'})):append(StringMaker, get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N69987) -> (get({Target_N69987, '$class'})):append(Target_N69987, (get({This, '$class'})):getCpuFamily(This)) end)((fun(Target_N69994) -> (get({Target_N69994, '$class'})):append(Target_N69994, get({CommonLabels, 'COLON_SEP'})) end)((get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70018) -> (get({Target_N70018, '$class'})):toString(Target_N70018) end)(get(allbinary_java:static_key('CpuInfo', 'CPUFAMILY')))))),
        (get({StringMaker, '$class'})):append(StringMaker, get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N70122) -> (get({Target_N70122, '$class'})):append(Target_N70122, (get({This, '$class'})):getModel(This)) end)((fun(Target_N70129) -> (get({Target_N70129, '$class'})):append(Target_N70129, get({CommonLabels, 'COLON_SEP'})) end)((get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70153) -> (get({Target_N70153, '$class'})):toString(Target_N70153) end)(get(allbinary_java:static_key('CpuInfo', 'MODEL')))))),
        (get({StringMaker, '$class'})):append(StringMaker, get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N70257) -> (get({Target_N70257, '$class'})):append(Target_N70257, (get({This, '$class'})):getModelName(This)) end)((fun(Target_N70264) -> (get({Target_N70264, '$class'})):append(Target_N70264, get({CommonLabels, 'COLON_SEP'})) end)((get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70288) -> (get({Target_N70288, '$class'})):toString(Target_N70288) end)(get(allbinary_java:static_key('CpuInfo', 'MODELNAME')))))),
        (get({StringMaker, '$class'})):append(StringMaker, get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N70392) -> (get({Target_N70392, '$class'})):append(Target_N70392, (get({This, '$class'})):getStepping(This)) end)((fun(Target_N70399) -> (get({Target_N70399, '$class'})):append(Target_N70399, get({CommonLabels, 'COLON_SEP'})) end)((get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70423) -> (get({Target_N70423, '$class'})):toString(Target_N70423) end)(get(allbinary_java:static_key('CpuInfo', 'STEPPING')))))),
        (get({StringMaker, '$class'})):append(StringMaker, get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N70527) -> (get({Target_N70527, '$class'})):append(Target_N70527, (get({This, '$class'})):getCpuSpeed(This)) end)((fun(Target_N70534) -> (get({Target_N70534, '$class'})):append(Target_N70534, get({CommonLabels, 'COLON_SEP'})) end)((get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70558) -> (get({Target_N70558, '$class'})):toString(Target_N70558) end)(get(allbinary_java:static_key('CpuInfo', 'CPUMHZ')))))),
        (get({StringMaker, '$class'})):append(StringMaker, get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N70662) -> (get({Target_N70662, '$class'})):append(Target_N70662, (get({This, '$class'})):getCacheSize(This)) end)((fun(Target_N70669) -> (get({Target_N70669, '$class'})):append(Target_N70669, get({CommonLabels, 'COLON_SEP'})) end)((get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70693) -> (get({Target_N70693, '$class'})):toString(Target_N70693) end)(get(allbinary_java:static_key('CpuInfo', 'CACHESIZE')))))),
        (get({StringMaker, '$class'})):toString(StringMaker).

