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
% package org.allbinary.logic.visual.transform.info.objectConfig.generator
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.InputOutputTypeData
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoObjectConfigGeneratorFactory').
-allbinary_package('org.allbinary.logic.visual.transform.info.objectConfig.generator').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformInfoObjectConfigGeneratorFactoryInterface
-allbinary_implements(['TransformInfoObjectConfigGeneratorFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, instance}, 'TransformInfoObjectConfigGeneratorFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformInfoObjectConfigGeneratorFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(This, TransformInfoInterface) ->
        try
        Type = (fun(Target_N66032) -> (erlang:get({Target_N66032, '$class'})):getOutputTypeName(Target_N66032) end)((erlang:get({TransformInfoInterface, '$class'})):getObjectConfigInterface(TransformInfoInterface)),
        case (fun(Target_N66084) -> (erlang:get({Target_N66084, '$class'})):contains(Target_N66084, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66193) -> (erlang:get({Target_N66193, '$class'})):putF(Target_N66193, allbinary_java:string_concat(["Generating Instance for type: ", Type]), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case (((Type =:= undefined) orelse ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({'InputOutputTypeData':getInstance(), 'RESPONSE'})) =:= 0)) orelse (erlang:get({TransformInfoInterface, '$class'})):isChild(TransformInfoInterface)) of
            true ->
            throw({'$return', 'BasicGenerator':new()});
            false ->
            case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({'InputOutputTypeData':getInstance(), 'FILE'})) =:= 0) of
            true ->
            throw({'$return', 'StoreFileGenerator':new(TransformInfoInterface)});
            false ->
            erlang:error({'Exception', "No Such TransformInfoObjectConfigGenerator Type"})
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

