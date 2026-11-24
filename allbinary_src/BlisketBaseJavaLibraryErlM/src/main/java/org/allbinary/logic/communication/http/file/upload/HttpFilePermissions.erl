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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, file, undefined),
    put({This, userRoles}, 'BasicArrayListD':new()),
    ok.


new(FullPath) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, FullPath),
    This.

'$init'(This, FullPath) ->
    init_fields(This),
        put({This, file}, 'AbFile':createAbFileFromAbPath('AbPath':new((get({FullPath, '$class'})):toFileSystemString(FullPath), get({'FileUploadData':getInstance(), 'FILE'})))),
        case (fun(Target_N66213) -> (get({Target_N66213, '$class'})):contains(Target_N66213, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Loading Privileges: ", (get({FullPath, '$class'})):toFileSystemString(FullPath)]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end,
        case (get({This, '$class'})):isFile(This) of
            true ->
            (get({get({This, userRoles}), '$class'})):add(get({This, userRoles}), get({'BasicUserRoleFactory':getInstance(), 'ADMINISTRATOR'}));
            false -> ok
        end,
        case (fun(Target_N66424) -> (get({Target_N66424, '$class'})):contains(Target_N66424, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["User Roles: ", get({This, userRoles})]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end.

isFile(This) ->
        (get({get({This, file}), '$class'})):isFile(get({This, file})).

getUserRoles(This) ->
        get({This, userRoles}).

