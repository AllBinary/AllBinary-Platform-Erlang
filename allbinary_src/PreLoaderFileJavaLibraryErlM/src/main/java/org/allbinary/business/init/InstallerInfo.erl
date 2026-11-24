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
    put({?MODULE, instance}, 'InstallerInfo':new()),
    put({?MODULE, 'INITFILENAME'}, "installerdata.dat"),
    put({?MODULE, 'PACKAGE'}, get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'})),
    put({?MODULE, userName}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    put({?MODULE, password}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    put({?MODULE, hasRead}, false),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
write(This) ->
        FILEABPATH = 'AbPath':new(allbinary_java:string_concat(['URLGLOBALS':getMainPath(), get(allbinary_java:static_key('InstallerInfo', 'PACKAGE'))]), get(allbinary_java:static_key('InstallerInfo', 'INITFILENAME'))),
        try
            NewFile = 'AbFile':createAbFileFromAbPath(FILEABPATH),
            (get({NewFile, '$class'})):createNewFile(NewFile),
            DataOutputStream = (fun(Target_N66630) -> (get({Target_N66630, '$class'})):getInstanceForAbFile(Target_N66630, NewFile) end)('DataOutputStreamFactory':getInstance()),
            CryptedUserName = (fun(Target_N66692) -> (get({Target_N66692, '$class'})):getBytes(Target_N66692) end)((fun(Target_N66699) -> (get({Target_N66699, '$class'})):encrypt(Target_N66699, (get({This, '$class'})):getUserName(This)) end)('WeakCrypt':new(1))),
            CryptedPassword = (fun(Target_N66769) -> (get({Target_N66769, '$class'})):getBytes(Target_N66769) end)((fun(Target_N66776) -> (get({Target_N66776, '$class'})):encrypt(Target_N66776, (get({This, '$class'})):getPassword(This)) end)('WeakCrypt':new(2))),
            (get({DataOutputStream, '$class'})):writeUTF(DataOutputStream, 'DatabaseEncoder':encode(CryptedUserName)),
            (get({DataOutputStream, '$class'})):writeUTF(DataOutputStream, 'DatabaseEncoder':encode(CryptedPassword)),
            put(allbinary_java:static_key('InstallerInfo', hasRead), false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66979) -> (get({Target_N66979, '$class'})):contains(Target_N66979, get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Failed", This, "write");
                false -> ok
            end,
            erlang:error(E)
        end.

% throws Exception
read(This) ->
        FILEABPATH = 'AbPath':new(allbinary_java:string_concat(['URLGLOBALS':getMainPath(), get(allbinary_java:static_key('InstallerInfo', 'PACKAGE'))]), get(allbinary_java:static_key('InstallerInfo', 'INITFILENAME'))),
        try
            File = 'AbFile':createAbFileFromAbPath(FILEABPATH),
            case (get({File, '$class'})):isFile(File) of
                true ->
                IFile = 'AbFileLocalInputStream':new(File),
                IData = 'AbDataInputStream':new(IFile),
                DecryptedUserName = allbinary_java:to_string('DatabaseEncoder':decode((get({IData, '$class'})):readUTF(IData))),
                DecryptedPassword = allbinary_java:to_string('DatabaseEncoder':decode((get({IData, '$class'})):readUTF(IData))),
                (get({This, '$class'})):setUserName(This, (fun(Target_N67726) -> (get({Target_N67726, '$class'})):decrypt(Target_N67726, DecryptedUserName) end)('WeakCrypt':new(1))),
                (get({This, '$class'})):setPassword(This, (fun(Target_N67782) -> (get({Target_N67782, '$class'})):decrypt(Target_N67782, DecryptedPassword) end)('WeakCrypt':new(2)));
                false ->
                case (fun(Target_N67333) -> (get({Target_N67333, '$class'})):contains(Target_N67333, get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Not a File - Failed Loading: ", (get({FILEABPATH, '$class'})):toString(FILEABPATH)]), This, "read");
                    false -> ok
                end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67841) -> (get({Target_N67841, '$class'})):contains(Target_N67841, get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Failed", This, "read");
                false -> ok
            end
        end.

setHasRead(Value) when is_boolean(Value) ->
        put(allbinary_java:static_key('InstallerInfo', hasRead), Value).

setUserName(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        put(allbinary_java:static_key('InstallerInfo', userName), UserName).

setPassword(This, Password) when (is_list(Password) orelse Password =:= undefined) ->
        put(allbinary_java:static_key('InstallerInfo', password), Password).

% throws Exception
updateIfNeeded(This) ->
        case (not get(allbinary_java:static_key('InstallerInfo', hasRead))) of
            true ->
            put(allbinary_java:static_key('InstallerInfo', hasRead), true),
            (get({This, '$class'})):read(This),
            case ((get(allbinary_java:static_key('InstallerInfo', userName)) =:= undefined) orelse (get(allbinary_java:static_key('InstallerInfo', password)) =:= undefined)) of
                true ->
                case (fun(Target_N68374) -> (get({Target_N68374, '$class'})):contains(Target_N68374, get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Failed", This, "updateIfNeeded");
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end.

% throws Exception
getUserName(This) ->
        (get({This, '$class'})):updateIfNeeded(This),
        get(allbinary_java:static_key('InstallerInfo', userName)).

% throws Exception
getPassword(This) ->
        (get({This, '$class'})):updateIfNeeded(This),
        get(allbinary_java:static_key('InstallerInfo', password)).

% throws Exception
isValid(This, UserName, Password) when (is_list(UserName) orelse UserName =:= undefined), (is_list(Password) orelse Password =:= undefined) ->
        try
        (get({This, '$class'})):updateIfNeeded(This),
        case ((((get(allbinary_java:static_key(?MODULE, userName)) =/= undefined) andalso ((fun(Target_N68721) -> (get({Target_N68721, '$class'})):compareTo(Target_N68721, UserName) end)(get(allbinary_java:static_key(?MODULE, userName))) =:= 0)) andalso (get(allbinary_java:static_key(?MODULE, password)) =/= undefined)) andalso ((fun(Target_N68781) -> (get({Target_N68781, '$class'})):compareTo(Target_N68781, Password) end)(get(allbinary_java:static_key(?MODULE, password))) =:= 0)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

