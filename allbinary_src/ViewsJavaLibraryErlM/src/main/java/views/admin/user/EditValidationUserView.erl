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
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.username.UserName
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EditValidationUserView').
-allbinary_package('views.admin.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['UserView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('UserView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, userName, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'UserView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        HttpServletRequest = (fun(Target_N66153) -> (erlang:get({Target_N66153, '$class'})):getRequest(Target_N66153) end)((erlang:get({This, '$class'})):getPageContext(This)),
        HashMap = (fun(Target_N66208) -> (erlang:get({Target_N66208, '$class'})):toHashMap(Target_N66208) end)('RequestParams':new(HttpServletRequest)),
        erlang:put({This, userName}, (fun(Target_N66273) -> (erlang:get({Target_N66273, '$class'})):get(Target_N66273) end)('UserName':new(HashMap))).

isValid(This) ->
        try
        try
            case ((fun(Target_N66374) -> (erlang:get({Target_N66374, '$class'})):isValid(Target_N66374, erlang:get({This, userName})) end)('UserName':getInstance()) =:= true) of
                true ->
                erlang:put({This, user}, (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):getUser(Target_N66479, erlang:get({This, userName})) end)('UserEntityFactory':getInstance())),
                case (erlang:get({This, user}) =:= undefined) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end;
                false ->
                throw({'$return', false})
            end,
            throw({'$return', (fun(Target_N66575) -> (erlang:get({Target_N66575, '$class'})):isValid(Target_N66575) end)(erlang:get({This, user}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):contains(Target_N66610, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66669) -> (erlang:get({Target_N66669, '$class'})):put(Target_N66669, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((fun(Target_N66855) -> (erlang:get({Target_N66855, '$class'})):isValid(Target_N66855, erlang:get({This, userName})) end)('UserName':getInstance()) =:= true) of
                true ->
                case (fun(Target_N66972) -> (erlang:get({Target_N66972, '$class'})):contains(Target_N66972, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67031) -> (erlang:get({Target_N67031, '$class'})):putF(Target_N67031, "User Name is valid", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({This, user}, (fun(Target_N67086) -> (erlang:get({Target_N67086, '$class'})):getUser(Target_N67086, erlang:get({This, userName})) end)('UserEntityFactory':getInstance())),
                case (erlang:get({This, user}) =:= undefined) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "User does not exist.<br />"),
                    throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
                    false -> ok
                end;
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "User Name is not valid.<br />"),
                throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
            end,
            case ((fun(Target_N67213) -> (erlang:get({Target_N67213, '$class'})):isValid(Target_N67213) end)(erlang:get({This, user})) =:= false) of
                true ->
                case (fun(Target_N67257) -> (erlang:get({Target_N67257, '$class'})):contains(Target_N67257, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67316) -> (erlang:get({Target_N67316, '$class'})):putF(Target_N67316, "User exists but is invalid - Probably manually modified", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "User data is not valid - Please call administrator.<br />"),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67400) -> (erlang:get({Target_N67400, '$class'})):validationInfo(Target_N67400) end)(erlang:get({This, user})));
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67460) -> (erlang:get({Target_N67460, '$class'})):contains(Target_N67460, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67519) -> (erlang:get({Target_N67519, '$class'})):put(Target_N67519, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
getTransformInfoInterface(This) ->
        'UserView':getTransformInfoInterface(This).

