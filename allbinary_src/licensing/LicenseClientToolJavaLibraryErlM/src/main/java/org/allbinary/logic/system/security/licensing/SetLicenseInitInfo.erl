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
% import java.io.BufferedReader
% import java.io.InputStreamReader
% import org.allbinary.business.init.LicenseInitInfo
% import org.allbinary.business.init.LicenseInitInfoUtil
% import org.allbinary.logic.io.file.FileFactory
% import org.allbinary.globals.PATH_GLOBALS
% import java.io.File
% import java.io.FileReader
% import java.io.LineNumberReader
% import org.allbinary.util.BasicArrayList

-module('SetLicenseInitInfo').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, stdinput}, 'BufferedReader':new('InputStreamReader':new(erlang:get(allbinary_java:static_key('System', in))))),
    ok.

init_fields(This) ->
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
        (fun(Target_N65975) -> (erlang:get({Target_N65975, '$class'})):setFilePath(Target_N65975, (erlang:get(allbinary_java:static_key('PrintLicenseInitInfo', 'PATH')) + erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'}))) end)('LicenseInitInfoUtil':getInstance()),
        lists:foreach(fun(Index) ->
            (fun(Target_N66063) -> (erlang:get({Target_N66063, '$class'})):add(Target_N66063, array:get(Index, Options)) end)(erlang:get({This, vector}))
        end, lists:seq(1, array:size(Options) - 1)).

% throws Exception
getLicenseInitInfo(This) ->
        try
        LicenseInitInfoUtil = 'LicenseInitInfoUtil':getInstance(),
        case (fun(Target_N66284) -> (erlang:get({Target_N66284, '$class'})):isFile(Target_N66284, erlang:get({LicenseInitInfoUtil, 'INITFILENAME'})) end)('FileFactory':getInstance()) of
            true ->
            throw({'$return', (erlang:get({LicenseInitInfoUtil, '$class'})):read(LicenseInitInfoUtil)});
            false ->
            throw({'$return', 'LicenseInitInfo':new()})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createNewLicenseInitInfo(This, LicenceServerVector) ->
        try
            case (LicenceServerVector =:= undefined) of
                true ->
                erlang:error({'Exception', "null BasicArrayList Passed - Just Make Empty if you want"});
                false -> ok
            end,
            LicenseInitInfo = (erlang:get({This, '$class'})):getLicenseInitInfo(This),
            io:format("~ts~n", [allbinary_java:to_string("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")]),
            (erlang:get({LicenseInitInfo, '$class'})):clearServers(LicenseInitInfo),
            File = 'JavaFile':new(allbinary_java:string_concat([erlang:get(allbinary_java:static_key('PrintLicenseInitInfo', 'PATH')), "licenseservers.txt"])),
            Reader = 'FileReader':new(File),
            LineNumberReader = 'LineNumberReader':new(Reader),
            (fun Loop() -> case (erlang:get({LineNumberReader, '$class'})):ready(LineNumberReader) of true ->
                (erlang:get({LicenseInitInfo, '$class'})):addServer(LicenseInitInfo, (erlang:get({LineNumberReader, '$class'})):readLine(LineNumberReader)),
                Loop();
            false -> ok end end)(),
            (fun(Target_N66814) -> (erlang:get({Target_N66814, '$class'})):write(Target_N66814, LicenseInitInfo) end)('LicenseInitInfoUtil':getInstance()),
            (fun(Target_N66853) -> (erlang:get({Target_N66853, '$class'})):read(Target_N66853) end)('LicenseInitInfoUtil':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            io:format("~ts", [allbinary_java:to_string(allbinary_java:string_concat(["Error: ", E]))]),
            io:format("~p~n", [E])
        end.

% throws Exception
main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        InitInfo = 'SetLicenseInitInfo':new(Args),
        (erlang:get({InitInfo, '$class'})):createNewLicenseInitInfo(InitInfo, 'BasicArrayListD':new()).

