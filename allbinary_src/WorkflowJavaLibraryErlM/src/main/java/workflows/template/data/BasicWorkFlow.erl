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
% package workflows.template.data
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import javax.servlet.jsp.tagext.TagSupport
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.control.workflow.WorkFlowData
% import org.allbinary.logic.control.workflow.WorkFlowInterface
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.visual.transform.TransformFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicWorkFlow').
-allbinary_package('workflows.template.data').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements WorkFlowInterface
-allbinary_implements(['WorkFlowInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, validationDomNodeInterface, undefined),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
    init_fields(This),
        case (fun(Target_N66285) -> (get({Target_N66285, '$class'})):contains(Target_N66285, get({'LogConfigTypeFactory':getInstance(), 'WORKFLOW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Properties: ", (get({PropertiesHashMap, '$class'})):toString(PropertiesHashMap)]), This, "BasicWorkFlow()");
            false -> ok
        end,
        put({This, propertiesHashMap}, PropertiesHashMap),
        put({This, pageContext}, PageContext),
        put({This, validationDomNodeInterface}, (fun(Target_N66479) -> (get({Target_N66479, '$class'})):getInstance(Target_N66479, get({This, abeClientInformation}), PropertiesHashMap, PageContext) end)('TransformFactory':getInstance())).

% throws Exception
getName(This) ->
        (fun(Target_N66620) -> (get({Target_N66620, '$class'})):get(Target_N66620, get({'WorkFlowData':getInstance(), 'NAME'})) end)((get({This, '$class'})):getPropertiesHashMap(This)).

getPropertiesHashMap(This) ->
        get({This, propertiesHashMap}).

getPageContext(This) ->
        get({This, pageContext}).

% throws Exception
process(This) ->
        try
        case (fun(Target_N66810) -> (get({Target_N66810, '$class'})):contains(Target_N66810, get({'LogConfigTypeFactory':getInstance(), 'WORKFLOW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'PROCESS'}));
            false -> ok
        end,
        case (fun(Target_N66939) -> (get({Target_N66939, '$class'})):booleanValue(Target_N66939) end)((get({get({This, validationDomNodeInterface}), '$class'})):isValid(get({This, validationDomNodeInterface}))) of
            true ->
            (fun(Target_N67077) -> (get({Target_N67077, '$class'})):print(Target_N67077, (get({get({This, validationDomNodeInterface}), '$class'})):view(get({This, validationDomNodeInterface}))) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
            throw({'$return', allbinary_java:to_string(get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE')))});
            false ->
            (fun(Target_N66974) -> (get({Target_N66974, '$class'})):print(Target_N66974, (get({get({This, validationDomNodeInterface}), '$class'})):validationInfo(get({This, validationDomNodeInterface}))) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
            throw({'$return', allbinary_java:to_string(get(allbinary_java:static_key('TagSupport', 'SKIP_BODY')))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

