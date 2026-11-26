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
% package org.allbinary.business.user
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.modules.User
% import org.allbinary.business.user.role.UserRoleData
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface

-module('NewUserFactory').
-allbinary_package('org.allbinary.business.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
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
getInstance() ->
        'User':new().

% throws Exception
getInstance(TransformInfoInterface) ->
        HttpTransformInfoInterface = TransformInfoInterface,
        HttpServletRequest = (fun(Target_N65966) -> (erlang:get({Target_N65966, '$class'})):getRequest(Target_N65966) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
        HashMap = (fun(Target_N66026) -> (erlang:get({Target_N66026, '$class'})):toHashMap(Target_N66026) end)('RequestParams':new(HttpServletRequest)),
        Role = (fun(Target_N66087) -> (erlang:get({Target_N66087, '$class'})):get(Target_N66087, (fun(Target_N66112) -> (erlang:get({Target_N66112, '$class'})):toString(Target_N66112) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME')))) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface)),
        (erlang:get({HashMap, '$class'})):put(HashMap, (fun(Target_N66183) -> (erlang:get({Target_N66183, '$class'})):toString(Target_N66183) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME'))), Role),
        'CreateUserFactory':getInstance(HashMap).

% throws Exception
getInstance(HttpServletRequest, PropertiesHashMap) ->
        try
        case (PropertiesHashMap =/= undefined) of
            true ->
            RequestHashMap = (fun(Target_N66383) -> (erlang:get({Target_N66383, '$class'})):toHashMap(Target_N66383) end)('RequestParams':new(HttpServletRequest)),
            RoleString = (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, (fun(Target_N66461) -> (erlang:get({Target_N66461, '$class'})):toString(Target_N66461) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME')))),
            (erlang:get({RequestHashMap, '$class'})):put(RequestHashMap, (fun(Target_N66532) -> (erlang:get({Target_N66532, '$class'})):toString(Target_N66532) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME'))), RoleString),
            throw({'$return', 'CreateUserFactory':getInstance(RequestHashMap)});
            false ->
            erlang:error({'Exception', "Null HashMap"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

