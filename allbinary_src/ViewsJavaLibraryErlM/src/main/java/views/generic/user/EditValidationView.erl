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
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'UserView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            case ((fun(Target_N66092) -> (get({Target_N66092, '$class'})):isValid(Target_N66092, (fun(Target_N66117) -> (get({Target_N66117, '$class'})):getUserName(Target_N66117) end)((get({This, '$class'})):getWeblisketSession(This))) end)('UserName':getInstance()) =:= false) of
                true ->
                case (fun(Target_N66163) -> (get({Target_N66163, '$class'})):contains(Target_N66163, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Failed to validate username", This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            put({This, user}, (fun(Target_N66315) -> (get({Target_N66315, '$class'})):getUser(Target_N66315, (fun(Target_N66340) -> (get({Target_N66340, '$class'})):getUserName(Target_N66340) end)((get({This, '$class'})):getWeblisketSession(This))) end)('UserEntityFactory':getInstance())),
            case (get({This, user}) =:= undefined) of
                true ->
                case (fun(Target_N66393) -> (get({Target_N66393, '$class'})):contains(Target_N66393, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "User does not exist", This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case ((get({get({This, user}), '$class'})):isValid(get({This, user})) =:= false) of
                true ->
                case (fun(Target_N66578) -> (get({Target_N66578, '$class'})):contains(Target_N66578, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "User exists but is invalid - Probably manually modified", This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66747) -> (get({Target_N66747, '$class'})):contains(Target_N66747, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((fun(Target_N66992) -> (get({Target_N66992, '$class'})):isValid(Target_N66992, (fun(Target_N67017) -> (get({Target_N67017, '$class'})):getUserName(Target_N67017) end)((get({This, '$class'})):getWeblisketSession(This))) end)('UserName':getInstance()) =:= false) of
                true ->
                case (fun(Target_N67063) -> (get({Target_N67063, '$class'})):contains(Target_N67063, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Failed to validate username", This, "validationInfo()");
                    false -> ok
                end,
                (get({StringBuffer, '$class'})):append(StringBuffer, "Session User Name is not valid - Your session data has been logged!");
                false -> ok
            end,
            case (get({This, user}) =:= undefined) of
                true ->
                case (fun(Target_N67219) -> (get({Target_N67219, '$class'})):contains(Target_N67219, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "User does not exist", This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                (get({StringBuffer, '$class'})):append(StringBuffer, "User profile does not exist - Your session data has been logged!");
                false -> ok
            end,
            case ((get({get({This, user}), '$class'})):isValid(get({This, user})) =:= false) of
                true ->
                case (fun(Target_N67411) -> (get({Target_N67411, '$class'})):contains(Target_N67411, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "User exists but is invalid - Probably manually modified", This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, user}), '$class'})):validationInfo(get({This, user})));
                false -> ok
            end,
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67602) -> (get({Target_N67602, '$class'})):contains(Target_N67602, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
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

