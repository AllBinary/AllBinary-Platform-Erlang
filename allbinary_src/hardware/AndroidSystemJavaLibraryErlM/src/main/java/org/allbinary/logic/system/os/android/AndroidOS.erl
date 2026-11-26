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
% import org.allbinary.android.AndroidInfoFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.string.CommonSeps

-module('AndroidOS').
-allbinary_package('org.allbinary.logic.system.os.android').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GenericOperatingSystem']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GenericOperatingSystem', Function, Arguments).

init_fields(This) ->
    erlang:put({This, stringBuffer}, 'StringMaker':new()),
    erlang:put({This, 'DEVICE_ID'}, "DeviceId"),
    erlang:put({This, 'DEVICE_SOFTWARE_VERSION'}, "DeviceSoftwareVersion"),
    erlang:put({This, 'LINE_1_NUMBER'}, "Line1Number"),
    erlang:put({This, 'OUYA'}, "ouya"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GenericOperatingSystem':'$init'(This),
    init_fields(This),
        SDK_VERSION = (fun(Target_N65905) -> (erlang:get({Target_N65905, '$class'})):getVersion(Target_N65905) end)('AndroidInfoFactory':getInstance()),
        case (SDK_VERSION > 10) of
            true ->
            erlang:put({This, scalable}, true);
            false -> ok
        end,
        Properties = 'AndroidSystemProperties':getInstance(),
        CommonStrings = 'CommonSeps':getInstance(),
        (fun(Target_N66096) -> (erlang:get({Target_N66096, '$class'})):append(Target_N66096, erlang:get({This, 'DEVICE_ID'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66133) -> (erlang:get({Target_N66133, '$class'})):append(Target_N66133, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66175) -> (erlang:get({Target_N66175, '$class'})):append(Target_N66175, (erlang:get({Properties, '$class'})):getDeviceId(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66217) -> (erlang:get({Target_N66217, '$class'})):append(Target_N66217, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):append(Target_N66259, erlang:get({This, 'DEVICE_SOFTWARE_VERSION'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66296) -> (erlang:get({Target_N66296, '$class'})):append(Target_N66296, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66338) -> (erlang:get({Target_N66338, '$class'})):append(Target_N66338, (erlang:get({Properties, '$class'})):getDeviceSoftwareVersion(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66380) -> (erlang:get({Target_N66380, '$class'})):append(Target_N66380, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66422) -> (erlang:get({Target_N66422, '$class'})):append(Target_N66422, erlang:get({This, 'LINE_1_NUMBER'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66459) -> (erlang:get({Target_N66459, '$class'})):append(Target_N66459, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66501) -> (erlang:get({Target_N66501, '$class'})):append(Target_N66501, (erlang:get({Properties, '$class'})):getLine1Number(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66543) -> (erlang:get({Target_N66543, '$class'})):append(Target_N66543, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66585) -> (erlang:get({Target_N66585, '$class'})):append(Target_N66585, "NetworkCountryIso") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66615) -> (erlang:get({Target_N66615, '$class'})):append(Target_N66615, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66657) -> (erlang:get({Target_N66657, '$class'})):append(Target_N66657, (erlang:get({Properties, '$class'})):getNetworkCountryIso(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66699) -> (erlang:get({Target_N66699, '$class'})):append(Target_N66699, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66741) -> (erlang:get({Target_N66741, '$class'})):append(Target_N66741, "NetworkOperator") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66771) -> (erlang:get({Target_N66771, '$class'})):append(Target_N66771, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66813) -> (erlang:get({Target_N66813, '$class'})):append(Target_N66813, (erlang:get({Properties, '$class'})):getNetworkOperator(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66855) -> (erlang:get({Target_N66855, '$class'})):append(Target_N66855, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66897) -> (erlang:get({Target_N66897, '$class'})):append(Target_N66897, "NetworkOperatorName") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66927) -> (erlang:get({Target_N66927, '$class'})):append(Target_N66927, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N66969) -> (erlang:get({Target_N66969, '$class'})):append(Target_N66969, (erlang:get({Properties, '$class'})):getNetworkOperatorName(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67011) -> (erlang:get({Target_N67011, '$class'})):append(Target_N67011, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67053) -> (erlang:get({Target_N67053, '$class'})):append(Target_N67053, "NetworkType") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67083) -> (erlang:get({Target_N67083, '$class'})):append(Target_N67083, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67125) -> (erlang:get({Target_N67125, '$class'})):appendint(Target_N67125, trunc((erlang:get({Properties, '$class'})):getNetworkType(Properties))) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):append(Target_N67167, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67209) -> (erlang:get({Target_N67209, '$class'})):append(Target_N67209, "PhoneType") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):append(Target_N67239, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67281) -> (erlang:get({Target_N67281, '$class'})):appendint(Target_N67281, trunc((erlang:get({Properties, '$class'})):getPhoneType(Properties))) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67323) -> (erlang:get({Target_N67323, '$class'})):append(Target_N67323, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67365) -> (erlang:get({Target_N67365, '$class'})):append(Target_N67365, "SimCountryIso") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67395) -> (erlang:get({Target_N67395, '$class'})):append(Target_N67395, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67437) -> (erlang:get({Target_N67437, '$class'})):append(Target_N67437, (erlang:get({Properties, '$class'})):getSimCountryIso(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67479) -> (erlang:get({Target_N67479, '$class'})):append(Target_N67479, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67521) -> (erlang:get({Target_N67521, '$class'})):append(Target_N67521, "SimOperator") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67551) -> (erlang:get({Target_N67551, '$class'})):append(Target_N67551, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67593) -> (erlang:get({Target_N67593, '$class'})):append(Target_N67593, (erlang:get({Properties, '$class'})):getSimOperator(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67635) -> (erlang:get({Target_N67635, '$class'})):append(Target_N67635, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67677) -> (erlang:get({Target_N67677, '$class'})):append(Target_N67677, "SimOperatorName") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67707) -> (erlang:get({Target_N67707, '$class'})):append(Target_N67707, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67749) -> (erlang:get({Target_N67749, '$class'})):append(Target_N67749, (erlang:get({Properties, '$class'})):getSimOperatorName(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67791) -> (erlang:get({Target_N67791, '$class'})):append(Target_N67791, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67833) -> (erlang:get({Target_N67833, '$class'})):append(Target_N67833, "SimSerialNumber") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67863) -> (erlang:get({Target_N67863, '$class'})):append(Target_N67863, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67905) -> (erlang:get({Target_N67905, '$class'})):append(Target_N67905, (erlang:get({Properties, '$class'})):getSimSerialNumber(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67947) -> (erlang:get({Target_N67947, '$class'})):append(Target_N67947, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N67989) -> (erlang:get({Target_N67989, '$class'})):append(Target_N67989, "SubscriberId") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68019) -> (erlang:get({Target_N68019, '$class'})):append(Target_N68019, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68061) -> (erlang:get({Target_N68061, '$class'})):append(Target_N68061, (erlang:get({Properties, '$class'})):getSubscriberId(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68103) -> (erlang:get({Target_N68103, '$class'})):append(Target_N68103, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68145) -> (erlang:get({Target_N68145, '$class'})):append(Target_N68145, "VoiceMailAlphaTag") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68175) -> (erlang:get({Target_N68175, '$class'})):append(Target_N68175, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68217) -> (erlang:get({Target_N68217, '$class'})):append(Target_N68217, (erlang:get({Properties, '$class'})):getVoiceMailAlphaTag(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68259) -> (erlang:get({Target_N68259, '$class'})):append(Target_N68259, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68301) -> (erlang:get({Target_N68301, '$class'})):append(Target_N68301, "VoiceMailNumber") end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68331) -> (erlang:get({Target_N68331, '$class'})):append(Target_N68331, erlang:get({CommonStrings, 'EQUALS'})) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68373) -> (erlang:get({Target_N68373, '$class'})):append(Target_N68373, (erlang:get({Properties, '$class'})):getVoiceMailNumber(Properties)) end)(erlang:get({This, stringBuffer})),
        (fun(Target_N68415) -> (erlang:get({Target_N68415, '$class'})):append(Target_N68415, erlang:get({CommonStrings, 'SPACE'})) end)(erlang:get({This, stringBuffer})).

isOverScan(This) ->
        try
        Properties = 'AndroidSystemProperties':getInstance(),
        case (allbinary_java:index_of((fun(Target_N68582) -> (erlang:get({Target_N68582, '$class'})):toLowerCase(Target_N68582) end)((erlang:get({Properties, '$class'})):getDevice(Properties)), erlang:get({This, 'OUYA'})) >= 0) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getOverScanXPercent(This) ->
        90.

getOverScanYPercent(This) ->
        90.

toString(This) ->
        OsBuffer = 'StringMaker':new(),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, 'GenericOperatingSystem':toString(This)),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, "Other System Info: \n"),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, (fun(Target_N68944) -> (erlang:get({Target_N68944, '$class'})):toString(Target_N68944) end)(erlang:get({This, stringBuffer}))),
        (erlang:get({OsBuffer, '$class'})):toString(OsBuffer).

