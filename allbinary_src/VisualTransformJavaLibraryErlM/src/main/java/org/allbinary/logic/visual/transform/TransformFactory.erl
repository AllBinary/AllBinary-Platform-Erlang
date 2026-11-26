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
% package org.allbinary.logic.visual.transform
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.data.tables.transform.info.TransformInfoEntity
% import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformFactory').
-allbinary_package('org.allbinary.logic.visual.transform').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TransformFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformFactory', instance)).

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
getInstance(This, AbeClientInformation, ViewName, OwnerTransformInfoInterface) when (is_list(ViewName) orelse ViewName =:= undefined) ->
        try
        try
            case (fun(Target_N66374) -> (erlang:get({Target_N66374, '$class'})):contains(Target_N66374, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66433) -> (erlang:get({Target_N66433, '$class'})):putF(Target_N66433, allbinary_java:string_concat(["Creating Transform: ", ViewName]), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            OwnerTransformInfoHttpInterface = OwnerTransformInfoInterface,
            TransformInfoEntity = 'TransformInfoEntityBuilder':getInstance(),
            TransformInfoInterface = (erlang:get({TransformInfoEntity, '$class'})):get(TransformInfoEntity, ViewName, (erlang:get({OwnerTransformInfoHttpInterface, '$class'})):getPropertiesHashMap(OwnerTransformInfoHttpInterface), (erlang:get({OwnerTransformInfoHttpInterface, '$class'})):getPageContext(OwnerTransformInfoHttpInterface)),
            case (TransformInfoInterface =:= undefined) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["No Such View In DB: ", ViewName])});
                false -> ok
            end,
            (erlang:get({TransformInfoInterface, '$class'})):setChild(TransformInfoInterface),
            AnyType = (fun(Target_N66775) -> (erlang:get({Target_N66775, '$class'})):getInstance(Target_N66775, AbeClientInformation, TransformInfoInterface) end)('TransformInfoObjectFactory':getInstance()),
            case (fun(Target_N66837) -> (erlang:get({Target_N66837, '$class'})):contains(Target_N66837, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66896) -> (erlang:get({Target_N66896, '$class'})):putF(Target_N66896, allbinary_java:string_concat(["Created Transform: ", ViewName]), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67004) -> (erlang:get({Target_N67004, '$class'})):contains(Target_N67004, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67063) -> (erlang:get({Target_N67063, '$class'})):put(Target_N67063, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
% throws Exception
getInstance(This, AbeClientInformation, PropertiesHashMap, PageContext) ->
        try
        try
            TransformInfoData = 'TransformInfoData':getInstance(),
            case (fun(Target_N67354) -> (erlang:get({Target_N67354, '$class'})):contains(Target_N67354, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67413) -> (erlang:get({Target_N67413, '$class'})):putF(Target_N67413, allbinary_java:string_concat(["Creating Transform: ", (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get({TransformInfoData, 'NAME'}))]), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            TransformInfoEntity = 'TransformInfoEntityBuilder':getInstance(),
            erlang:put({local, ?MODULE, 'N67285', transformInfoInterface}, (erlang:get({TransformInfoEntity, '$class'})):get(TransformInfoEntity, (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get({TransformInfoData, 'NAME'})), PropertiesHashMap, PageContext)),
            case (erlang:get({local, ?MODULE, 'N67285', transformInfoInterface}) =/= undefined) of
                true ->
                (fun(Target_N67762) -> (erlang:get({Target_N67762, '$class'})):override(Target_N67762, PropertiesHashMap) end)(erlang:get({local, ?MODULE, 'N67285', transformInfoInterface}));
                false ->
                erlang:put({local, ?MODULE, 'N67285', transformInfoInterface}, 'TransformInfoHttpFactory':getInstance(PropertiesHashMap, PageContext))
            end,
            AnyType = (fun(Target_N67811) -> (erlang:get({Target_N67811, '$class'})):getInstance(Target_N67811, AbeClientInformation, erlang:get({local, ?MODULE, 'N67285', transformInfoInterface})) end)('TransformInfoObjectFactory':getInstance()),
            case (fun(Target_N67873) -> (erlang:get({Target_N67873, '$class'})):contains(Target_N67873, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67932) -> (erlang:get({Target_N67932, '$class'})):putF(Target_N67932, allbinary_java:string_concat(["Created Transform: ", (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get({TransformInfoData, 'NAME'}))]), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68067) -> (erlang:get({Target_N68067, '$class'})):contains(Target_N68067, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Failed To Get Instance: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get({'TransformInfoData':getInstance(), 'NAME'}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "->TransformFactory"),
                (fun(Target_N68297) -> (erlang:get({Target_N68297, '$class'})):put(Target_N68297, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


% throws Exception
getInstance(This, AbeClientInformation, TransformInfoInterface) ->
        try
        try
            case (fun(Target_N68534) -> (erlang:get({Target_N68534, '$class'})):contains(Target_N68534, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68593) -> (erlang:get({Target_N68593, '$class'})):putF(Target_N68593, allbinary_java:string_concat(["Creating Transform: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "getInstance(TransformInfoInterface)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            AnyType = (fun(Target_N68669) -> (erlang:get({Target_N68669, '$class'})):getInstance(Target_N68669, AbeClientInformation, TransformInfoInterface) end)('TransformInfoObjectFactory':getInstance()),
            case (fun(Target_N68731) -> (erlang:get({Target_N68731, '$class'})):contains(Target_N68731, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68790) -> (erlang:get({Target_N68790, '$class'})):putF(Target_N68790, allbinary_java:string_concat(["Created Transform: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "getInstance(TransformInfoInterface)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68891) -> (erlang:get({Target_N68891, '$class'})):contains(Target_N68891, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68950) -> (erlang:get({Target_N68950, '$class'})):put(Target_N68950, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(TransformInfoInterface)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

