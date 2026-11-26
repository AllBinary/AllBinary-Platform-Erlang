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
% package org.allbinary.business.init
% import org.allbinary.TsUtil
% import org.allbinary.globals.PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbDataInputStream
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.AbFileInputStream
% import org.allbinary.logic.io.DataOutputStreamFactory
% import org.allbinary.logic.io.FileStreamFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.crypt.DatabaseEncoder
% import org.allbinary.logic.system.security.crypt.WeakCrypt
% import org.allbinary.string.CommonLabels

-module('LicenseInitInfoUtil').
-allbinary_package('org.allbinary.business.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LicenseInitInfoUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, 'INITFILENAME'}, "licenseinitdata.dat"),
    erlang:put({This, 'ABOUT'}, "about"),
    erlang:put({This, 'PRIVACY_POLICY'}, "privacy_policy"),
    erlang:put({This, filePath}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('LicenseInitInfoUtil', instance)).

setFilePath(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        erlang:put({This, filePath}, FilePath).

% throws Exception
write(This, InitData) ->
        case (erlang:get({This, filePath}) =:= erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})) of
            true ->
            erlang:put({This, filePath}, ('URLGLOBALS':getMainPath() + erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'})));
            false -> ok
        end,
        try
            TsUtil = 'TsUtil':getInstance(),
            DataOutputStream = (fun(Target_N66642) -> (erlang:get({Target_N66642, '$class'})):getInstance(Target_N66642, erlang:get({This, filePath}), erlang:get({This, 'INITFILENAME'})) end)('DataOutputStreamFactory':getInstance()),
            LicenseIdCrypted = (erlang:get({TsUtil, '$class'})):getByteArray(TsUtil, (fun(Target_N66742) -> (erlang:get({Target_N66742, '$class'})):encrypt(Target_N66742, (erlang:get({InitData, '$class'})):getLicenseId(InitData)) end)('WeakCrypt':new(1))),
            (erlang:get({DataOutputStream, '$class'})):writeUTF(DataOutputStream, 'DatabaseEncoder':encode(LicenseIdCrypted)),
            NumberOfLicenseServers = (erlang:get({InitData, '$class'})):getNumberOfServers(InitData),
            (erlang:get({DataOutputStream, '$class'})):writeInt(DataOutputStream, NumberOfLicenseServers),
            erlang:put({local, ?MODULE, 'N66447', licenseServerCrypted}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66447', licenseServerCrypted}, (erlang:get({TsUtil, '$class'})):getByteArray(TsUtil, (fun(Target_N67002) -> (erlang:get({Target_N67002, '$class'})):encrypt(Target_N67002, (erlang:get({InitData, '$class'})):getServer(InitData, Index)) end)('WeakCrypt':new(3)))),
                (erlang:get({DataOutputStream, '$class'})):writeUTF(DataOutputStream, 'DatabaseEncoder':encode(erlang:get({local, ?MODULE, 'N66447', licenseServerCrypted})))
            end, lists:seq(0, NumberOfLicenseServers - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67194) -> (erlang:get({Target_N67194, '$class'})):put(Target_N67194, allbinary_java:string_concat(["Command Failed: ", erlang:get({This, 'INITFILENAME'})]), This, "write", E) end)(erlang:get({This, logUtil})),
            (fun(Target_N67259) -> (erlang:get({Target_N67259, '$class'})):delete(Target_N67259, erlang:get({This, filePath}), erlang:get({This, 'INITFILENAME'})) end)('FileStreamFactory':getInstance()),
            erlang:error(E)
        end.

% throws Exception
read(This) ->
        (erlang:get({This, '$class'})):readAgain(This, 0).

% throws Exception
readAgain(This, InitializeCounter) when is_integer(InitializeCounter) ->
        try
        METHOD_NAME = "readAgain",
        case (erlang:get({This, filePath}) =:= erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})) of
            true ->
            erlang:put({This, filePath}, ('URLGLOBALS':getMainPath() + erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'})));
            false -> ok
        end,
        try
            (fun(Target_N67634) -> (erlang:get({Target_N67634, '$class'})):putF(Target_N67634, allbinary_java:string_concat(["LicenseInitInfo File: ", erlang:get({This, 'INITFILENAME'})]), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            FileStreamFactory = 'FileStreamFactory':getInstance(),
            IFile = (erlang:get({FileStreamFactory, '$class'})):getFileInputStreamInstance(FileStreamFactory, erlang:get({This, filePath}), erlang:get({This, 'INITFILENAME'})),
            case (IFile =/= undefined) of
                true ->
                IData = 'AbDataInputStream':new(IFile),
                InitInfo = 'LicenseInitInfo':new(),
                erlang:put({local, ?MODULE, 'N67466', decodedByteArray}, 'DatabaseEncoder':decode((erlang:get({IData, '$class'})):readUTF(IData))),
                LicenseIdDecoded = allbinary_java:to_string(erlang:get({local, ?MODULE, 'N67466', decodedByteArray})),
                (erlang:get({InitInfo, '$class'})):setLicenseId(InitInfo, (fun(Target_N68134) -> (erlang:get({Target_N68134, '$class'})):decrypt(Target_N68134, LicenseIdDecoded) end)('WeakCrypt':new(1))),
                NumberOfLicenseServers = (erlang:get({IData, '$class'})):readInt(IData),
                NEXT_FILE = (fun(Target_N68232) -> (erlang:get({Target_N68232, '$class'})):toString(Target_N68232) end)((fun(Target_N68239) -> (erlang:get({Target_N68239, '$class'})):append(Target_N68239, " License Server From File: ") end)((fun(Target_N68246) -> (erlang:get({Target_N68246, '$class'})):append(Target_N68246, erlang:get({'CommonLabels':getInstance(), 'NEXT'})) end)('StringMaker':new()))),
                erlang:put({local, ?MODULE, 'N67466', licenseServerDecoded}, undefined),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N67466', decodedByteArray}, 'DatabaseEncoder':decode((erlang:get({IData, '$class'})):readUTF(IData))),
                    erlang:put({local, ?MODULE, 'N67466', licenseServerDecoded}, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N67466', decodedByteArray}))),
                    (erlang:get({InitInfo, '$class'})):setServer(InitInfo, (fun(Target_N68465) -> (erlang:get({Target_N68465, '$class'})):decrypt(Target_N68465, erlang:get({local, ?MODULE, 'N67466', licenseServerDecoded})) end)('WeakCrypt':new(3)), Index),
                    (fun(Target_N68517) -> (erlang:get({Target_N68517, '$class'})):putF(Target_N68517, allbinary_java:string_concat([NEXT_FILE, (erlang:get({InitInfo, '$class'})):getServer(InitInfo, Index)]), This, METHOD_NAME) end)(erlang:get({This, logUtil}))
                end, lists:seq(0, NumberOfLicenseServers - 1)),
                throw({'$return', InitInfo});
                false ->
                erlang:error({'Exception', allbinary_java:string_concat(["Could Not Load License InitInfo: ", erlang:get({This, 'INITFILENAME'})])})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            try
                (fun(Target_N68699) -> (erlang:get({Target_N68699, '$class'})):put(Target_N68699, allbinary_java:string_concat(["Command Failed: ", erlang:get({This, 'INITFILENAME'})]), This, METHOD_NAME, E) end)(erlang:get({This, logUtil}))
            catch _:E2 when E2 =/= '$break', E2 =/= '$continue', (not is_tuple(E2) orelse element(1, E2) =/= '$return') ->
                (fun(Target_N68780) -> (erlang:get({Target_N68780, '$class'})):put(Target_N68780, allbinary_java:string_concat(["LicenseInitInfo Read Retry: ", erlang:get({This, 'INITFILENAME'})]), This, "readAgain()", E2) end)(erlang:get({This, logUtil}))
            end,
            erlang:error({'Exception', allbinary_java:string_concat(["LicenseInitInfo Read Error: ", erlang:get({This, 'INITFILENAME'})])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getFilePath(This) ->
        erlang:get({This, filePath}).

