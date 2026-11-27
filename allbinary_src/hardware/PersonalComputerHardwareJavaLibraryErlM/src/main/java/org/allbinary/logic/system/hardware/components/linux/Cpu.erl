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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'CPUFILE'}, "/proc/cpuinfo"),
    allbinary_java:init_field(This, cpuHashMap, undefined),
    ok.


new(FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FilePath),
    This.

'$init'(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This, FilePath).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This, erlang:get({This, 'CPUFILE'})).

% throws Exception
init(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        LineNumberReader = undefined,
        try
            (erlang:get({This, '$class'})):init(This, LineNumberReader, FilePath)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66561) -> (erlang:get({Target_N66561, '$class'})):contains(Target_N66561, erlang:get({'LogConfigTypeFactory':getInstance(), 'OS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66620) -> (erlang:get({Target_N66620, '$class'})):put(Target_N66620, (fun(Target_N66640) -> (erlang:get({Target_N66640, '$class'})):toString(Target_N66640) end)((fun(Target_N66647) -> (erlang:get({Target_N66647, '$class'})):append(Target_N66647, (erlang:get({This, '$class'})):toString(This)) end)((fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):append(Target_N66654, "Cpu Data: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

% throws Exception
init(This, LineNumberReader, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66815', lineNumberReader}, LineNumberReader),
        try
            FileReader = 'FileReader':new(FilePath),
            erlang:put({local, ?MODULE, 'N66815', lineNumberReader}, 'LineNumberReader':new(FileReader)),
            erlang:put({This, cpuHashMap}, (fun(Target_N66986) -> (erlang:get({Target_N66986, '$class'})):createHashMap(Target_N66986) end)('StdUtil':getInstance())),
            case (erlang:get({local, ?MODULE, 'N66815', lineNumberReader}) =:= undefined) of
                true ->
                FileVector = (fun(Target_N67054) -> (erlang:get({Target_N67054, '$class'})):search(Target_N67054, FilePath, 'AbFile':createAbFile(erlang:get({'FilePathData':getInstance(), 'PATH_START'}))) end)('SubDirectory':getInstance()),
                case (fun(Target_N67155) -> (erlang:get({Target_N67155, '$class'})):contains(Target_N67155, erlang:get({'LogConfigTypeFactory':getInstance(), 'OS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67214) -> (erlang:get({Target_N67214, '$class'})):putF(Target_N67214, (fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):toString(Target_N67234) end)((fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):appendint(Target_N67241, (erlang:get({FileVector, '$class'})):size(FileVector)) end)((fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):append(Target_N67248, "Cpu File BasicArrayList Size: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                case (not (erlang:get({FileVector, '$class'})):isEmpty(FileVector)) of
                    true ->
                    File = (erlang:get({FileVector, '$class'})):get(FileVector, 0),
                    erlang:put({local, ?MODULE, 'N66815', lineNumberReader}, 'LineNumberReader':new('FileReader':new((erlang:get({File, '$class'})):getPath(File))));
                    false -> ok
                end;
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N66815', lineNumberReader}) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66815', nextLine}, (fun(Target_N67523) -> (erlang:get({Target_N67523, '$class'})):readLine(Target_N67523) end)(erlang:get({local, ?MODULE, 'N66815', lineNumberReader}))),
                (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66815', nextLine}) =/= undefined) of true ->
                    Index = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66815', nextLine}), $:),
                    case (Index >= 0) of
                        true ->
                        Key = string:slice(erlang:get({local, ?MODULE, 'N66815', nextLine}), 0, (Index) - (0)),
                        ValueIndex = (Index + 1),
                        Value = string:slice(erlang:get({local, ?MODULE, 'N66815', nextLine}), ValueIndex, (string:length(erlang:get({local, ?MODULE, 'N66815', nextLine}))) - (ValueIndex)),
                        case (allbinary_java:index_of(Key, (fun(Target_N67826) -> (erlang:get({Target_N67826, '$class'})):toString(Target_N67826) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'PROCESSOR')))) >= 0) of
                            true ->
                            (fun(Target_N67860) -> (erlang:get({Target_N67860, '$class'})):put(Target_N67860, erlang:get(allbinary_java:static_key('CpuInfo', 'PROCESSOR')), Value) end)(erlang:get({This, cpuHashMap}));
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N67932) -> (erlang:get({Target_N67932, '$class'})):toString(Target_N67932) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'VENDORID')))) >= 0) of
                            true ->
                            (fun(Target_N67966) -> (erlang:get({Target_N67966, '$class'})):put(Target_N67966, erlang:get(allbinary_java:static_key('CpuInfo', 'VENDORID')), Value) end)(erlang:get({This, cpuHashMap}));
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68038) -> (erlang:get({Target_N68038, '$class'})):toString(Target_N68038) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'CPUFAMILY')))) >= 0) of
                            true ->
                            (fun(Target_N68072) -> (erlang:get({Target_N68072, '$class'})):put(Target_N68072, erlang:get(allbinary_java:static_key('CpuInfo', 'CPUFAMILY')), Value) end)(erlang:get({This, cpuHashMap}));
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68144) -> (erlang:get({Target_N68144, '$class'})):toString(Target_N68144) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'MODEL')))) >= 0) of
                            true ->
                            (fun(Target_N68178) -> (erlang:get({Target_N68178, '$class'})):put(Target_N68178, erlang:get(allbinary_java:static_key('CpuInfo', 'MODEL')), Value) end)(erlang:get({This, cpuHashMap}));
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68250) -> (erlang:get({Target_N68250, '$class'})):toString(Target_N68250) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'MODELNAME')))) >= 0) of
                            true ->
                            (fun(Target_N68284) -> (erlang:get({Target_N68284, '$class'})):put(Target_N68284, erlang:get(allbinary_java:static_key('CpuInfo', 'MODELNAME')), Value) end)(erlang:get({This, cpuHashMap}));
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68356) -> (erlang:get({Target_N68356, '$class'})):toString(Target_N68356) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'STEPPING')))) >= 0) of
                            true ->
                            (fun(Target_N68390) -> (erlang:get({Target_N68390, '$class'})):put(Target_N68390, erlang:get(allbinary_java:static_key('CpuInfo', 'STEPPING')), Value) end)(erlang:get({This, cpuHashMap}));
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68462) -> (erlang:get({Target_N68462, '$class'})):toString(Target_N68462) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'CPUMHZ')))) >= 0) of
                            true ->
                            (fun(Target_N68496) -> (erlang:get({Target_N68496, '$class'})):put(Target_N68496, erlang:get(allbinary_java:static_key('CpuInfo', 'CPUMHZ')), Value) end)(erlang:get({This, cpuHashMap}));
                            false -> ok
                        end,
                        case (allbinary_java:index_of(Key, (fun(Target_N68568) -> (erlang:get({Target_N68568, '$class'})):toString(Target_N68568) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'CACHESIZE')))) >= 0) of
                            true ->
                            (fun(Target_N68602) -> (erlang:get({Target_N68602, '$class'})):put(Target_N68602, erlang:get(allbinary_java:static_key('CpuInfo', 'CACHESIZE')), Value) end)(erlang:get({This, cpuHashMap}));
                            false -> ok
                        end;
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N66815', nextLine}, (fun(Target_N68668) -> (erlang:get({Target_N68668, '$class'})):readLine(Target_N68668) end)(erlang:get({local, ?MODULE, 'N66815', lineNumberReader}))),
                    Loop();
                false -> ok end end)();
                false -> ok
            end
        after
            case (erlang:get({local, ?MODULE, 'N66815', lineNumberReader}) =/= undefined) of
                true ->
                (fun(Target_N66853) -> (erlang:get({Target_N66853, '$class'})):close(Target_N66853) end)(erlang:get({local, ?MODULE, 'N66815', lineNumberReader}));
                false -> ok
            end
        end.

getProcessor(This) ->
        (fun(Target_N68794) -> (erlang:get({Target_N68794, '$class'})):get(Target_N68794, erlang:get(allbinary_java:static_key('CpuInfo', 'PROCESSOR'))) end)(erlang:get({This, cpuHashMap})).

getVendorId(This) ->
        (fun(Target_N68878) -> (erlang:get({Target_N68878, '$class'})):get(Target_N68878, erlang:get(allbinary_java:static_key('CpuInfo', 'VENDORID'))) end)(erlang:get({This, cpuHashMap})).

getCpuFamily(This) ->
        (fun(Target_N68962) -> (erlang:get({Target_N68962, '$class'})):get(Target_N68962, erlang:get(allbinary_java:static_key('CpuInfo', 'CPUFAMILY'))) end)(erlang:get({This, cpuHashMap})).

getModel(This) ->
        (fun(Target_N69046) -> (erlang:get({Target_N69046, '$class'})):get(Target_N69046, erlang:get(allbinary_java:static_key('CpuInfo', 'MODEL'))) end)(erlang:get({This, cpuHashMap})).

getModelName(This) ->
        (fun(Target_N69130) -> (erlang:get({Target_N69130, '$class'})):get(Target_N69130, erlang:get(allbinary_java:static_key('CpuInfo', 'MODELNAME'))) end)(erlang:get({This, cpuHashMap})).

getStepping(This) ->
        (fun(Target_N69214) -> (erlang:get({Target_N69214, '$class'})):get(Target_N69214, erlang:get(allbinary_java:static_key('CpuInfo', 'STEPPING'))) end)(erlang:get({This, cpuHashMap})).

getCpuSpeed(This) ->
        (fun(Target_N69298) -> (erlang:get({Target_N69298, '$class'})):get(Target_N69298, erlang:get(allbinary_java:static_key('CpuInfo', 'CPUMHZ'))) end)(erlang:get({This, cpuHashMap})).

getCacheSize(This) ->
        (fun(Target_N69382) -> (erlang:get({Target_N69382, '$class'})):get(Target_N69382, erlang:get(allbinary_java:static_key('CpuInfo', 'CACHESIZE'))) end)(erlang:get({This, cpuHashMap})).

compareTo(This, CpuInterface) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(CpuInterface, 'HardwareComponentInterface')), compareTo__LHardwareComponentInterface_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N69452} -> apply(?MODULE, AllBinaryOverload_N69452, [This, CpuInterface]);
        false -> compareTo__LCpuInterface_2(This, CpuInterface)
    end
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
        (fun(Target_N69717) -> (erlang:get({Target_N69717, '$class'})):append(Target_N69717, (erlang:get({This, '$class'})):getProcessor(This)) end)((fun(Target_N69724) -> (erlang:get({Target_N69724, '$class'})):append(Target_N69724, erlang:get({CommonLabels, 'COLON_SEP'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N69748) -> (erlang:get({Target_N69748, '$class'})):toString(Target_N69748) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'PROCESSOR')))))),
        (erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N69852) -> (erlang:get({Target_N69852, '$class'})):append(Target_N69852, (erlang:get({This, '$class'})):getVendorId(This)) end)((fun(Target_N69859) -> (erlang:get({Target_N69859, '$class'})):append(Target_N69859, erlang:get({CommonLabels, 'COLON_SEP'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N69883) -> (erlang:get({Target_N69883, '$class'})):toString(Target_N69883) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'VENDORID')))))),
        (erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N69987) -> (erlang:get({Target_N69987, '$class'})):append(Target_N69987, (erlang:get({This, '$class'})):getCpuFamily(This)) end)((fun(Target_N69994) -> (erlang:get({Target_N69994, '$class'})):append(Target_N69994, erlang:get({CommonLabels, 'COLON_SEP'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70018) -> (erlang:get({Target_N70018, '$class'})):toString(Target_N70018) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'CPUFAMILY')))))),
        (erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N70122) -> (erlang:get({Target_N70122, '$class'})):append(Target_N70122, (erlang:get({This, '$class'})):getModel(This)) end)((fun(Target_N70129) -> (erlang:get({Target_N70129, '$class'})):append(Target_N70129, erlang:get({CommonLabels, 'COLON_SEP'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70153) -> (erlang:get({Target_N70153, '$class'})):toString(Target_N70153) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'MODEL')))))),
        (erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N70257) -> (erlang:get({Target_N70257, '$class'})):append(Target_N70257, (erlang:get({This, '$class'})):getModelName(This)) end)((fun(Target_N70264) -> (erlang:get({Target_N70264, '$class'})):append(Target_N70264, erlang:get({CommonLabels, 'COLON_SEP'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70288) -> (erlang:get({Target_N70288, '$class'})):toString(Target_N70288) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'MODELNAME')))))),
        (erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N70392) -> (erlang:get({Target_N70392, '$class'})):append(Target_N70392, (erlang:get({This, '$class'})):getStepping(This)) end)((fun(Target_N70399) -> (erlang:get({Target_N70399, '$class'})):append(Target_N70399, erlang:get({CommonLabels, 'COLON_SEP'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70423) -> (erlang:get({Target_N70423, '$class'})):toString(Target_N70423) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'STEPPING')))))),
        (erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N70527) -> (erlang:get({Target_N70527, '$class'})):append(Target_N70527, (erlang:get({This, '$class'})):getCpuSpeed(This)) end)((fun(Target_N70534) -> (erlang:get({Target_N70534, '$class'})):append(Target_N70534, erlang:get({CommonLabels, 'COLON_SEP'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70558) -> (erlang:get({Target_N70558, '$class'})):toString(Target_N70558) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'CPUMHZ')))))),
        (erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({CommonSeps, 'NEW_LINE'})),
        (fun(Target_N70662) -> (erlang:get({Target_N70662, '$class'})):append(Target_N70662, (erlang:get({This, '$class'})):getCacheSize(This)) end)((fun(Target_N70669) -> (erlang:get({Target_N70669, '$class'})):append(Target_N70669, erlang:get({CommonLabels, 'COLON_SEP'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N70693) -> (erlang:get({Target_N70693, '$class'})):toString(Target_N70693) end)(erlang:get(allbinary_java:static_key('CpuInfo', 'CACHESIZE')))))),
        (erlang:get({StringMaker, '$class'})):toString(StringMaker).

