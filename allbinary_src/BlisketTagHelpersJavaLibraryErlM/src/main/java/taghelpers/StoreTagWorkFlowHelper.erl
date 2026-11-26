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
% package taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import admin.taghelpers.TagHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory
% import org.allbinary.logic.control.workflow.StoreWorkFlowInterface
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreTagWorkFlowHelper').
-allbinary_package('taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, storeWorkFlowInterface, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        case (fun(Target_N66064) -> (erlang:get({Target_N66064, '$class'})):contains(Target_N66064, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66123) -> (erlang:get({Target_N66123, '$class'})):putF(Target_N66123, allbinary_java:string_concat(["Properties: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "StoreTagWorkFlowHelper()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, storeWorkFlowInterface}, (fun(Target_N66203) -> (erlang:get({Target_N66203, '$class'})):getInstance(Target_N66203, erlang:get({This, abeClientInformation}), HashMap, PageContext) end)('StoreTagWorkFlowFactory':getInstance())).

% throws Exception
process(This) ->
        try
        try
            case (fun(Target_N66340) -> (erlang:get({Target_N66340, '$class'})):contains(Target_N66340, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66399) -> (erlang:get({Target_N66399, '$class'})):putF(Target_N66399, "Process", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', (fun(Target_N66454) -> (erlang:get({Target_N66454, '$class'})):process(Target_N66454) end)(erlang:get({This, storeWorkFlowInterface}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to process workflow: ",
            case (fun(Target_N66520) -> (erlang:get({Target_N66520, '$class'})):contains(Target_N66520, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):put(Target_N66579, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

