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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, validationDomNodeInterface, undefined),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
    init_fields(This),
        case (fun(Target_N66285) -> (erlang:get({Target_N66285, '$class'})):contains(Target_N66285, erlang:get({'LogConfigTypeFactory':getInstance(), 'WORKFLOW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66344) -> (erlang:get({Target_N66344, '$class'})):putF(Target_N66344, allbinary_java:string_concat(["Properties: ", (erlang:get({PropertiesHashMap, '$class'})):toString(PropertiesHashMap)]), This, "BasicWorkFlow()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, propertiesHashMap}, PropertiesHashMap),
        erlang:put({This, pageContext}, PageContext),
        erlang:put({This, validationDomNodeInterface}, (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):getInstance(Target_N66479, erlang:get({This, abeClientInformation}), PropertiesHashMap, PageContext) end)('TransformFactory':getInstance())).

% throws Exception
getName(This) ->
        (fun(Target_N66620) -> (erlang:get({Target_N66620, '$class'})):get(Target_N66620, erlang:get({'WorkFlowData':getInstance(), 'NAME'})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)).

getPropertiesHashMap(This) ->
        erlang:get({This, propertiesHashMap}).

getPageContext(This) ->
        erlang:get({This, pageContext}).

% throws Exception
process(This) ->
        try
        case (fun(Target_N66810) -> (erlang:get({Target_N66810, '$class'})):contains(Target_N66810, erlang:get({'LogConfigTypeFactory':getInstance(), 'WORKFLOW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):putF(Target_N66869, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case (fun(Target_N66939) -> (erlang:get({Target_N66939, '$class'})):booleanValue(Target_N66939) end)((fun(Target_N66946) -> (erlang:get({Target_N66946, '$class'})):isValid(Target_N66946) end)(erlang:get({This, validationDomNodeInterface}))) of
            true ->
            (fun(Target_N67077) -> (erlang:get({Target_N67077, '$class'})):print(Target_N67077, (fun(Target_N67105) -> (erlang:get({Target_N67105, '$class'})):view(Target_N67105) end)(erlang:get({This, validationDomNodeInterface}))) end)((fun(Target_N67084) -> (erlang:get({Target_N67084, '$class'})):getOut(Target_N67084) end)(erlang:get({This, pageContext}))),
            throw({'$return', allbinary_java:to_string(erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_BODY_INCLUDE')))});
            false ->
            (fun(Target_N66974) -> (erlang:get({Target_N66974, '$class'})):print(Target_N66974, (fun(Target_N67002) -> (erlang:get({Target_N67002, '$class'})):validationInfo(Target_N67002) end)(erlang:get({This, validationDomNodeInterface}))) end)((fun(Target_N66981) -> (erlang:get({Target_N66981, '$class'})):getOut(Target_N66981) end)(erlang:get({This, pageContext}))),
            throw({'$return', allbinary_java:to_string(erlang:get(allbinary_java:static_key('TagSupport', 'SKIP_BODY')))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

