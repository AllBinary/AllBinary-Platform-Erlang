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
% package org.allbinary.logic.visual.transform.generator
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.InputOutputTypeData
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.TransformFactory
% import org.allbinary.logic.visual.transform.TransformInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoDomNode
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformGeneratorUtil').
-allbinary_package('org.allbinary.logic.visual.transform.generator').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'TransformGeneratorUtil':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        get(allbinary_java:static_key('TransformGeneratorUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
generate(This, AbeClientInformation, TransformInfoInterface, OwnerTransformInfoInterface) ->
        try
            case (fun(Target_N66219) -> (get({Target_N66219, '$class'})):contains(Target_N66219, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Generating View: ", (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "generate()");
                false -> ok
            end,
            ComponentInterface = (fun(Target_N66347) -> (get({Target_N66347, '$class'})):getInstance(Target_N66347, AbeClientInformation, (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface), OwnerTransformInfoInterface) end)('TransformFactory':getInstance()),
            Result = (get({ComponentInterface, '$class'})):view(ComponentInterface),
            HttpTransformInfoInterface = (get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface),
            InputOutputTypeData = 'InputOutputTypeData':getInstance(),
            case (allbinary_java:index_of(Result, "<HTML>") >= 0) of
                true ->
                (fun(Target_N66676) -> (get({Target_N66676, '$class'})):put(Target_N66676, get({InputOutputTypeData, 'NAME'}), get({InputOutputTypeData, 'DEFAULT'})) end)((get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface));
                false ->
                (fun(Target_N66606) -> (get({Target_N66606, '$class'})):put(Target_N66606, get({InputOutputTypeData, 'NAME'}), get({InputOutputTypeData, 'DEFAULT_FRAGMENT'})) end)((get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface))
            end,
            (fun(Target_N66742) -> (get({Target_N66742, '$class'})):process(Target_N66742, Result) end)('StoreFileGenerator':new((get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66808) -> (get({Target_N66808, '$class'})):contains(Target_N66808, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate a view", This, "generate()", E);
                false -> ok
            end,
            erlang:error(E)
        end
% unreachable Java overload generate(AbeClientInformationInterface abeClientInformation, TransformInfoDomNode transformInfoDomNode, TransformInfoInterface ownerTransformInfoInterface) has the same guards as an earlier clause
.

% throws Exception
generate__LAbeClientInformationInterface_2LTransformInfoInterface_2LTransformInfoInterface_2(This, AbeClientInformation, TransformInfoInterface, OwnerTransformInfoInterface) ->
        try
            case (fun(Target_N66219) -> (get({Target_N66219, '$class'})):contains(Target_N66219, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Generating View: ", (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "generate()");
                false -> ok
            end,
            ComponentInterface = (fun(Target_N66347) -> (get({Target_N66347, '$class'})):getInstance(Target_N66347, AbeClientInformation, (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface), OwnerTransformInfoInterface) end)('TransformFactory':getInstance()),
            Result = (get({ComponentInterface, '$class'})):view(ComponentInterface),
            HttpTransformInfoInterface = (get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface),
            InputOutputTypeData = 'InputOutputTypeData':getInstance(),
            case (allbinary_java:index_of(Result, "<HTML>") >= 0) of
                true ->
                (fun(Target_N66676) -> (get({Target_N66676, '$class'})):put(Target_N66676, get({InputOutputTypeData, 'NAME'}), get({InputOutputTypeData, 'DEFAULT'})) end)((get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface));
                false ->
                (fun(Target_N66606) -> (get({Target_N66606, '$class'})):put(Target_N66606, get({InputOutputTypeData, 'NAME'}), get({InputOutputTypeData, 'DEFAULT_FRAGMENT'})) end)((get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface))
            end,
            (fun(Target_N66742) -> (get({Target_N66742, '$class'})):process(Target_N66742, Result) end)('StoreFileGenerator':new((get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66808) -> (get({Target_N66808, '$class'})):contains(Target_N66808, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate a view", This, "generate()", E);
                false -> ok
            end,
            erlang:error(E)
        end.

% throws Exception
generate__LAbeClientInformationInterface_2LTransformInfoDomNode_2LTransformInfoInterface_2(This, AbeClientInformation, TransformInfoDomNode, OwnerTransformInfoInterface) ->
        (get({This, '$class'})):generate(This, AbeClientInformation, (get({TransformInfoDomNode, '$class'})):getTransformInfoInterface(TransformInfoDomNode), OwnerTransformInfoInterface).


