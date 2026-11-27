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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.loader.AbeFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TagWorkFlowFactory').
-allbinary_package('org.allbinary.logic.control.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TagWorkFlowFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TagWorkFlowFactory', instance)).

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
getInstance(This, AbeClientInformation, PropertiesHashMap, PageContext) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66125', workFlowClassName}, (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME')))),
            erlang:put({local, ?MODULE, 'N66125', params}, array:new(2, {default, undefined})),
            erlang:put({local, ?MODULE, 'N66125', classes}, array:new(2, {default, undefined})),
            erlang:put({local, ?MODULE, 'N66125', classes}, array:set(0, erlang:get({PropertiesHashMap, '$class'}), erlang:get({local, ?MODULE, 'N66125', classes}))),
            erlang:put({local, ?MODULE, 'N66125', classes}, array:set(1, (fun(Target_N66414) -> (erlang:get({Target_N66414, '$class'})):getClass(Target_N66414, AbeClientInformation, "javax.servlet.jsp.PageContext") end)('AbeFactory':getInstance()), erlang:get({local, ?MODULE, 'N66125', classes}))),
            erlang:put({local, ?MODULE, 'N66125', params}, array:set(0, PropertiesHashMap, erlang:get({local, ?MODULE, 'N66125', params}))),
            erlang:put({local, ?MODULE, 'N66125', params}, array:set(1, PageContext, erlang:get({local, ?MODULE, 'N66125', params}))),
            throw({'$return', (fun(Target_N66555) -> (erlang:get({Target_N66555, '$class'})):getInstance(Target_N66555, AbeClientInformation, erlang:get({local, ?MODULE, 'N66125', workFlowClassName}), erlang:get({local, ?MODULE, 'N66125', classes}), erlang:get({local, ?MODULE, 'N66125', params})) end)('AbeFactory':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66639) -> (erlang:get({Target_N66639, '$class'})):contains(Target_N66639, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66125', workFlowClassName}, (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME')))),
                erlang:put({local, ?MODULE, 'N66125', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N66825) -> (erlang:get({Target_N66825, '$class'})):append(Target_N66825, "Failed To Get Instance: ") end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                (fun(Target_N66852) -> (erlang:get({Target_N66852, '$class'})):append(Target_N66852, erlang:get({local, ?MODULE, 'N66125', workFlowClassName})) end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):append(Target_N66883, "->") end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                (fun(Target_N66910) -> (erlang:get({Target_N66910, '$class'})):append(Target_N66910, 'Class':getName(erlang:get({erlang:get(allbinary_java:static_key('TagWorkFlowFactory', instance)), '$class'}))) end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                erlang:put({local, ?MODULE, 'N66125', commonStrings}, 'CommonStrings':getInstance()),
                (fun(Target_N67015) -> (erlang:get({Target_N67015, '$class'})):put(Target_N67015, (fun(Target_N67035) -> (erlang:get({Target_N67035, '$class'})):toString(Target_N67035) end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})), This, erlang:get({erlang:get({local, ?MODULE, 'N66125', commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

