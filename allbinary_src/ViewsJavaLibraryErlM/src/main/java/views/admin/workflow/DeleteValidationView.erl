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
% package views.admin.workflow
% import org.allbinary.data.tables.workflow.WorkFlowEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.control.workflow.WorkFlowData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DeleteValidationView').
-allbinary_package('views.admin.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['WorkFlowView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WorkFlowView', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, workFlowName, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'WorkFlowView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        put({This, workFlowName}, (fun(Target_N66072) -> (get({Target_N66072, '$class'})):getParameter(Target_N66072, get({'WorkFlowData':getInstance(), 'NAME'})) end)((fun(Target_N66079) -> (get({Target_N66079, '$class'})):getRequest(Target_N66079) end)((get({This, '$class'})):getPageContext(This)))),
        case (fun(Target_N66131) -> (get({Target_N66131, '$class'})):contains(Target_N66131, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Name: ", get({This, workFlowName})]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end.

isValid(This) ->
        try
        try
            case (get({This, workFlowName}) =:= undefined) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N66376) -> (get({Target_N66376, '$class'})):get(Target_N66376, get({This, workFlowName}), (fun(Target_N66420) -> (get({Target_N66420, '$class'})):getStoreName(Target_N66420) end)((get({This, '$class'})):getWeblisketSession(This))) end)((fun(Target_N66383) -> (get({Target_N66383, '$class'})):create2(Target_N66383) end)('WorkFlowEntityFactory':getInstance())) =:= undefined) of
                true ->
                case (fun(Target_N66453) -> (get({Target_N66453, '$class'})):contains(Target_N66453, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "WorkFlow does not exist.", This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66622) -> (get({Target_N66622, '$class'})):contains(Target_N66622, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate form", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case (get({This, workFlowName}) =:= undefined) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "WorkFlow name is invalid<br />");
                false -> ok
            end,
            case ((fun(Target_N66924) -> (get({Target_N66924, '$class'})):get(Target_N66924, get({This, workFlowName}), (fun(Target_N66968) -> (get({Target_N66968, '$class'})):getStoreName(Target_N66968) end)((get({This, '$class'})):getWeblisketSession(This))) end)((fun(Target_N66931) -> (get({Target_N66931, '$class'})):create2(Target_N66931) end)('WorkFlowEntityFactory':getInstance())) =:= undefined) of
                true ->
                case (fun(Target_N67001) -> (get({Target_N67001, '$class'})):contains(Target_N67001, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "WorkFlow does not exist.", This, "validationInfo()");
                    false -> ok
                end,
                (get({StringBuffer, '$class'})):append(StringBuffer, "WorkFlow does not exist<br />");
                false -> ok
            end,
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67162) -> (get({Target_N67162, '$class'})):contains(Target_N67162, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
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
        'WorkFlowView':getTransformInfoInterface(This).

