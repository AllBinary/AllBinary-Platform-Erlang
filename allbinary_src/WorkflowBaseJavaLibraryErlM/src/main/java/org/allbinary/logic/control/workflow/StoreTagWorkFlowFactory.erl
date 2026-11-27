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

-module('StoreTagWorkFlowFactory').
-allbinary_package('org.allbinary.logic.control.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'StoreTagWorkFlowFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('StoreTagWorkFlowFactory', instance)).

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
            case (fun(Target_N66218) -> (erlang:get({Target_N66218, '$class'})):contains(Target_N66218, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66125', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N66316) -> (erlang:get({Target_N66316, '$class'})):append(Target_N66316, "Creating WorkFlow: ") end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                (fun(Target_N66343) -> (erlang:get({Target_N66343, '$class'})):append(Target_N66343, erlang:get({local, ?MODULE, 'N66125', workFlowClassName})) end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                (fun(Target_N66374) -> (erlang:get({Target_N66374, '$class'})):append(Target_N66374, "->") end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                (fun(Target_N66401) -> (erlang:get({Target_N66401, '$class'})):append(Target_N66401, 'Class':getName(erlang:get({erlang:get(allbinary_java:static_key('StoreTagWorkFlowFactory', instance)), '$class'}))) end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                erlang:put({local, ?MODULE, 'N66125', commonStrings}, 'CommonStrings':getInstance()),
                (fun(Target_N66506) -> (erlang:get({Target_N66506, '$class'})):putF(Target_N66506, (fun(Target_N66526) -> (erlang:get({Target_N66526, '$class'})):toString(Target_N66526) end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})), This, erlang:get({erlang:get({local, ?MODULE, 'N66125', commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66125', params}, array:new(2, {default, undefined})),
            erlang:put({local, ?MODULE, 'N66125', classes}, array:new(2, {default, undefined})),
            erlang:put({local, ?MODULE, 'N66125', classes}, array:set(0, erlang:get({PropertiesHashMap, '$class'}), erlang:get({local, ?MODULE, 'N66125', classes}))),
            erlang:put({local, ?MODULE, 'N66125', classes}, array:set(1, (fun(Target_N66745) -> (erlang:get({Target_N66745, '$class'})):getClass(Target_N66745, AbeClientInformation, "javax.servlet.jsp.PageContext") end)('AbeFactory':getInstance()), erlang:get({local, ?MODULE, 'N66125', classes}))),
            erlang:put({local, ?MODULE, 'N66125', params}, array:set(0, PropertiesHashMap, erlang:get({local, ?MODULE, 'N66125', params}))),
            erlang:put({local, ?MODULE, 'N66125', params}, array:set(1, PageContext, erlang:get({local, ?MODULE, 'N66125', params}))),
            throw({'$return', (fun(Target_N66886) -> (erlang:get({Target_N66886, '$class'})):getInstance(Target_N66886, AbeClientInformation, erlang:get({local, ?MODULE, 'N66125', workFlowClassName}), erlang:get({local, ?MODULE, 'N66125', classes}), erlang:get({local, ?MODULE, 'N66125', params})) end)('AbeFactory':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66970) -> (erlang:get({Target_N66970, '$class'})):contains(Target_N66970, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66125', workFlowClassName}, (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME')))),
                erlang:put({local, ?MODULE, 'N66125', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N67142) -> (erlang:get({Target_N67142, '$class'})):append(Target_N67142, "Error Creating WorkFlow: ") end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                (fun(Target_N67169) -> (erlang:get({Target_N67169, '$class'})):append(Target_N67169, erlang:get({local, ?MODULE, 'N66125', workFlowClassName})) end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                (fun(Target_N67200) -> (erlang:get({Target_N67200, '$class'})):append(Target_N67200, "->") end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                (fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):append(Target_N67227, 'Class':getName(erlang:get({erlang:get(allbinary_java:static_key('StoreTagWorkFlowFactory', instance)), '$class'}))) end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})),
                erlang:put({local, ?MODULE, 'N66125', commonStrings}, 'CommonStrings':getInstance()),
                (fun(Target_N67332) -> (erlang:get({Target_N67332, '$class'})):put(Target_N67332, (fun(Target_N67352) -> (erlang:get({Target_N67352, '$class'})):toString(Target_N67352) end)(erlang:get({local, ?MODULE, 'N66125', stringBuffer})), This, erlang:get({erlang:get({local, ?MODULE, 'N66125', commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

