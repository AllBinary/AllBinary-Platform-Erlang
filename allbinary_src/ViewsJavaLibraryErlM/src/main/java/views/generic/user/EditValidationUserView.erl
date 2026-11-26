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
% import org.allbinary.business.user.username.UserName
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EditValidationUserView').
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
        erlang:put({This, userName}, (fun(Target_N66072) -> (erlang:get({Target_N66072, '$class'})):getUserName(Target_N66072) end)((erlang:get({This, '$class'})):getWeblisketSession(This))).

isValid(This) ->
        try
        try
            case ((fun(Target_N66165) -> (erlang:get({Target_N66165, '$class'})):isValid(Target_N66165, erlang:get({This, userName})) end)('UserName':getInstance()) =:= true) of
                true ->
                erlang:put({This, user}, (fun(Target_N66263) -> (erlang:get({Target_N66263, '$class'})):getUser(Target_N66263, erlang:get({This, userName})) end)('UserEntityFactory':getInstance())),
                case (erlang:get({This, user}) =:= undefined) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end;
                false ->
                throw({'$return', false})
            end,
            throw({'$return', (fun(Target_N66359) -> (erlang:get({Target_N66359, '$class'})):isValid(Target_N66359) end)(erlang:get({This, user}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66394) -> (erlang:get({Target_N66394, '$class'})):contains(Target_N66394, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66453) -> (erlang:get({Target_N66453, '$class'})):put(Target_N66453, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case (fun(Target_N66635) -> (erlang:get({Target_N66635, '$class'})):booleanValue(Target_N66635) end)((fun(Target_N66642) -> (erlang:get({Target_N66642, '$class'})):isValid(Target_N66642, erlang:get({This, userName})) end)('UserName':getInstance())) of
                true ->
                case (fun(Target_N66743) -> (erlang:get({Target_N66743, '$class'})):contains(Target_N66743, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66802) -> (erlang:get({Target_N66802, '$class'})):putF(Target_N66802, "User Name is valid", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({This, user}, (fun(Target_N66857) -> (erlang:get({Target_N66857, '$class'})):getUser(Target_N66857, erlang:get({This, userName})) end)('UserEntityFactory':getInstance())),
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
            case ((fun(Target_N66984) -> (erlang:get({Target_N66984, '$class'})):isValid(Target_N66984) end)(erlang:get({This, user})) =:= false) of
                true ->
                case (fun(Target_N67028) -> (erlang:get({Target_N67028, '$class'})):contains(Target_N67028, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67087) -> (erlang:get({Target_N67087, '$class'})):putF(Target_N67087, "User exists but is invalid - Probably manually modified", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "User data is not valid - Please call administrator.<br />"),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):validationInfo(Target_N67171) end)(erlang:get({This, user})));
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67231) -> (erlang:get({Target_N67231, '$class'})):contains(Target_N67231, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67290) -> (erlang:get({Target_N67290, '$class'})):put(Target_N67290, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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

