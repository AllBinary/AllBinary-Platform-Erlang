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
% import org.allbinary.business.user.NewUserFactory
% import org.allbinary.business.user.UserInterface
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.HttpContextView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import views.ValidationOnlyTempUtil

-module('AddValidationUserView').
-allbinary_package('views.admin.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['HttpContextView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpContextView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, user, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpContextView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, user}, 'NewUserFactory':getInstance(TransformInfoInterface)).

isValid(This) ->
        try
        try
            case ((fun(Target_N66234) -> (erlang:get({Target_N66234, '$class'})):getUser(Target_N66234, (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):getUserName(Target_N66259) end)(erlang:get({This, user}))) end)('UserEntityFactory':getInstance()) =/= undefined) of
                true ->
                case (fun(Target_N66292) -> (erlang:get({Target_N66292, '$class'})):contains(Target_N66292, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66351) -> (erlang:get({Target_N66351, '$class'})):putF(Target_N66351, "User already in existance.", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N66433) -> (erlang:get({Target_N66433, '$class'})):isValid(Target_N66433) end)(erlang:get({This, user})) =:= false) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66532) -> (erlang:get({Target_N66532, '$class'})):contains(Target_N66532, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66591) -> (erlang:get({Target_N66591, '$class'})):put(Target_N66591, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):getUser(Target_N66777, (fun(Target_N66802) -> (erlang:get({Target_N66802, '$class'})):getUserName(Target_N66802) end)(erlang:get({This, user}))) end)('UserEntityFactory':getInstance()) =/= undefined) of
                true ->
                case (fun(Target_N66835) -> (erlang:get({Target_N66835, '$class'})):contains(Target_N66835, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):putF(Target_N66894, "User already exists", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "The User Name you selected is already in use.<br/>  Please select another User Name.<br />");
                false -> ok
            end,
            case ((fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):isValid(Target_N66968) end)(erlang:get({This, user})) =:= false) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67029) -> (erlang:get({Target_N67029, '$class'})):validationInfo(Target_N67029) end)(erlang:get({This, user})));
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67089) -> (erlang:get({Target_N67089, '$class'})):contains(Target_N67089, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67148) -> (erlang:get({Target_N67148, '$class'})):put(Target_N67148, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
view(This) ->
        (fun(Target_N67350) -> (erlang:get({Target_N67350, '$class'})):view(Target_N67350, This) end)('ValidationOnlyTempUtil':getInstance()).

% throws Exception
getTransformInfoInterface(This) ->
        'HttpContextView':getTransformInfoInterface(This).

