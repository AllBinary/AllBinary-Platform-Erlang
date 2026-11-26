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
% import org.allbinary.logic.java.character.CharacterSet
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonSeps

-module('GenericOperatingSystem').
-allbinary_package('org.allbinary.logic.system.os').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OperatingSystemInterface
-allbinary_implements(['OperatingSystemInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, osName, undefined),
    allbinary_java:init_field(This, osArch, undefined),
    allbinary_java:init_field(This, osVersion, undefined),
    erlang:put({This, characterSet}, 'CharacterSet':new()),
    erlang:put({This, scalable}, false),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        SystemProperties = 'SystemProperties':getInstance(),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        EMPTY_STRING = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({SystemProperties, '$class'})):getName(SystemProperties)) of
            true ->
            erlang:put({This, osName}, EMPTY_STRING);
            false ->
            erlang:put({This, osName}, (erlang:get({SystemProperties, '$class'})):getName(SystemProperties))
        end,
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({SystemProperties, '$class'})):getArch(SystemProperties)) of
            true ->
            erlang:put({This, osArch}, EMPTY_STRING);
            false ->
            erlang:put({This, osArch}, (erlang:get({SystemProperties, '$class'})):getArch(SystemProperties))
        end,
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({SystemProperties, '$class'})):getVersion(SystemProperties)) of
            true ->
            erlang:put({This, osVersion}, EMPTY_STRING);
            false ->
            erlang:put({This, osVersion}, (erlang:get({SystemProperties, '$class'})):getVersion(SystemProperties))
        end.

getName(This) ->
        erlang:get({This, osName}).

getVersion(This) ->
        erlang:get({This, osVersion}).

getArch(This) ->
        erlang:get({This, osArch}).

getCharacterSet(This) ->
        erlang:get({This, characterSet}).

isOverScan(This) ->
        false.

getOverScanXPercent(This) ->
        100.

getOverScanYPercent(This) ->
        100.

isScalable(This) ->
        erlang:get({This, scalable}).

isAutoHide(This) ->
        false.

toString(This) ->
        NEW_LINE = erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}),
        OsBuffer = 'StringMaker':new(),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, "Operating System Info: \n"),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, NEW_LINE),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, (erlang:get({This, '$class'})):getArch(This)),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, NEW_LINE),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, (erlang:get({This, '$class'})):getVersion(This)),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, NEW_LINE),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, (fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):toString(Target_N67268, (erlang:get({This, '$class'})):getCharacterSet(This)) end)('StringUtil':getInstance())),
        (erlang:get({OsBuffer, '$class'})):append(OsBuffer, NEW_LINE),
        (erlang:get({OsBuffer, '$class'})):toString(OsBuffer).

