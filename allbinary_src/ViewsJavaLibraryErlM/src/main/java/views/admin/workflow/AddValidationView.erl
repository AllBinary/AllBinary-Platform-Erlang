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
% import org.allbinary.logic.control.workflow.NewWorkFlowFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AddValidationView').
-allbinary_package('views.admin.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['WorkFlowView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WorkFlowView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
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
        erlang:put({This, workFlowInterface}, (fun(Target_N66172) -> (erlang:get({Target_N66172, '$class'})):getInstance(Target_N66172, erlang:get({This, abeClientInformation}), (erlang:get({This, '$class'})):getPropertiesHashMap(This), (erlang:get({This, '$class'})):getPageContext(This)) end)('NewWorkFlowFactory':getInstance())).

isValid(This) ->
        try
        try
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66334) -> (erlang:get({Target_N66334, '$class'})):contains(Target_N66334, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):put(Target_N66393, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):get(Target_N66579, (fun(Target_N66612) -> (erlang:get({Target_N66612, '$class'})):getName(Target_N66612) end)(erlang:get({This, workFlowInterface})), (fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):getStoreName(Target_N66631) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))) end)((fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):create2(Target_N66586) end)('WorkFlowEntityFactory':getInstance())) =/= undefined) of
                true ->
                case (fun(Target_N66664) -> (erlang:get({Target_N66664, '$class'})):contains(Target_N66664, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):putF(Target_N66723, "Workflow already exist", This, "validationInfo()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />");
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66829) -> (erlang:get({Target_N66829, '$class'})):contains(Target_N66829, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66888) -> (erlang:get({Target_N66888, '$class'})):put(Target_N66888, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
        'WorkFlowView':getTransformInfoInterface(This).

