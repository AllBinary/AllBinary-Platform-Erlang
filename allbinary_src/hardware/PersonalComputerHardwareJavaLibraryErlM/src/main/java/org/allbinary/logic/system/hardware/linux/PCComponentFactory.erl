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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.system.hardware.components.ComponentFactory
% import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface
% import org.allbinary.logic.system.hardware.components.linux.Bridge
% import org.allbinary.logic.system.hardware.components.linux.Ethernet
% import org.allbinary.logic.system.hardware.components.linux.HardDriveController
% import org.allbinary.logic.system.hardware.components.linux.Media
% import org.allbinary.logic.system.hardware.components.linux.PCI
% import org.allbinary.logic.system.hardware.components.linux.Unknown
% import org.allbinary.logic.system.hardware.components.linux.Usb
% import org.allbinary.logic.system.hardware.components.linux.Video
% import org.allbinary.string.CommonStrings

-module('PCComponentFactory').
-allbinary_package('org.allbinary.logic.system.hardware.linux').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PCComponentFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, componentFactory}, 'ComponentFactory':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('PCComponentFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance(This, Component, ComponentData) when (is_list(Component) orelse Component =:= undefined), (is_list(ComponentData) orelse ComponentData =:= undefined) ->
        try
        try
            case (Component =/= undefined) of
                true ->
                case ((erlang:get({Component, '$class'})):compareTo(Component, (fun(Target_N66482) -> (erlang:get({Target_N66482, '$class'})):toString(Target_N66482) end)(erlang:get({erlang:get({This, componentFactory}), 'ETHERNET'}))) =:= 0) of
                    true ->
                    throw({'$return', 'Ethernet':new(ComponentData)});
                    false ->
                    case ((erlang:get({Component, '$class'})):compareTo(Component, (fun(Target_N66540) -> (erlang:get({Target_N66540, '$class'})):toString(Target_N66540) end)(erlang:get({erlang:get({This, componentFactory}), 'BRIDGE'}))) =:= 0) of
                    true ->
                    throw({'$return', 'Bridge':new(ComponentData)});
                    false ->
                    case ((erlang:get({Component, '$class'})):compareTo(Component, (fun(Target_N66598) -> (erlang:get({Target_N66598, '$class'})):toString(Target_N66598) end)(erlang:get({erlang:get({This, componentFactory}), 'IDE'}))) =:= 0) of
                    true ->
                    throw({'$return', 'HardDriveController':new(ComponentData)});
                    false ->
                    case ((erlang:get({Component, '$class'})):compareTo(Component, (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):toString(Target_N66656) end)(erlang:get({erlang:get({This, componentFactory}), 'MULTIMEDIA'}))) =:= 0) of
                    true ->
                    throw({'$return', 'Media':new(ComponentData)});
                    false ->
                    case ((erlang:get({Component, '$class'})):compareTo(Component, (fun(Target_N66714) -> (erlang:get({Target_N66714, '$class'})):toString(Target_N66714) end)(erlang:get({erlang:get({This, componentFactory}), 'SCSI'}))) =:= 0) of
                    true ->
                    throw({'$return', 'HardDriveController':new(ComponentData)});
                    false ->
                    case ((erlang:get({Component, '$class'})):compareTo(Component, (fun(Target_N66772) -> (erlang:get({Target_N66772, '$class'})):toString(Target_N66772) end)(erlang:get({erlang:get({This, componentFactory}), 'USB'}))) =:= 0) of
                    true ->
                    throw({'$return', 'Usb':new(ComponentData)});
                    false ->
                    case ((erlang:get({Component, '$class'})):compareTo(Component, (fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):toString(Target_N66830) end)(erlang:get({erlang:get({This, componentFactory}), 'VGA'}))) =:= 0) of
                    true ->
                    throw({'$return', 'Video':new(ComponentData)});
                    false ->
                    case ((erlang:get({Component, '$class'})):compareTo(Component, (fun(Target_N66888) -> (erlang:get({Target_N66888, '$class'})):toString(Target_N66888) end)(erlang:get({erlang:get({This, componentFactory}), 'PCI'}))) =:= 0) of
                    true ->
                    throw({'$return', 'PCI':new(ComponentData)});
                    false -> ok
                end
                end
                end
                end
                end
                end
                end
                end;
                false -> ok
            end,
            throw({'$return', 'Unknown':new(ComponentData)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            case (fun(Target_N67405) -> (erlang:get({Target_N67405, '$class'})):contains(Target_N67405, erlang:get({'LogConfigTypeFactory':getInstance(), 'FACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67464) -> (erlang:get({Target_N67464, '$class'})):put(Target_N67464, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', 'Unknown':new(erlang:get({CommonStrings, 'EXCEPTION'}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getComponentType(This, Component) when (is_list(Component) orelse Component =:= undefined) ->
        try
        case (allbinary_java:index_of(Component, (fun(Target_N67685) -> (erlang:get({Target_N67685, '$class'})):toString(Target_N67685) end)(erlang:get({erlang:get({This, componentFactory}), 'ETHERNET'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N68406) -> (erlang:get({Target_N68406, '$class'})):toString(Target_N68406) end)(erlang:get({erlang:get({This, componentFactory}), 'ETHERNET'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67743) -> (erlang:get({Target_N67743, '$class'})):toString(Target_N67743) end)(erlang:get({erlang:get({This, componentFactory}), 'BRIDGE'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N68367) -> (erlang:get({Target_N68367, '$class'})):toString(Target_N68367) end)(erlang:get({erlang:get({This, componentFactory}), 'BRIDGE'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67801) -> (erlang:get({Target_N67801, '$class'})):toString(Target_N67801) end)(erlang:get({erlang:get({This, componentFactory}), 'IDE'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N68328) -> (erlang:get({Target_N68328, '$class'})):toString(Target_N68328) end)(erlang:get({erlang:get({This, componentFactory}), 'IDE'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67859) -> (erlang:get({Target_N67859, '$class'})):toString(Target_N67859) end)(erlang:get({erlang:get({This, componentFactory}), 'MULTIMEDIA'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N68289) -> (erlang:get({Target_N68289, '$class'})):toString(Target_N68289) end)(erlang:get({erlang:get({This, componentFactory}), 'MULTIMEDIA'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67917) -> (erlang:get({Target_N67917, '$class'})):toString(Target_N67917) end)(erlang:get({erlang:get({This, componentFactory}), 'SCSI'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N68250) -> (erlang:get({Target_N68250, '$class'})):toString(Target_N68250) end)(erlang:get({erlang:get({This, componentFactory}), 'SCSI'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N67975) -> (erlang:get({Target_N67975, '$class'})):toString(Target_N67975) end)(erlang:get({erlang:get({This, componentFactory}), 'USB'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N68211) -> (erlang:get({Target_N68211, '$class'})):toString(Target_N68211) end)(erlang:get({erlang:get({This, componentFactory}), 'USB'}))});
            false ->
            case (allbinary_java:index_of(Component, (fun(Target_N68033) -> (erlang:get({Target_N68033, '$class'})):toString(Target_N68033) end)(erlang:get({erlang:get({This, componentFactory}), 'VGA'}))) >= 0) of
            true ->
            throw({'$return', (fun(Target_N68172) -> (erlang:get({Target_N68172, '$class'})):toString(Target_N68172) end)(erlang:get({erlang:get({This, componentFactory}), 'VGA'}))});
            false ->
            case ((erlang:get({Component, '$class'})):compareTo(Component, (fun(Target_N68091) -> (erlang:get({Target_N68091, '$class'})):toString(Target_N68091) end)(erlang:get({erlang:get({This, componentFactory}), 'PCI'}))) =:= 0) of
            true ->
            throw({'$return', (fun(Target_N68133) -> (erlang:get({Target_N68133, '$class'})):toString(Target_N68133) end)(erlang:get({erlang:get({This, componentFactory}), 'PCI'}))});
            false -> ok
        end
        end
        end
        end
        end
        end
        end
        end,
        (fun(Target_N68440) -> (erlang:get({Target_N68440, '$class'})):toString(Target_N68440) end)(erlang:get({erlang:get({This, componentFactory}), 'UNKNOWN'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

