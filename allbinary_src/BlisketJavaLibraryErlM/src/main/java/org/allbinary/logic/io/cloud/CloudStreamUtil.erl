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
% package org.allbinary.logic.io
% import java.io.InputStream
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CloudStreamUtil').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'CloudStreamUtil':new()),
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
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('CloudStreamUtil', instance)).

% throws Exception
getFile(This, File) ->
        InputStream = 'AbFileInputStream':createFromAbFile(File),
        Available = (get({InputStream, '$class'})):available(InputStream),
        case (Available > 0) of
            true ->
            case (fun(Target_N66054) -> (get({Target_N66054, '$class'})):contains(Target_N66054, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Cloud File Bytes: ", Available]), This, "processRequest()");
                false -> ok
            end;
            false -> ok
        end,
        InputStream.

% throws Exception
getFileAnyWhere(This, File) ->
        put({local, inputStream}, 'AbFileLocalInputStream':new(File)),
        put({local, available}, (get({get({local, inputStream}), '$class'})):available(get({local, inputStream}))),
        case (get({local, available}) > 0) of
            true ->
            case (fun(Target_N66580) -> (get({Target_N66580, '$class'})):contains(Target_N66580, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Local File Bytes: ", get({local, available})]), This, "processRequest()");
                false -> ok
            end;
            false ->
            put({local, inputStream}, 'AbFileInputStream':createFromAbFile(File)),
            put({local, available}, (get({get({local, inputStream}), '$class'})):available(get({local, inputStream}))),
            case (get({local, available}) > 0) of
                true ->
                case (fun(Target_N66458) -> (get({Target_N66458, '$class'})):contains(Target_N66458, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Cloud File Bytes: ", get({local, available})]), This, "processRequest()");
                    false -> ok
                end;
                false -> ok
            end
        end,
        get({local, inputStream}).

% throws Exception
getFileLocal(This, File) ->
        InputStream = 'AbFileLocalInputStream':new(File),
        Available = (get({InputStream, '$class'})):available(InputStream),
        case (Available > 0) of
            true ->
            case (fun(Target_N66882) -> (get({Target_N66882, '$class'})):contains(Target_N66882, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Local File Bytes: ", Available]), This, "processRequest()");
                false -> ok
            end;
            false -> ok
        end,
        InputStream.

