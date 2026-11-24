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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, storeWorkFlowInterface, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        case (fun(Target_N66064) -> (get({Target_N66064, '$class'})):contains(Target_N66064, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Properties: ", (get({HashMap, '$class'})):toString(HashMap)]), This, "StoreTagWorkFlowHelper()");
            false -> ok
        end,
        put({This, storeWorkFlowInterface}, (fun(Target_N66203) -> (get({Target_N66203, '$class'})):getInstance(Target_N66203, get({This, abeClientInformation}), HashMap, PageContext) end)('StoreTagWorkFlowFactory':getInstance())).

% throws Exception
process(This) ->
        try
        try
            case (fun(Target_N66340) -> (get({Target_N66340, '$class'})):contains(Target_N66340, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Process", This, get({get({This, commonStrings}), 'PROCESS'}));
                false -> ok
            end,
            throw({'$return', (get({get({This, storeWorkFlowInterface}), '$class'})):process(get({This, storeWorkFlowInterface}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to process workflow: ",
            case (fun(Target_N66520) -> (get({Target_N66520, '$class'})):contains(Target_N66520, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

