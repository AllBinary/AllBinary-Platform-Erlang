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
% package admin.taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.data.tables.workflow.WorkFlowEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.workflow.NewWorkFlowFactory
% import org.allbinary.logic.control.workflow.WorkFlowData
% import org.allbinary.logic.control.workflow.WorkFlowInterface
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('WorkFlowRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifyTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifyTable', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, workFlowInterface, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        put({This, workFlowInterface}, (fun(Target_N66160) -> (get({Target_N66160, '$class'})):getInstance(Target_N66160, get({This, abeClientInformation}), HashMap, PageContext) end)('NewWorkFlowFactory':getInstance())).

% throws Exception
delete(This) ->
        try
        try
            StringUtil = 'StringUtil':getInstance(),
            (fun(Target_N66347) -> (get({Target_N66347, '$class'})):delete(Target_N66347, (get({get({This, workFlowInterface}), '$class'})):getName(get({This, workFlowInterface})), get({StringUtil, 'EMPTY_STRING'})) end)((fun(Target_N66354) -> (get({Target_N66354, '$class'})):create2(Target_N66354) end)('WorkFlowEntityFactory':getInstance())),
            Success = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Successfully Removed the workflow with ", get({'WorkFlowData':getInstance(), 'NAME'})]), "= "]), (get({get({This, workFlowInterface}), '$class'})):getName(get({This, workFlowInterface}))]), " from "]),
            case (fun(Target_N66527) -> (get({Target_N66527, '$class'})):contains(Target_N66527, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            try
                put({local, error}, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failed to remove workflow with ", get({'WorkFlowData':getInstance(), 'NAME'})]), "= "]), (get({get({This, workFlowInterface}), '$class'})):getName(get({This, workFlowInterface}))]), " from "])),
                case (fun(Target_N66768) -> (get({Target_N66768, '$class'})):contains(Target_N66768, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E);
                    false -> ok
                end,
                erlang:error({'Exception', E})
            catch _:E2 when E2 =/= '$break', E2 =/= '$continue', (not is_tuple(E2) orelse element(1, E2) =/= '$return') ->
                put({local, error}, "Failed to get data from workflowinterface to set error string"),
                case (fun(Target_N66964) -> (get({Target_N66964, '$class'})):contains(Target_N66964, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E2);
                    false -> ok
                end,
                throw({'$return', get({local, error})})
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

insert(This) ->
        try
        try
            Success = "New User Successfully added to the Users Table",
            case (fun(Target_N67226) -> (get({Target_N67226, '$class'})):contains(Target_N67226, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "add()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add User",
            case (fun(Target_N67384) -> (get({Target_N67384, '$class'})):contains(Target_N67384, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "add()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "Updated WorkFlow Successfully",
            case (fun(Target_N67613) -> (get({Target_N67613, '$class'})):contains(Target_N67613, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update WorkFlow",
            case (fun(Target_N67771) -> (get({Target_N67771, '$class'})):contains(Target_N67771, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

