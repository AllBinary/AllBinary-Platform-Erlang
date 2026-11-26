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
% package views.generic.user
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

-module('DeleteValidationUserView').
-allbinary_package('views.generic.user').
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
        erlang:put({This, userName}, (fun(Target_N66273) -> (erlang:get({Target_N66273, '$class'})):get(Target_N66273) end)('UserName':new(HashMap))),
        case (fun(Target_N66309) -> (erlang:get({Target_N66309, '$class'})):contains(Target_N66309, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66368) -> (erlang:get({Target_N66368, '$class'})):putF(Target_N66368, allbinary_java:string_concat(["User Name: ", erlang:get({This, userName})]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

isValid(This) ->
        try
        try
            case ((fun(Target_N66504) -> (erlang:get({Target_N66504, '$class'})):isValid(Target_N66504, erlang:get({This, userName})) end)('UserName':getInstance()) =:= true) of
                true ->
                erlang:put({This, user}, (fun(Target_N66602) -> (erlang:get({Target_N66602, '$class'})):getUser(Target_N66602, erlang:get({This, userName})) end)('UserEntityFactory':getInstance())),
                case (erlang:get({This, user}) =:= undefined) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end;
                false ->
                throw({'$return', false})
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):contains(Target_N66723, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66782) -> (erlang:get({Target_N66782, '$class'})):put(Target_N66782, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):isValid(Target_N66968, erlang:get({This, userName})) end)('UserName':getInstance()) =:= true) of
                true ->
                erlang:put({This, user}, (fun(Target_N67073) -> (erlang:get({Target_N67073, '$class'})):getUser(Target_N67073, erlang:get({This, userName})) end)('UserEntityFactory':getInstance())),
                case (erlang:get({This, user}) =:= undefined) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "User does not exist.<br />");
                    false -> ok
                end;
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "User Name is not valid.<br />")
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67201) -> (erlang:get({Target_N67201, '$class'})):contains(Target_N67201, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67260) -> (erlang:get({Target_N67260, '$class'})):put(Target_N67260, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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

