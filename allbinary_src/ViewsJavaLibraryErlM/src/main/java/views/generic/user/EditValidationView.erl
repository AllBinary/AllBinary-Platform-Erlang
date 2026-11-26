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

-module('EditValidationView').
-allbinary_package('views.generic.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['UserView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('UserView', Function, Arguments).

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
        'UserView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            case ((fun(Target_N66092) -> (erlang:get({Target_N66092, '$class'})):isValid(Target_N66092, (fun(Target_N66117) -> (erlang:get({Target_N66117, '$class'})):getUserName(Target_N66117) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)('UserName':getInstance()) =:= false) of
                true ->
                case (fun(Target_N66163) -> (erlang:get({Target_N66163, '$class'})):contains(Target_N66163, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66222) -> (erlang:get({Target_N66222, '$class'})):putF(Target_N66222, "Failed to validate username", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            erlang:put({This, user}, (fun(Target_N66315) -> (erlang:get({Target_N66315, '$class'})):getUser(Target_N66315, (fun(Target_N66340) -> (erlang:get({Target_N66340, '$class'})):getUserName(Target_N66340) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)('UserEntityFactory':getInstance())),
            case (erlang:get({This, user}) =:= undefined) of
                true ->
                case (fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):contains(Target_N66393, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66452) -> (erlang:get({Target_N66452, '$class'})):putF(Target_N66452, "User does not exist", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N66534) -> (erlang:get({Target_N66534, '$class'})):isValid(Target_N66534) end)(erlang:get({This, user})) =:= false) of
                true ->
                case (fun(Target_N66578) -> (erlang:get({Target_N66578, '$class'})):contains(Target_N66578, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66637) -> (erlang:get({Target_N66637, '$class'})):putF(Target_N66637, "User exists but is invalid - Probably manually modified", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66747) -> (erlang:get({Target_N66747, '$class'})):contains(Target_N66747, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66806) -> (erlang:get({Target_N66806, '$class'})):put(Target_N66806, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((fun(Target_N66992) -> (erlang:get({Target_N66992, '$class'})):isValid(Target_N66992, (fun(Target_N67017) -> (erlang:get({Target_N67017, '$class'})):getUserName(Target_N67017) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)('UserName':getInstance()) =:= false) of
                true ->
                case (fun(Target_N67063) -> (erlang:get({Target_N67063, '$class'})):contains(Target_N67063, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67122) -> (erlang:get({Target_N67122, '$class'})):putF(Target_N67122, "Failed to validate username", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Session User Name is not valid - Your session data has been logged!");
                false -> ok
            end,
            case (erlang:get({This, user}) =:= undefined) of
                true ->
                case (fun(Target_N67219) -> (erlang:get({Target_N67219, '$class'})):contains(Target_N67219, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67278) -> (erlang:get({Target_N67278, '$class'})):putF(Target_N67278, "User does not exist", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "User profile does not exist - Your session data has been logged!");
                false -> ok
            end,
            case ((fun(Target_N67367) -> (erlang:get({Target_N67367, '$class'})):isValid(Target_N67367) end)(erlang:get({This, user})) =:= false) of
                true ->
                case (fun(Target_N67411) -> (erlang:get({Target_N67411, '$class'})):contains(Target_N67411, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67470) -> (erlang:get({Target_N67470, '$class'})):putF(Target_N67470, "User exists but is invalid - Probably manually modified", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67542) -> (erlang:get({Target_N67542, '$class'})):validationInfo(Target_N67542) end)(erlang:get({This, user})));
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67602) -> (erlang:get({Target_N67602, '$class'})):contains(Target_N67602, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67661) -> (erlang:get({Target_N67661, '$class'})):put(Target_N67661, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        'UserView':getTransformInfoInterface(This).

