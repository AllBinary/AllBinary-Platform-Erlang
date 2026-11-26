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
    erlang:put({?MODULE, instance}, 'CloudStreamUtil':new()),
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
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('CloudStreamUtil', instance)).

% throws Exception
getFile(This, File) ->
        InputStream = 'AbFileInputStream':createFromAbFile(File),
        Available = (erlang:get({InputStream, '$class'})):available(InputStream),
        case (Available > 0) of
            true ->
            case (fun(Target_N66054) -> (erlang:get({Target_N66054, '$class'})):contains(Target_N66054, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66113) -> (erlang:get({Target_N66113, '$class'})):putF(Target_N66113, allbinary_java:string_concat(["Cloud File Bytes: ", Available]), This, "processRequest()") end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false -> ok
        end,
        InputStream.

% throws Exception
getFileAnyWhere(This, File) ->
        erlang:put({local, ?MODULE, 'N66231', inputStream}, 'AbFileLocalInputStream':new(File)),
        erlang:put({local, ?MODULE, 'N66231', available}, (fun(Target_N66300) -> (erlang:get({Target_N66300, '$class'})):available(Target_N66300) end)(erlang:get({local, ?MODULE, 'N66231', inputStream}))),
        case (erlang:get({local, ?MODULE, 'N66231', available}) > 0) of
            true ->
            case (fun(Target_N66580) -> (erlang:get({Target_N66580, '$class'})):contains(Target_N66580, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66639) -> (erlang:get({Target_N66639, '$class'})):putF(Target_N66639, allbinary_java:string_concat(["Local File Bytes: ", erlang:get({local, ?MODULE, 'N66231', available})]), This, "processRequest()") end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false ->
            erlang:put({local, ?MODULE, 'N66231', inputStream}, 'AbFileInputStream':createFromAbFile(File)),
            erlang:put({local, ?MODULE, 'N66231', available}, (fun(Target_N66412) -> (erlang:get({Target_N66412, '$class'})):available(Target_N66412) end)(erlang:get({local, ?MODULE, 'N66231', inputStream}))),
            case (erlang:get({local, ?MODULE, 'N66231', available}) > 0) of
                true ->
                case (fun(Target_N66458) -> (erlang:get({Target_N66458, '$class'})):contains(Target_N66458, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66517) -> (erlang:get({Target_N66517, '$class'})):putF(Target_N66517, allbinary_java:string_concat(["Cloud File Bytes: ", erlang:get({local, ?MODULE, 'N66231', available})]), This, "processRequest()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false -> ok
            end
        end,
        erlang:get({local, ?MODULE, 'N66231', inputStream}).

% throws Exception
getFileLocal(This, File) ->
        InputStream = 'AbFileLocalInputStream':new(File),
        Available = (erlang:get({InputStream, '$class'})):available(InputStream),
        case (Available > 0) of
            true ->
            case (fun(Target_N66882) -> (erlang:get({Target_N66882, '$class'})):contains(Target_N66882, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66941) -> (erlang:get({Target_N66941, '$class'})):putF(Target_N66941, allbinary_java:string_concat(["Local File Bytes: ", Available]), This, "processRequest()") end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false -> ok
        end,
        InputStream.

