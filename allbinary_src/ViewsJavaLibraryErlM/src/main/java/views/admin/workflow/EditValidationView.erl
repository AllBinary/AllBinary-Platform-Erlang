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
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EditValidationView').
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
        HttpTransformInfoInterface = (erlang:get({This, '$class'})):getTransformInfoInterface(This),
        erlang:put({This, workFlowName}, (fun(Target_N66162) -> (erlang:get({Target_N66162, '$class'})):getParameter(Target_N66162, erlang:get({'WorkFlowData':getInstance(), 'NAME'})) end)((fun(Target_N66169) -> (erlang:get({Target_N66169, '$class'})):getRequest(Target_N66169) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)))).

isValid(This) ->
        try
        try
            case (erlang:get({This, workFlowName}) =:= undefined) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N66341) -> (erlang:get({Target_N66341, '$class'})):get(Target_N66341, erlang:get({This, workFlowName}), (fun(Target_N66385) -> (erlang:get({Target_N66385, '$class'})):getStoreName(Target_N66385) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))) end)((fun(Target_N66348) -> (erlang:get({Target_N66348, '$class'})):create2(Target_N66348) end)('WorkFlowEntityFactory':getInstance())) =:= undefined) of
                true ->
                case (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):contains(Target_N66418, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66477) -> (erlang:get({Target_N66477, '$class'})):putF(Target_N66477, "WorkFlow does not exist.", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66587) -> (erlang:get({Target_N66587, '$class'})):contains(Target_N66587, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66646) -> (erlang:get({Target_N66646, '$class'})):put(Target_N66646, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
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
            case ((fun(Target_N66889) -> (erlang:get({Target_N66889, '$class'})):get(Target_N66889, erlang:get({This, workFlowName}), (fun(Target_N66933) -> (erlang:get({Target_N66933, '$class'})):getStoreName(Target_N66933) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))) end)((fun(Target_N66896) -> (erlang:get({Target_N66896, '$class'})):create2(Target_N66896) end)('WorkFlowEntityFactory':getInstance())) =:= undefined) of
                true ->
                case (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):contains(Target_N66966, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67025) -> (erlang:get({Target_N67025, '$class'})):putF(Target_N67025, "WorkFlow does not exist.", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "WorkFlow does not exist<br />");
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67127) -> (erlang:get({Target_N67127, '$class'})):contains(Target_N67127, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67186) -> (erlang:get({Target_N67186, '$class'})):put(Target_N67186, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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

