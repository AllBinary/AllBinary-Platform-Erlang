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
    erlang:put({?MODULE, instance}, 'AuthenticationHelperUtil':new()),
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
        erlang:get(allbinary_java:static_key('AuthenticationHelperUtil', instance)).

% throws Exception
isAuthorized(This, AuthenticationHelper, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        try
        case (fun(Target_N66183) -> (erlang:get({Target_N66183, '$class'})):contains(Target_N66183, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66242) -> (erlang:get({Target_N66242, '$class'})):putF(Target_N66242, allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'START'}), FilePath]), This, "isAuthorized()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        EndIndex = (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):getLastSeparatorIndex(Target_N66323, FilePath) end)('HttpRequestUtil':getInstance()),
        FullPath = 'AbPath':new(allbinary_java:string_concat(['URLGLOBALS':getWebappPath(), string:slice(FilePath, 0, (EndIndex) - (0))]), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        DownloadFilePermissions = 'HttpFilePermissions':new(FullPath),
        UserRoles = (erlang:get({DownloadFilePermissions, '$class'})):getUserRoles(DownloadFilePermissions),
        UserRole = (erlang:get({AuthenticationHelper, '$class'})):getRole(AuthenticationHelper),
        BasicUserRole = (erlang:get({UserRole, '$class'})):getBasicUserRole(UserRole),
        case (erlang:get({UserRoles, '$class'})):contains(UserRoles, BasicUserRole) of
            true ->
            case (fun(Target_N66840) -> (erlang:get({Target_N66840, '$class'})):contains(Target_N66840, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66899) -> (erlang:get({Target_N66899, '$class'})):putF(Target_N66899, "Authorized", This, "isAuthorized()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', true});
            false ->
            case (fun(Target_N66705) -> (erlang:get({Target_N66705, '$class'})):contains(Target_N66705, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66764) -> (erlang:get({Target_N66764, '$class'})):putF(Target_N66764, allbinary_java:string_concat(["Not Authorized: ", (erlang:get({BasicUserRole, '$class'})):toString(BasicUserRole)]), This, "isAuthorized()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

