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
% package org.allbinary.logic.control.workflow
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.loader.AbeFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('NewWorkFlowFactory').
-allbinary_package('org.allbinary.logic.control.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'NewWorkFlowFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('NewWorkFlowFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception, LicensingException
getInstance(This, AbeClientInformation, HashMap, PageContext) ->
        try
        try
            ClassName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME'))),
            erlang:put({local, ?MODULE, 'N66125', params}, array:new(2, {default, undefined})),
            erlang:put({local, ?MODULE, 'N66125', classes}, array:new(2, {default, undefined})),
            erlang:put({local, ?MODULE, 'N66125', classes}, array:set(0, erlang:get({HashMap, '$class'}), erlang:get({local, ?MODULE, 'N66125', classes}))),
            erlang:put({local, ?MODULE, 'N66125', classes}, array:set(1, (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):getClass(Target_N66418, AbeClientInformation, "javax.servlet.jsp.PageContext") end)('AbeFactory':getInstance()), erlang:get({local, ?MODULE, 'N66125', classes}))),
            erlang:put({local, ?MODULE, 'N66125', params}, array:set(0, HashMap, erlang:get({local, ?MODULE, 'N66125', params}))),
            erlang:put({local, ?MODULE, 'N66125', params}, array:set(1, PageContext, erlang:get({local, ?MODULE, 'N66125', params}))),
            AnyType = (fun(Target_N66571) -> (erlang:get({Target_N66571, '$class'})):getInstance(Target_N66571, AbeClientInformation, ClassName, erlang:get({local, ?MODULE, 'N66125', classes}), erlang:get({local, ?MODULE, 'N66125', params})) end)('AbeFactory':getInstance()),
            throw({'$return', 'WorkFlowWrapper':new(AnyType)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66700) -> (erlang:get({Target_N66700, '$class'})):contains(Target_N66700, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66125', commonStrings}, 'CommonStrings':getInstance()),
                (fun(Target_N66809) -> (erlang:get({Target_N66809, '$class'})):put(Target_N66809, erlang:get({erlang:get({local, ?MODULE, 'N66125', commonStrings}), 'EXCEPTION'}), This, "getInstance(HashMap)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception, LicensingException
getInstance(This, AbeClientInformation, ClassName) when (is_list(ClassName) orelse ClassName =:= undefined) ->
        try
        try
            StringUtil = 'StringUtil':getInstance(),
            case ((ClassName =/= undefined) andalso ((erlang:get({ClassName, '$class'})):compareTo(ClassName, erlang:get({StringUtil, 'EMPTY_STRING'})) =/= 0)) of
                true ->
                AnyType = (fun(Target_N67413) -> (erlang:get({Target_N67413, '$class'})):getInstance(Target_N67413, AbeClientInformation, ClassName, undefined, undefined) end)('AbeFactory':getInstance()),
                throw({'$return', 'WorkFlowWrapper':new(AnyType)});
                false ->
                erlang:error({'Exception', "No WorkFlow ClassName"})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67535) -> (erlang:get({Target_N67535, '$class'})):contains(Target_N67535, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N67233', commonStrings}, 'CommonStrings':getInstance()),
                (fun(Target_N67644) -> (erlang:get({Target_N67644, '$class'})):put(Target_N67644, erlang:get({erlang:get({local, ?MODULE, 'N67233', commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({local, ?MODULE, 'N67233', commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

