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
    erlang:put({?MODULE, instance}, 'TransformGeneratorUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformGeneratorUtil', instance)).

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
generate(This, AbeClientInformation, TransformInfoInterface, OwnerTransformInfoInterface) ->
        try
            case (fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):contains(Target_N66219, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66278) -> (erlang:get({Target_N66278, '$class'})):putF(Target_N66278, allbinary_java:string_concat(["Generating View: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "generate()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            ComponentInterface = (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):getInstance(Target_N66347, AbeClientInformation, (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface), OwnerTransformInfoInterface) end)('TransformFactory':getInstance()),
            Result = (erlang:get({ComponentInterface, '$class'})):view(ComponentInterface),
            HttpTransformInfoInterface = (erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface),
            InputOutputTypeData = 'InputOutputTypeData':getInstance(),
            case (allbinary_java:index_of(Result, "<HTML>") >= 0) of
                true ->
                (fun(Target_N66676) -> (erlang:get({Target_N66676, '$class'})):put(Target_N66676, erlang:get({InputOutputTypeData, 'NAME'}), erlang:get({InputOutputTypeData, 'DEFAULT'})) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface));
                false ->
                (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):put(Target_N66606, erlang:get({InputOutputTypeData, 'NAME'}), erlang:get({InputOutputTypeData, 'DEFAULT_FRAGMENT'})) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface))
            end,
            (fun(Target_N66742) -> (erlang:get({Target_N66742, '$class'})):process(Target_N66742, Result) end)('StoreFileGenerator':new((erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):contains(Target_N66808, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66867) -> (erlang:get({Target_N66867, '$class'})):put(Target_N66867, "Failed to generate a view", This, "generate()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
% unreachable Java overload generate(AbeClientInformationInterface abeClientInformation, TransformInfoDomNode transformInfoDomNode, TransformInfoInterface ownerTransformInfoInterface) has the same guards as an earlier clause
.

% throws Exception
generate__LAbeClientInformationInterface_2LTransformInfoInterface_2LTransformInfoInterface_2(This, AbeClientInformation, TransformInfoInterface, OwnerTransformInfoInterface) ->
        try
            case (fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):contains(Target_N66219, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66278) -> (erlang:get({Target_N66278, '$class'})):putF(Target_N66278, allbinary_java:string_concat(["Generating View: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "generate()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            ComponentInterface = (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):getInstance(Target_N66347, AbeClientInformation, (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface), OwnerTransformInfoInterface) end)('TransformFactory':getInstance()),
            Result = (erlang:get({ComponentInterface, '$class'})):view(ComponentInterface),
            HttpTransformInfoInterface = (erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface),
            InputOutputTypeData = 'InputOutputTypeData':getInstance(),
            case (allbinary_java:index_of(Result, "<HTML>") >= 0) of
                true ->
                (fun(Target_N66676) -> (erlang:get({Target_N66676, '$class'})):put(Target_N66676, erlang:get({InputOutputTypeData, 'NAME'}), erlang:get({InputOutputTypeData, 'DEFAULT'})) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface));
                false ->
                (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):put(Target_N66606, erlang:get({InputOutputTypeData, 'NAME'}), erlang:get({InputOutputTypeData, 'DEFAULT_FRAGMENT'})) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface))
            end,
            (fun(Target_N66742) -> (erlang:get({Target_N66742, '$class'})):process(Target_N66742, Result) end)('StoreFileGenerator':new((erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):contains(Target_N66808, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66867) -> (erlang:get({Target_N66867, '$class'})):put(Target_N66867, "Failed to generate a view", This, "generate()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

% throws Exception
generate__LAbeClientInformationInterface_2LTransformInfoDomNode_2LTransformInfoInterface_2(This, AbeClientInformation, TransformInfoDomNode, OwnerTransformInfoInterface) ->
        (erlang:get({This, '$class'})):generate(This, AbeClientInformation, (erlang:get({TransformInfoDomNode, '$class'})):getTransformInfoInterface(TransformInfoDomNode), OwnerTransformInfoInterface).


