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
% import org.allbinary.globals.PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbDataInputStream
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.AbFileLocalInputStream
% import org.allbinary.logic.io.DataOutputStreamFactory
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.crypt.DatabaseEncoder
% import org.allbinary.logic.system.security.crypt.WeakCrypt
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InstallerInfo').
-allbinary_package('org.allbinary.business.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'InstallerInfo':new()),
    erlang:put({?MODULE, 'INITFILENAME'}, "installerdata.dat"),
    erlang:put({?MODULE, 'PACKAGE'}, erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'})),
    erlang:put({?MODULE, userName}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({?MODULE, password}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({?MODULE, hasRead}, false),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
write(This) ->
        FILEABPATH = 'AbPath':new(allbinary_java:string_concat(['URLGLOBALS':getMainPath(), erlang:get(allbinary_java:static_key('InstallerInfo', 'PACKAGE'))]), erlang:get(allbinary_java:static_key('InstallerInfo', 'INITFILENAME'))),
        try
            NewFile = 'AbFile':createAbFileFromAbPath(FILEABPATH),
            (erlang:get({NewFile, '$class'})):createNewFile(NewFile),
            DataOutputStream = (fun(Target_N66630) -> (erlang:get({Target_N66630, '$class'})):getInstanceForAbFile(Target_N66630, NewFile) end)('DataOutputStreamFactory':getInstance()),
            CryptedUserName = (fun(Target_N66692) -> (erlang:get({Target_N66692, '$class'})):getBytes(Target_N66692) end)((fun(Target_N66699) -> (erlang:get({Target_N66699, '$class'})):encrypt(Target_N66699, (erlang:get({This, '$class'})):getUserName(This)) end)('WeakCrypt':new(1))),
            CryptedPassword = (fun(Target_N66769) -> (erlang:get({Target_N66769, '$class'})):getBytes(Target_N66769) end)((fun(Target_N66776) -> (erlang:get({Target_N66776, '$class'})):encrypt(Target_N66776, (erlang:get({This, '$class'})):getPassword(This)) end)('WeakCrypt':new(2))),
            (erlang:get({DataOutputStream, '$class'})):writeUTF(DataOutputStream, 'DatabaseEncoder':encode(CryptedUserName)),
            (erlang:get({DataOutputStream, '$class'})):writeUTF(DataOutputStream, 'DatabaseEncoder':encode(CryptedPassword)),
            erlang:put(allbinary_java:static_key('InstallerInfo', hasRead), false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66979) -> (erlang:get({Target_N66979, '$class'})):contains(Target_N66979, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67038) -> (erlang:get({Target_N67038, '$class'})):putF(Target_N67038, "Failed", This, "write") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

% throws Exception
read(This) ->
        FILEABPATH = 'AbPath':new(allbinary_java:string_concat(['URLGLOBALS':getMainPath(), erlang:get(allbinary_java:static_key('InstallerInfo', 'PACKAGE'))]), erlang:get(allbinary_java:static_key('InstallerInfo', 'INITFILENAME'))),
        try
            File = 'AbFile':createAbFileFromAbPath(FILEABPATH),
            case (erlang:get({File, '$class'})):isFile(File) of
                true ->
                IFile = 'AbFileLocalInputStream':new(File),
                IData = 'AbDataInputStream':new(IFile),
                DecryptedUserName = allbinary_java:to_string('DatabaseEncoder':decode((erlang:get({IData, '$class'})):readUTF(IData))),
                DecryptedPassword = allbinary_java:to_string('DatabaseEncoder':decode((erlang:get({IData, '$class'})):readUTF(IData))),
                (erlang:get({This, '$class'})):setUserName(This, (fun(Target_N67726) -> (erlang:get({Target_N67726, '$class'})):decrypt(Target_N67726, DecryptedUserName) end)('WeakCrypt':new(1))),
                (erlang:get({This, '$class'})):setPassword(This, (fun(Target_N67782) -> (erlang:get({Target_N67782, '$class'})):decrypt(Target_N67782, DecryptedPassword) end)('WeakCrypt':new(2)));
                false ->
                case (fun(Target_N67333) -> (erlang:get({Target_N67333, '$class'})):contains(Target_N67333, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67392) -> (erlang:get({Target_N67392, '$class'})):putF(Target_N67392, allbinary_java:string_concat(["Not a File - Failed Loading: ", (erlang:get({FILEABPATH, '$class'})):toString(FILEABPATH)]), This, "read") end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67841) -> (erlang:get({Target_N67841, '$class'})):contains(Target_N67841, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67900) -> (erlang:get({Target_N67900, '$class'})):putF(Target_N67900, "Failed", This, "read") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

setHasRead(Value) when is_boolean(Value) ->
        erlang:put(allbinary_java:static_key('InstallerInfo', hasRead), Value).

setUserName(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        erlang:put(allbinary_java:static_key('InstallerInfo', userName), UserName).

setPassword(This, Password) when (is_list(Password) orelse Password =:= undefined) ->
        erlang:put(allbinary_java:static_key('InstallerInfo', password), Password).

% throws Exception
updateIfNeeded(This) ->
        case (not erlang:get(allbinary_java:static_key('InstallerInfo', hasRead))) of
            true ->
            erlang:put(allbinary_java:static_key('InstallerInfo', hasRead), true),
            (erlang:get({This, '$class'})):read(This),
            case ((erlang:get(allbinary_java:static_key('InstallerInfo', userName)) =:= undefined) orelse (erlang:get(allbinary_java:static_key('InstallerInfo', password)) =:= undefined)) of
                true ->
                case (fun(Target_N68374) -> (erlang:get({Target_N68374, '$class'})):contains(Target_N68374, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68433) -> (erlang:get({Target_N68433, '$class'})):putF(Target_N68433, "Failed", This, "updateIfNeeded") end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end.

% throws Exception
getUserName(This) ->
        (erlang:get({This, '$class'})):updateIfNeeded(This),
        erlang:get(allbinary_java:static_key('InstallerInfo', userName)).

% throws Exception
getPassword(This) ->
        (erlang:get({This, '$class'})):updateIfNeeded(This),
        erlang:get(allbinary_java:static_key('InstallerInfo', password)).

% throws Exception
isValid(This, UserName, Password) when (is_list(UserName) orelse UserName =:= undefined), (is_list(Password) orelse Password =:= undefined) ->
        try
        (erlang:get({This, '$class'})):updateIfNeeded(This),
        case ((((erlang:get(allbinary_java:static_key(?MODULE, userName)) =/= undefined) andalso ((fun(Target_N68721) -> (erlang:get({Target_N68721, '$class'})):compareTo(Target_N68721, UserName) end)(erlang:get(allbinary_java:static_key(?MODULE, userName))) =:= 0)) andalso (erlang:get(allbinary_java:static_key(?MODULE, password)) =/= undefined)) andalso ((fun(Target_N68781) -> (erlang:get({Target_N68781, '$class'})):compareTo(Target_N68781, Password) end)(erlang:get(allbinary_java:static_key(?MODULE, password))) =:= 0)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

