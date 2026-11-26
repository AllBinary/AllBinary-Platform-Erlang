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
% package org.allbinary.logic.system.hardware.windows
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.hardware.HardwareInterface
% import org.allbinary.logic.system.hardware.components.ComponentFactory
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
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.ABHashtable

-module('WindowsHardware').
-allbinary_package('org.allbinary.logic.system.hardware.windows').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HardwareInterface
-allbinary_implements(['HardwareInterface']).

init_fields(This) ->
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
    erlang:put({This, 'NAME'}, "Windows Hardware Profile"),
    erlang:put({This, 'MINHARDWARE'}, 0),
    erlang:put({This, componentFactory}, 'ComponentFactory':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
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
            case ((fun(Target_N67263) -> (erlang:get({Target_N67263, '$class'})):size(Target_N67263) end)(erlang:get({This, componentInterfaceVector})) < erlang:get({This, 'MINHARDWARE'})) of
                true ->
                erlang:error({'Exception', "Not Enough Data For A Valid License On Windows"});
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

getComponentType(This, Component) when (is_list(Component) orelse Component =:= undefined) ->
        try
        case (allbinary_java:index_of(Component, (fun(Target_N67421) -> (erlang:get({Target_N67421, '$class'})):toString(Target_N67421) end)(erlang:get({erlang:get({This, componentFactory}), 'ETHERNET'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N68052) -> (erlang:get({Target_N68052, '$class'})):toString(Target_N68052) end)(erlang:get({erlang:get({This, componentFactory}), 'ETHERNET'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67479) -> (erlang:get({Target_N67479, '$class'})):toString(Target_N67479) end)(erlang:get({erlang:get({This, componentFactory}), 'BRIDGE'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N68013) -> (erlang:get({Target_N68013, '$class'})):toString(Target_N68013) end)(erlang:get({erlang:get({This, componentFactory}), 'BRIDGE'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67537) -> (erlang:get({Target_N67537, '$class'})):toString(Target_N67537) end)(erlang:get({erlang:get({This, componentFactory}), 'IDE'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N67974) -> (erlang:get({Target_N67974, '$class'})):toString(Target_N67974) end)(erlang:get({erlang:get({This, componentFactory}), 'IDE'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67595) -> (erlang:get({Target_N67595, '$class'})):toString(Target_N67595) end)(erlang:get({erlang:get({This, componentFactory}), 'MULTIMEDIA'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N67935) -> (erlang:get({Target_N67935, '$class'})):toString(Target_N67935) end)(erlang:get({erlang:get({This, componentFactory}), 'MULTIMEDIA'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67653) -> (erlang:get({Target_N67653, '$class'})):toString(Target_N67653) end)(erlang:get({erlang:get({This, componentFactory}), 'SCSI'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N67896) -> (erlang:get({Target_N67896, '$class'})):toString(Target_N67896) end)(erlang:get({erlang:get({This, componentFactory}), 'SCSI'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67711) -> (erlang:get({Target_N67711, '$class'})):toString(Target_N67711) end)(erlang:get({erlang:get({This, componentFactory}), 'USB'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N67857) -> (erlang:get({Target_N67857, '$class'})):toString(Target_N67857) end)(erlang:get({erlang:get({This, componentFactory}), 'USB'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67769) -> (erlang:get({Target_N67769, '$class'})):toString(Target_N67769) end)(erlang:get({erlang:get({This, componentFactory}), 'VGA'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N67818) -> (erlang:get({Target_N67818, '$class'})):toString(Target_N67818) end)(erlang:get({erlang:get({This, componentFactory}), 'VGA'}))});
            false ->
            throw({'$return', undefined})
        end
        end
        end
        end
        end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getMultimedia(This, Index) when is_integer(Index) ->
        (fun(Target_N68139) -> (erlang:get({Target_N68139, '$class'})):get(Target_N68139, Index) end)(erlang:get({This, multimediaInterfaceVector})).

getBridge(This, Index) when is_integer(Index) ->
        (fun(Target_N68231) -> (erlang:get({Target_N68231, '$class'})):get(Target_N68231, Index) end)(erlang:get({This, bridgeInterfaceVector})).

getCpu(This, Index) when is_integer(Index) ->
        (fun(Target_N68323) -> (erlang:get({Target_N68323, '$class'})):get(Target_N68323, Index) end)(erlang:get({This, cpuInterfaceVector})).

getEthernet(This, Index) when is_integer(Index) ->
        (fun(Target_N68415) -> (erlang:get({Target_N68415, '$class'})):get(Target_N68415, Index) end)(erlang:get({This, ethernetInterfaceVector})).

getFireWire(This, Index) when is_integer(Index) ->
        (fun(Target_N68507) -> (erlang:get({Target_N68507, '$class'})):get(Target_N68507, Index) end)(erlang:get({This, fireWireInterfaceVector})).

getHardDriveController(This, Index) when is_integer(Index) ->
        (fun(Target_N68599) -> (erlang:get({Target_N68599, '$class'})):get(Target_N68599, Index) end)(erlang:get({This, hardDriveControllerInterfaceVector})).

getHardDrive(This, Index) when is_integer(Index) ->
        (fun(Target_N68691) -> (erlang:get({Target_N68691, '$class'})):get(Target_N68691, Index) end)(erlang:get({This, hardDriveInterfaceVector})).

getMachineAccessControlAddress(This, Index) when is_integer(Index) ->
        (fun(Target_N68783) -> (erlang:get({Target_N68783, '$class'})):get(Target_N68783, Index) end)(erlang:get({This, macInterfaceVector})).

getMonitor(This, Index) when is_integer(Index) ->
        (fun(Target_N68875) -> (erlang:get({Target_N68875, '$class'})):get(Target_N68875, Index) end)(erlang:get({This, monitorInterfaceVector})).

getUsb(This, Index) when is_integer(Index) ->
        (fun(Target_N68967) -> (erlang:get({Target_N68967, '$class'})):get(Target_N68967, Index) end)(erlang:get({This, usbInterfaceVector})).

getVideo(This, Index) when is_integer(Index) ->
        (fun(Target_N69059) -> (erlang:get({Target_N69059, '$class'})):get(Target_N69059, Index) end)(erlang:get({This, videoInterfaceVector})).

getComponent(This, Index) when is_integer(Index) ->
        (fun(Target_N69151) -> (erlang:get({Target_N69151, '$class'})):get(Target_N69151, Index) end)(erlang:get({This, componentInterfaceVector})).

toString(This) ->
        HardwareBuffer = 'StringMaker':new(),
        Size = (fun(Target_N69301) -> (erlang:get({Target_N69301, '$class'})):size(Target_N69301) end)(erlang:get({This, componentInterfaceVector})),
        lists:foreach(fun(Index) ->
            ComponentInterface = (fun(Target_N69354) -> (erlang:get({Target_N69354, '$class'})):get(Target_N69354, Index) end)(erlang:get({This, componentInterfaceVector})),
            (erlang:get({HardwareBuffer, '$class'})):append(HardwareBuffer, (erlang:get({ComponentInterface, '$class'})):toString(ComponentInterface)),
            (erlang:get({HardwareBuffer, '$class'})):append(HardwareBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}))
        end, lists:seq(0, Size - 1)),
        (erlang:get({HardwareBuffer, '$class'})):toString(HardwareBuffer).

compareTo(This, HardwareInterface) ->
        true.

difference(This, HardwareInterface) ->
        erlang:get({'StdUtil':getInstance(), 'NULL_TABLE'}).

