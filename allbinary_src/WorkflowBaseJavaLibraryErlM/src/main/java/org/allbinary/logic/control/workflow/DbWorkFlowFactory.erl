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
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.loader.AbeFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DbWorkFlowFactory').
-allbinary_package('org.allbinary.logic.control.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DbWorkFlowFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('DbWorkFlowFactory', instance)).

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
getInstance(This, AbeClientInformation, HashMap) ->
        try
        try
            ClassName = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME'))),
            erlang:put({local, ?MODULE, 'N66070', params}, array:new(1, {default, undefined})),
            erlang:put({local, ?MODULE, 'N66070', classes}, array:new(1, {default, undefined})),
            erlang:put({local, ?MODULE, 'N66070', classes}, array:set(0, erlang:get({HashMap, '$class'}), erlang:get({local, ?MODULE, 'N66070', classes}))),
            erlang:put({local, ?MODULE, 'N66070', params}, array:set(0, HashMap, erlang:get({local, ?MODULE, 'N66070', params}))),
            AnyType = (fun(Target_N66407) -> (erlang:get({Target_N66407, '$class'})):getInstance(Target_N66407, AbeClientInformation, ClassName, erlang:get({local, ?MODULE, 'N66070', classes}), erlang:get({local, ?MODULE, 'N66070', params})) end)('AbeFactory':getInstance()),
            throw({'$return', 'WorkFlowWrapper':new(AnyType)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66536) -> (erlang:get({Target_N66536, '$class'})):contains(Target_N66536, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66070', commonStrings}, 'CommonStrings':getInstance()),
                (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):put(Target_N66649, erlang:get({erlang:get({local, ?MODULE, 'N66070', commonStrings}), 'EXCEPTION'}), This, "getInstance(HashMap)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

