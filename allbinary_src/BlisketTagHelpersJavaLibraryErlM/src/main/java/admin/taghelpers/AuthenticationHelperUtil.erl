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
% package admin.taghelpers
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.role.BasicUserRole
% import org.allbinary.business.user.role.UserRole
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.http.file.upload.HttpFilePermissions
% import org.allbinary.logic.communication.http.request.HttpRequestUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AuthenticationHelperUtil').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'AuthenticationHelperUtil':new()),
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
        get(allbinary_java:static_key('AuthenticationHelperUtil', instance)).

% throws Exception
isAuthorized(This, AuthenticationHelper, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        try
        case (fun(Target_N66183) -> (get({Target_N66183, '$class'})):contains(Target_N66183, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([get({'CommonLabels':getInstance(), 'START'}), FilePath]), This, "isAuthorized()");
            false -> ok
        end,
        EndIndex = (fun(Target_N66323) -> (get({Target_N66323, '$class'})):getLastSeparatorIndex(Target_N66323, FilePath) end)('HttpRequestUtil':getInstance()),
        FullPath = 'AbPath':new(allbinary_java:string_concat(['URLGLOBALS':getWebappPath(), string:slice(FilePath, 0, (EndIndex) - (0))]), get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        DownloadFilePermissions = 'HttpFilePermissions':new(FullPath),
        UserRoles = (get({DownloadFilePermissions, '$class'})):getUserRoles(DownloadFilePermissions),
        UserRole = (get({AuthenticationHelper, '$class'})):getRole(AuthenticationHelper),
        BasicUserRole = (get({UserRole, '$class'})):getBasicUserRole(UserRole),
        case (get({UserRoles, '$class'})):contains(UserRoles, BasicUserRole) of
            true ->
            case (fun(Target_N66840) -> (get({Target_N66840, '$class'})):contains(Target_N66840, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Authorized", This, "isAuthorized()");
                false -> ok
            end,
            throw({'$return', true});
            false ->
            case (fun(Target_N66705) -> (get({Target_N66705, '$class'})):contains(Target_N66705, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Not Authorized: ", (get({BasicUserRole, '$class'})):toString(BasicUserRole)]), This, "isAuthorized()");
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

