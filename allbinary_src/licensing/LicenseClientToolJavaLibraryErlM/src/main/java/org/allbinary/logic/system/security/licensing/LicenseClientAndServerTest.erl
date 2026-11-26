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
% import java.io.File
% import java.io.FileReader
% import java.io.LineNumberReader
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.business.init.LicenseInitInfo
% import org.allbinary.business.init.LicenseInitInfoUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient
% import org.allbinary.globals.PATH_GLOBALS
% import org.allbinary.util.BasicArrayList
% import org.allbinary.string.CommonStrings

-module('LicenseClientAndServerTest').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, vector}, 'BasicArrayListD':new()),
    ok.


new(Options) when (is_tuple(Options) orelse Options =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Options),
    This.

'$init'(This, Options) when (is_tuple(Options) orelse Options =:= undefined) ->
    init_fields(This),
        (fun(Target_N66001) -> (erlang:get({Target_N66001, '$class'})):setFilePath(Target_N66001, (erlang:get(allbinary_java:static_key('PrintLicenseInitInfo', 'PATH')) + erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'}))) end)('LicenseInitInfoUtil':getInstance()),
        lists:foreach(fun(Index) ->
            (fun(Target_N66089) -> (erlang:get({Target_N66089, '$class'})):add(Target_N66089, array:get(Index, Options)) end)(erlang:get({This, vector}))
        end, lists:seq(1, array:size(Options) - 1)),
        case (array:size(Options) < 2) of
            true ->
            File = 'JavaFile':new(allbinary_java:string_concat([erlang:get(allbinary_java:static_key('PrintLicenseInitInfo', 'PATH')), "testlicenseservers.txt"])),
            Reader = 'FileReader':new(File),
            LineNumberReader = 'LineNumberReader':new(Reader),
            (fun Loop() -> case (erlang:get({LineNumberReader, '$class'})):ready(LineNumberReader) of true ->
                (fun(Target_N66417) -> (erlang:get({Target_N66417, '$class'})):add(Target_N66417, (erlang:get({LineNumberReader, '$class'})):readLine(LineNumberReader)) end)(erlang:get({This, vector})),
                Loop();
            false -> ok end end)();
            false -> ok
        end.

test(This) ->
        StringBuffer = 'StringMaker':new(),
        try
            List = 'BasicArrayListD':new(),
            TESTING = "Testing with new licence:<br/>",
            PROCESSING = "Processing: <br/>",
            END = "<br/>End<br/>",
            RESULT = "Test Result: ",
            Size = (fun(Target_N66796) -> (erlang:get({Target_N66796, '$class'})):size(Target_N66796) end)(erlang:get({This, vector})),
            lists:foreach(fun(Index) ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, TESTING),
                ServerName = (fun(Target_N66880) -> (erlang:get({Target_N66880, '$class'})):get(Target_N66880, Index) end)(erlang:get({This, vector})),
                try
                    LicenseInitInfo = 'LicenseInitInfo':new(),
                    (erlang:get({LicenseInitInfo, '$class'})):addServer(LicenseInitInfo, ServerName),
                    (fun(Target_N67016) -> (erlang:get({Target_N67016, '$class'})):write(Target_N67016, LicenseInitInfo) end)('LicenseInitInfoUtil':getInstance()),
                    AbeClientInformation = 'AbeClientInformationInterfaceFactory':getInstance(),
                    XmlRpcAbeLicenseClient = 'XmlRpcAbeLicenseRetrievalClient':new(AbeClientInformation),
                    AbeLicenseInterface = (erlang:get({XmlRpcAbeLicenseClient, '$class'})):get(XmlRpcAbeLicenseClient, undefined),
                    case (AbeLicenseInterface =/= undefined) of
                        true ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PROCESSING),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({AbeLicenseInterface, '$class'})):toString(AbeLicenseInterface));
                        false -> ok
                    end,
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, END),
                    (fun(Target_N67341) -> (erlang:get({Target_N67341, '$class'})):putF(Target_N67341, allbinary_java:string_concat([RESULT, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), This, "test") end)(erlang:get({This, logUtil})),
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer))
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    (erlang:get({List, '$class'})):add(List, ServerName),
                    (fun(Target_N67489) -> (erlang:get({Target_N67489, '$class'})):put(Target_N67489, allbinary_java:string_concat(["Test Error: ", (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), This, "test", E) end)(erlang:get({This, logUtil}))
                end
            end, lists:seq(0, Size - 1)),
            (fun(Target_N67643) -> (erlang:get({Target_N67643, '$class'})):putF(Target_N67643, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Total Servers Failed: ", (erlang:get({List, '$class'})):size(List)]), " Failed Servers: "]), (erlang:get({List, '$class'})):toString(List)]), This, "test") end)(erlang:get({This, logUtil}))
        catch _:E_N67732 when E_N67732 =/= '$break', E_N67732 =/= '$continue', (not is_tuple(E_N67732) orelse element(1, E_N67732) =/= '$return') ->
            (fun(Target_N67743) -> (erlang:get({Target_N67743, '$class'})):put(Target_N67743, allbinary_java:string_concat(["Test Error: ", (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), This, "test", E_N67732) end)(erlang:get({This, logUtil}))
        end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        try
            LicensingTest = 'LicenseClientAndServerTest':new(Args),
            (erlang:get({LicensingTest, '$class'})):test(LicensingTest)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            LogUtil = 'LogUtil':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({'CommonStrings':getInstance(), 'EXCEPTION'}), "main()", "main()", E)
        end.

