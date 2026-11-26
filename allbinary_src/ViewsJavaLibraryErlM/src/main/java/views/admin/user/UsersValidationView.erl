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
% package views.admin.user
% import org.allbinary.business.user.role.UserRole
% import org.allbinary.business.user.role.UserRoleB
% import org.allbinary.business.user.role.UserRoleData
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UsersValidationView').
-allbinary_package('views.admin.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['UsersView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('UsersView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'UsersView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        HttpTransformInfoInterface = (erlang:get({This, '$class'})):getTransformInfoInterface(This),
        Role = (fun(Target_N66168) -> (erlang:get({Target_N66168, '$class'})):get(Target_N66168, (fun(Target_N66193) -> (erlang:get({Target_N66193, '$class'})):toString(Target_N66193) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME')))) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface)),
        UserRole = 'UserRoleB':getRole(Role),
        erlang:put({This, userVector}, (fun(Target_N66316) -> (erlang:get({Target_N66316, '$class'})):getUsersWithRole(Target_N66316, UserRole) end)('UserEntityFactory':getInstance())).

isValid(This) ->
        try
        try
            case ((fun(Target_N66421) -> (erlang:get({Target_N66421, '$class'})):size(Target_N66421) end)(erlang:get({This, userVector})) > 0) of
                true ->
                throw({'$return', true});
                false ->
                throw({'$return', false})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66515) -> (erlang:get({Target_N66515, '$class'})):contains(Target_N66515, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):put(Target_N66574, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            throw({'$return', "No Users"})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66737) -> (erlang:get({Target_N66737, '$class'})):contains(Target_N66737, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66796) -> (erlang:get({Target_N66796, '$class'})):put(Target_N66796, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'UsersView':getTransformInfoInterface(This).

