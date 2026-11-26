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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, workFlowName, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'WorkFlowView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, workFlowName}, (fun(Target_N66072) -> (erlang:get({Target_N66072, '$class'})):getParameter(Target_N66072, erlang:get({'WorkFlowData':getInstance(), 'NAME'})) end)((fun(Target_N66079) -> (erlang:get({Target_N66079, '$class'})):getRequest(Target_N66079) end)((erlang:get({This, '$class'})):getPageContext(This)))),
        case (fun(Target_N66131) -> (erlang:get({Target_N66131, '$class'})):contains(Target_N66131, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66190) -> (erlang:get({Target_N66190, '$class'})):putF(Target_N66190, allbinary_java:string_concat(["Name: ", erlang:get({This, workFlowName})]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

isValid(This) ->
        try
        try
            case (erlang:get({This, workFlowName}) =:= undefined) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N66376) -> (erlang:get({Target_N66376, '$class'})):get(Target_N66376, erlang:get({This, workFlowName}), (fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):getStoreName(Target_N66420) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)((fun(Target_N66383) -> (erlang:get({Target_N66383, '$class'})):create2(Target_N66383) end)('WorkFlowEntityFactory':getInstance())) =:= undefined) of
                true ->
                case (fun(Target_N66453) -> (erlang:get({Target_N66453, '$class'})):contains(Target_N66453, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66512) -> (erlang:get({Target_N66512, '$class'})):putF(Target_N66512, "WorkFlow does not exist.", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66622) -> (erlang:get({Target_N66622, '$class'})):contains(Target_N66622, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66681) -> (erlang:get({Target_N66681, '$class'})):put(Target_N66681, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case (erlang:get({This, workFlowName}) =:= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "WorkFlow name is invalid<br />");
                false -> ok
            end,
            case ((fun(Target_N66924) -> (erlang:get({Target_N66924, '$class'})):get(Target_N66924, erlang:get({This, workFlowName}), (fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):getStoreName(Target_N66968) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)((fun(Target_N66931) -> (erlang:get({Target_N66931, '$class'})):create2(Target_N66931) end)('WorkFlowEntityFactory':getInstance())) =:= undefined) of
                true ->
                case (fun(Target_N67001) -> (erlang:get({Target_N67001, '$class'})):contains(Target_N67001, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67060) -> (erlang:get({Target_N67060, '$class'})):putF(Target_N67060, "WorkFlow does not exist.", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "WorkFlow does not exist<br />");
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67162) -> (erlang:get({Target_N67162, '$class'})):contains(Target_N67162, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67221) -> (erlang:get({Target_N67221, '$class'})):put(Target_N67221, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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

