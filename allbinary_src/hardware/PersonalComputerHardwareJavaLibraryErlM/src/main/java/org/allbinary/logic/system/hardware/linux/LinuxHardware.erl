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
% package org.allbinary.logic.system.hardware.linux
% import java.io.FileReader
% import java.io.LineNumberReader
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FilePathData
% import org.allbinary.logic.io.file.directory.SubDirectory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.hardware.HardwareInterface
% import org.allbinary.logic.system.hardware.components.interfaces.BridgeInterface
% import org.allbinary.logic.system.hardware.components.interfaces.CpuInterface
% import org.allbinary.logic.system.hardware.components.interfaces.EthernetInterface
% import org.allbinary.logic.system.hardware.components.interfaces.FireWireInterface
% import org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface
% import org.allbinary.logic.system.hardware.components.interfaces.HardDriveInterface
% import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface
% import org.allbinary.logic.system.hardware.components.interfaces.MachineAccessControlAddressInterface
% import org.allbinary.logic.system.hardware.components.interfaces.MediaInterface
% import org.allbinary.logic.system.hardware.components.interfaces.MonitorInterface
% import org.allbinary.logic.system.hardware.components.interfaces.UsbInterface
% import org.allbinary.logic.system.hardware.components.interfaces.VideoInterface
% import org.allbinary.logic.system.hardware.components.linux.Cpu
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList

-module('LinuxHardware').
-allbinary_package('org.allbinary.logic.system.hardware.linux').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HardwareInterface
-allbinary_implements(['HardwareInterface']).

static_init() ->
    erlang:put({?MODULE, 'PCIFILE'}, "/proc/pci"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, componentInterfaceVector, undefined),
    allbinary_java:init_field(This, videoInterfaceVector, undefined),
    allbinary_java:init_field(This, hardDriveControllerInterfaceVector, undefined),
    allbinary_java:init_field(This, cpuInterfaceVector, undefined),
    allbinary_java:init_field(This, usbInterfaceVector, undefined),
    allbinary_java:init_field(This, ethernetInterfaceVector, undefined),
    allbinary_java:init_field(This, multimediaInterfaceVector, undefined),
    allbinary_java:init_field(This, fireWireInterfaceVector, undefined),
    allbinary_java:init_field(This, bridgeInterfaceVector, undefined),
    allbinary_java:init_field(This, hardDriveInterfaceVector, undefined),
    allbinary_java:init_field(This, macInterfaceVector, undefined),
    allbinary_java:init_field(This, monitorInterfaceVector, undefined),
    erlang:put({This, 'NAME'}, "Linux Hardware Profile"),
    erlang:put({This, 'MINHARDWARE'}, 5),
    ok.


new(Path) when (is_list(Path) orelse Path =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Path),
    This.

'$init'(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This, Path).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This, erlang:get(allbinary_java:static_key('LinuxHardware', 'PCIFILE'))),
        case ((fun(Target_N67377) -> (erlang:get({Target_N67377, '$class'})):size(Target_N67377) end)(erlang:get({This, componentInterfaceVector})) < erlang:get({This, 'MINHARDWARE'})) of
            true ->
            erlang:error({'Exception', "Not Enough Data For A Valid License On Linux"});
            false -> ok
        end,
        Cpu = 'Cpu':new(),
        case (Cpu =/= undefined) of
            true ->
            (fun(Target_N67505) -> (erlang:get({Target_N67505, '$class'})):add(Target_N67505, Cpu) end)(erlang:get({This, cpuInterfaceVector})),
            (fun(Target_N67539) -> (erlang:get({Target_N67539, '$class'})):add(Target_N67539, Cpu) end)(erlang:get({This, componentInterfaceVector}));
            false -> ok
        end,
        case (fun(Target_N67576) -> (erlang:get({Target_N67576, '$class'})):contains(Target_N67576, erlang:get({'LogConfigTypeFactory':getInstance(), 'OS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67635) -> (erlang:get({Target_N67635, '$class'})):putF(Target_N67635, allbinary_java:string_concat(["Hardware Data: ", (erlang:get({This, '$class'})):toString(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws Exception
init(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        LineNumberReader = undefined,
        try
            (erlang:get({This, '$class'})):init(This, LineNumberReader, FilePath)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67823) -> (erlang:get({Target_N67823, '$class'})):contains(Target_N67823, erlang:get({'LogConfigTypeFactory':getInstance(), 'OS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67882) -> (erlang:get({Target_N67882, '$class'})):put(Target_N67882, allbinary_java:string_concat(["Hardware Data: ", (erlang:get({This, '$class'})):toString(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

% throws Exception
init(This, LineNumberReader, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68040', lineNumberReader}, LineNumberReader),
        try
            erlang:put({This, componentInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, videoInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, hardDriveControllerInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, cpuInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, usbInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, ethernetInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, multimediaInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, fireWireInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, bridgeInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, hardDriveInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, macInterfaceVector}, 'BasicArrayListD':new()),
            erlang:put({This, monitorInterfaceVector}, 'BasicArrayListD':new()),
            PciFile = 'FileReader':new(FilePath),
            erlang:put({local, ?MODULE, 'N68040', lineNumberReader}, 'LineNumberReader':new(PciFile)),
            case (erlang:get({local, ?MODULE, 'N68040', lineNumberReader}) =:= undefined) of
                true ->
                FileVector = (fun(Target_N68619) -> (erlang:get({Target_N68619, '$class'})):search(Target_N68619, FilePath, 'AbFile':createAbFile(erlang:get({'FilePathData':getInstance(), 'PATH_START'}))) end)('SubDirectory':getInstance()),
                case (not (erlang:get({FileVector, '$class'})):isEmpty(FileVector)) of
                    true ->
                    File = (erlang:get({FileVector, '$class'})):get(FileVector, 0),
                    erlang:put({local, ?MODULE, 'N68040', lineNumberReader}, 'LineNumberReader':new('FileReader':new((erlang:get({File, '$class'})):getPath(File))));
                    false -> ok
                end,
                case (erlang:get({local, ?MODULE, 'N68040', lineNumberReader}) =:= undefined) of
                    true ->
                    erlang:error({'Exception', "No Linux File Data"});
                    false -> ok
                end;
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N68040', lineNumberReader}) =/= undefined) of
                true ->
                case (fun(Target_N69086) -> (erlang:get({Target_N69086, '$class'})):contains(Target_N69086, erlang:get({'LogConfigTypeFactory':getInstance(), 'OS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69145) -> (erlang:get({Target_N69145, '$class'})):putF(Target_N69145, "PCI File Found", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68040', nextLine}, (fun(Target_N69208) -> (erlang:get({Target_N69208, '$class'})):readLine(Target_N69208) end)(erlang:get({local, ?MODULE, 'N68040', lineNumberReader}))),
                try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N68040', nextLine}) =/= undefined) of true ->
                    case (erlang:get({This, '$class'})):isNextHardware(This, erlang:get({local, ?MODULE, 'N68040', nextLine})) of
                        true ->
                        throw('$break');
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N68040', nextLine}, (fun(Target_N69303) -> (erlang:get({Target_N69303, '$class'})):readLine(Target_N69303) end)(erlang:get({local, ?MODULE, 'N68040', lineNumberReader}))),
                    Loop();
                false -> ok end end)() catch throw:'$break' -> ok end,
                (fun Loop() -> case (erlang:get({This, '$class'})):isNextHardware(This, erlang:get({local, ?MODULE, 'N68040', nextLine})) of true ->
                    ComponentData = 'StringMaker':new(),
                    case (fun(Target_N69394) -> (erlang:get({Target_N69394, '$class'})):contains(Target_N69394, erlang:get({'LogConfigTypeFactory':getInstance(), 'OS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N69453) -> (erlang:get({Target_N69453, '$class'})):putF(Target_N69453, allbinary_java:string_concat(["Found Hardware Device: ", (fun(Target_N69481) -> (erlang:get({Target_N69481, '$class'})):size(Target_N69481) end)(erlang:get({This, componentInterfaceVector}))]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    (erlang:get({ComponentData, '$class'})):append(ComponentData, erlang:get({local, ?MODULE, 'N68040', nextLine})),
                    (erlang:get({ComponentData, '$class'})):append(ComponentData, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
                    erlang:put({local, ?MODULE, 'N68040', nextLine}, (fun(Target_N69622) -> (erlang:get({Target_N69622, '$class'})):readLine(Target_N69622) end)(erlang:get({local, ?MODULE, 'N68040', lineNumberReader}))),
                    ComponentType = (fun(Target_N69655) -> (erlang:get({Target_N69655, '$class'})):getComponentType(Target_N69655, erlang:get({local, ?MODULE, 'N68040', nextLine})) end)('PCComponentFactory':getInstance()),
                    try (fun Loop() -> case true of true ->
                        (erlang:get({ComponentData, '$class'})):append(ComponentData, erlang:get({local, ?MODULE, 'N68040', nextLine})),
                        (erlang:get({ComponentData, '$class'})):append(ComponentData, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
                        erlang:put({local, ?MODULE, 'N68040', nextLine}, (fun(Target_N69807) -> (erlang:get({Target_N69807, '$class'})):readLine(Target_N69807) end)(erlang:get({local, ?MODULE, 'N68040', lineNumberReader}))),
                        case ((erlang:get({local, ?MODULE, 'N68040', nextLine}) =:= undefined) orelse (erlang:get({This, '$class'})):isNextHardware(This, erlang:get({local, ?MODULE, 'N68040', nextLine}))) of
                            true ->
                            throw('$break');
                            false -> ok
                        end,
                        Loop();
                    false -> ok end end)() catch throw:'$break' -> ok end,
                    ComponentInterface = (fun(Target_N69904) -> (erlang:get({Target_N69904, '$class'})):getInstance(Target_N69904, ComponentType, (erlang:get({ComponentData, '$class'})):toString(ComponentData)) end)('PCComponentFactory':getInstance()),
                    case (ComponentInterface =/= undefined) of
                        true ->
                        (fun(Target_N70002) -> (erlang:get({Target_N70002, '$class'})):add(Target_N70002, ComponentInterface) end)(erlang:get({This, componentInterfaceVector}));
                        false -> ok
                    end,
                    Loop();
                false -> ok end end)();
                false ->
                case (fun(Target_N68965) -> (erlang:get({Target_N68965, '$class'})):contains(Target_N68965, erlang:get({'LogConfigTypeFactory':getInstance(), 'OS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69024) -> (erlang:get({Target_N69024, '$class'})):putF(Target_N69024, "Could not load PCI File", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end,
            (fun(Target_N70067) -> (erlang:get({Target_N70067, '$class'})):close(Target_N70067) end)(erlang:get({local, ?MODULE, 'N68040', lineNumberReader}))
        after
            case (erlang:get({local, ?MODULE, 'N68040', lineNumberReader}) =/= undefined) of
                true ->
                (fun(Target_N68078) -> (erlang:get({Target_N68078, '$class'})):close(Target_N68078) end)(erlang:get({local, ?MODULE, 'N68040', lineNumberReader}));
                false -> ok
            end
        end.

getMultimedia(This, Index) when is_integer(Index) ->
        (fun(Target_N70166) -> (erlang:get({Target_N70166, '$class'})):get(Target_N70166, Index) end)(erlang:get({This, multimediaInterfaceVector})).

getBridge(This, Index) when is_integer(Index) ->
        (fun(Target_N70258) -> (erlang:get({Target_N70258, '$class'})):get(Target_N70258, Index) end)(erlang:get({This, bridgeInterfaceVector})).

getCpu(This, Index) when is_integer(Index) ->
        (fun(Target_N70350) -> (erlang:get({Target_N70350, '$class'})):get(Target_N70350, Index) end)(erlang:get({This, cpuInterfaceVector})).

getEthernet(This, Index) when is_integer(Index) ->
        (fun(Target_N70442) -> (erlang:get({Target_N70442, '$class'})):get(Target_N70442, Index) end)(erlang:get({This, ethernetInterfaceVector})).

getFireWire(This, Index) when is_integer(Index) ->
        (fun(Target_N70534) -> (erlang:get({Target_N70534, '$class'})):get(Target_N70534, Index) end)(erlang:get({This, fireWireInterfaceVector})).

getHardDriveController(This, Index) when is_integer(Index) ->
        (fun(Target_N70626) -> (erlang:get({Target_N70626, '$class'})):get(Target_N70626, Index) end)(erlang:get({This, hardDriveControllerInterfaceVector})).

getHardDrive(This, Index) when is_integer(Index) ->
        (fun(Target_N70718) -> (erlang:get({Target_N70718, '$class'})):get(Target_N70718, Index) end)(erlang:get({This, hardDriveInterfaceVector})).

getMachineAccessControlAddress(This, Index) when is_integer(Index) ->
        (fun(Target_N70810) -> (erlang:get({Target_N70810, '$class'})):get(Target_N70810, Index) end)(erlang:get({This, macInterfaceVector})).

getMonitor(This, Index) when is_integer(Index) ->
        (fun(Target_N70902) -> (erlang:get({Target_N70902, '$class'})):get(Target_N70902, Index) end)(erlang:get({This, monitorInterfaceVector})).

getUsb(This, Index) when is_integer(Index) ->
        (fun(Target_N70994) -> (erlang:get({Target_N70994, '$class'})):get(Target_N70994, Index) end)(erlang:get({This, usbInterfaceVector})).

getVideo(This, Index) when is_integer(Index) ->
        (fun(Target_N71086) -> (erlang:get({Target_N71086, '$class'})):get(Target_N71086, Index) end)(erlang:get({This, videoInterfaceVector})).

getComponent(This, Index) when is_integer(Index) ->
        (fun(Target_N71178) -> (erlang:get({Target_N71178, '$class'})):get(Target_N71178, Index) end)(erlang:get({This, componentInterfaceVector})).

toString(This) ->
        HardwareBuffer = 'StringMaker':new(),
        Size = (fun(Target_N71339) -> (erlang:get({Target_N71339, '$class'})):size(Target_N71339) end)(erlang:get({This, componentInterfaceVector})),
        lists:foreach(fun(Index) ->
            ComponentInterface = (fun(Target_N71392) -> (erlang:get({Target_N71392, '$class'})):get(Target_N71392, Index) end)(erlang:get({This, componentInterfaceVector})),
            (erlang:get({HardwareBuffer, '$class'})):append(HardwareBuffer, "Component "),
            (erlang:get({HardwareBuffer, '$class'})):appendint(HardwareBuffer, Index),
            (erlang:get({HardwareBuffer, '$class'})):append(HardwareBuffer, ": \n"),
            (erlang:get({HardwareBuffer, '$class'})):append(HardwareBuffer, (erlang:get({ComponentInterface, '$class'})):toString(ComponentInterface)),
            (erlang:get({HardwareBuffer, '$class'})):append(HardwareBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}))
        end, lists:seq(0, Size - 1)),
        (erlang:get({HardwareBuffer, '$class'})):toString(HardwareBuffer).

compareTo(This, HardwareInterface) ->
        true.

difference(This, HardwareInterface) ->
        erlang:get({'StdUtil':getInstance(), 'NULL_TABLE'}).

isNextHardware(This, NextLine) when (is_list(NextLine) orelse NextLine =:= undefined) ->
        try
        case (NextLine =/= undefined) of
            true ->
            Index = allbinary_java:index_of(NextLine, "Bus"),
            case ((Index >= 0) andalso (Index < 4)) of
                true ->
                throw({'$return', true});
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

