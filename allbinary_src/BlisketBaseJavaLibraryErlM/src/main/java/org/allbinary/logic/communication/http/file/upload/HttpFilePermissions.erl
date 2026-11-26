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
% package org.allbinary.logic.communication.http.file.upload
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.role.BasicUserRoleFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('HttpFilePermissions').
-allbinary_package('org.allbinary.logic.communication.http.file.upload').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, file, undefined),
    erlang:put({This, userRoles}, 'BasicArrayListD':new()),
    ok.


new(FullPath) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FullPath),
    This.

'$init'(This, FullPath) ->
    init_fields(This),
        erlang:put({This, file}, 'AbFile':createAbFileFromAbPath('AbPath':new((erlang:get({FullPath, '$class'})):toFileSystemString(FullPath), erlang:get({'FileUploadData':getInstance(), 'FILE'})))),
        case (fun(Target_N66213) -> (erlang:get({Target_N66213, '$class'})):contains(Target_N66213, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66272) -> (erlang:get({Target_N66272, '$class'})):putF(Target_N66272, allbinary_java:string_concat(["Loading Privileges: ", (erlang:get({FullPath, '$class'})):toFileSystemString(FullPath)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case (erlang:get({This, '$class'})):isFile(This) of
            true ->
            (fun(Target_N66367) -> (erlang:get({Target_N66367, '$class'})):add(Target_N66367, erlang:get({'BasicUserRoleFactory':getInstance(), 'ADMINISTRATOR'})) end)(erlang:get({This, userRoles}));
            false -> ok
        end,
        case (fun(Target_N66424) -> (erlang:get({Target_N66424, '$class'})):contains(Target_N66424, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66483) -> (erlang:get({Target_N66483, '$class'})):putF(Target_N66483, allbinary_java:string_concat(["User Roles: ", erlang:get({This, userRoles})]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

isFile(This) ->
        (fun(Target_N66607) -> (erlang:get({Target_N66607, '$class'})):isFile(Target_N66607) end)(erlang:get({This, file})).

getUserRoles(This) ->
        erlang:get({This, userRoles}).

