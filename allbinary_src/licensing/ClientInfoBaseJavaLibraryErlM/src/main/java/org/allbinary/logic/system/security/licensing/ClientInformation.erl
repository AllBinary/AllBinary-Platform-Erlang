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
% package org.allbinary.logic.system.security.licensing
% import org.allbinary.TsUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.hardware.HardwareInterface
% import org.allbinary.logic.system.hardware.SystemHardwareFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.NoOperatingSystem
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable

-module('ClientInformation').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AbeClientInformationInterface
-allbinary_implements(['AbeClientInformationInterface']).

init_fields(This) ->
    erlang:put({This, operatingSystemInterface}, erlang:get(allbinary_java:static_key('NoOperatingSystem', 'NO_OPERATING_SYSTEM'))),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, shortName, undefined),
    allbinary_java:init_field(This, version, undefined),
    allbinary_java:init_field(This, specialName, undefined),
    erlang:put({This, hardSale}, true),
    erlang:put({This, licenseId}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, licenseServers}, (fun(Target_N66284) -> (erlang:get({Target_N66284, '$class'})):getImmutableInstance(Target_N66284) end)('BasicArrayListUtil':getInstance())),
    ok.


new(Name, Version, SpecialName, ShortName) when (is_list(Name) orelse Name =:= undefined), (is_list(Version) orelse Version =:= undefined), (is_list(SpecialName) orelse SpecialName =:= undefined), (is_list(ShortName) orelse ShortName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Version, SpecialName, ShortName),
    This.

'$init'(This, Name, Version, SpecialName, ShortName) when (is_list(Name) orelse Name =:= undefined), (is_list(Version) orelse Version =:= undefined), (is_list(SpecialName) orelse SpecialName =:= undefined), (is_list(ShortName) orelse ShortName =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, version}, Version),
        erlang:put({This, specialName}, SpecialName),
        erlang:put({This, shortName}, (fun(Target_N66433) -> (erlang:get({Target_N66433, '$class'})):toString(Target_N66433) end)((fun(Target_N66440) -> (erlang:get({Target_N66440, '$class'})):append(Target_N66440, Version) end)((fun(Target_N66447) -> (erlang:get({Target_N66447, '$class'})):append(Target_N66447, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((fun(Target_N66454) -> (erlang:get({Target_N66454, '$class'})):append(Target_N66454, ShortName) end)('StringMaker':new()))))),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        ok.

getOperatingSystemInterface(This) ->
        erlang:get({This, operatingSystemInterface}).

getName(This) ->
        erlang:get({This, name}).

getSpecialName(This) ->
        erlang:get({This, specialName}).

getVersion(This) ->
        erlang:get({This, version}).

getLicenseId(This) ->
        erlang:get({This, licenseId}).

getLicenseServers(This) ->
        erlang:get({This, licenseServers}).

getLicenseServer(This, Index) when is_integer(Index) ->
        array:get(Index, erlang:get({erlang:get({This, licenseServers}), objectArray})).

getNumberOfLicenseServers(This) ->
        (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):size(Target_N67167) end)(erlang:get({This, licenseServers})).

toHashtable(This) ->
        AbeClientInformationData = 'AbeClientInformationData':getInstance(),
        GenericOperatingSystem = (erlang:get({This, '$class'})):getOperatingSystemInterface(This),
        ClientInfoHashtable = (fun(Target_N67341) -> (erlang:get({Target_N67341, '$class'})):createHashtable(Target_N67341) end)('StdUtil':getInstance()),
        (erlang:get({ClientInfoHashtable, '$class'})):put(ClientInfoHashtable, erlang:get({AbeClientInformationData, 'NAME'}), erlang:get({This, name})),
        (erlang:get({ClientInfoHashtable, '$class'})):put(ClientInfoHashtable, erlang:get({AbeClientInformationData, 'VERSION'}), erlang:get({This, version})),
        (erlang:get({ClientInfoHashtable, '$class'})):put(ClientInfoHashtable, erlang:get({AbeClientInformationData, 'SPECIALNAME'}), erlang:get({This, specialName})),
        (erlang:get({ClientInfoHashtable, '$class'})):put(ClientInfoHashtable, erlang:get({AbeClientInformationData, 'LICENSEID'}), (erlang:get({This, '$class'})):getLicenseId(This)),
        (erlang:get({ClientInfoHashtable, '$class'})):put(ClientInfoHashtable, erlang:get({AbeClientInformationData, 'OSNAME'}), (erlang:get({GenericOperatingSystem, '$class'})):getName(GenericOperatingSystem)),
        (erlang:get({ClientInfoHashtable, '$class'})):put(ClientInfoHashtable, erlang:get({AbeClientInformationData, 'OSARCH'}), (erlang:get({GenericOperatingSystem, '$class'})):getArch(GenericOperatingSystem)),
        (erlang:get({ClientInfoHashtable, '$class'})):put(ClientInfoHashtable, erlang:get({AbeClientInformationData, 'OSVERSION'}), (erlang:get({GenericOperatingSystem, '$class'})):getVersion(GenericOperatingSystem)),
        (erlang:get({ClientInfoHashtable, '$class'})):put(ClientInfoHashtable, erlang:get({AbeClientInformationData, 'OS'}), (erlang:get({GenericOperatingSystem, '$class'})):toString(GenericOperatingSystem)),
        HardwareInterface = (fun(Target_N67838) -> (erlang:get({Target_N67838, '$class'})):getInstance(Target_N67838, GenericOperatingSystem) end)('SystemHardwareFactory':getInstance()),
        HardwareString = (erlang:get({HardwareInterface, '$class'})):toString(HardwareInterface),
        (erlang:get({ClientInfoHashtable, '$class'})):put(ClientInfoHashtable, erlang:get({AbeClientInformationData, 'HARDWARE'}), HardwareString),
        ClientInfoHashtable.

isSameId(This, AlicenseId) when (is_list(AlicenseId) orelse AlicenseId =:= undefined) ->
        try
        case ((fun(Target_N68062) -> (erlang:get({Target_N68062, '$class'})):compareTo(Target_N68062, (erlang:get({This, '$class'})):getLicenseId(This), AlicenseId) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isLargerOrDifferentServerList(This, List) ->
        try
        Size = ((erlang:get({List, '$class'})):size(List) - 1),
        CurrentSize = ((fun(Target_N68273) -> (erlang:get({Target_N68273, '$class'})):size(Target_N68273) end)(erlang:get({This, licenseServers})) - 1),
        case (Size > CurrentSize) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            NewServerName = array:get(Index, erlang:get({List, objectArray})),
            lists:foreach(fun(Index2) ->
                NextOldServerName = array:get(Index, erlang:get({erlang:get({This, licenseServers}), objectArray})),
                case ((fun(Target_N68523) -> (erlang:get({Target_N68523, '$class'})):compareTo(Target_N68523, NewServerName, NextOldServerName) end)(erlang:get({This, tsUtil})) =/= 0) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end, lists:seq(CurrentSize, 0, -1))
        end, lists:seq(Size, 0, -1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setHardSale(This, HardSale) when is_boolean(HardSale) ->
        erlang:put({This, hardSale}, HardSale).

isHardSale(This) ->
        erlang:get({This, hardSale}).

setOperatingSystemInterface(This, OperatingSystemInterface) ->
        erlang:put({This, operatingSystemInterface}, OperatingSystemInterface).

setLicenseId(This, LicenseId) when (is_list(LicenseId) orelse LicenseId =:= undefined) ->
        erlang:put({This, licenseId}, LicenseId).

setLicenseServers(This, LicenseServers) ->
        erlang:put({This, licenseServers}, LicenseServers).

toShortString(This) ->
        erlang:get({This, shortName}).

