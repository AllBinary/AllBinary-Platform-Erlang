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
    put({?MODULE, instance}, 'TransformFactory':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


getInstance() ->
        get(allbinary_java:static_key('TransformFactory', instance)).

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
getInstance(This, AbeClientInformation, ViewName, OwnerTransformInfoInterface) when (is_list(ViewName) orelse ViewName =:= undefined) ->
        try
        try
            case (fun(Target_N66374) -> (get({Target_N66374, '$class'})):contains(Target_N66374, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Creating Transform: ", ViewName]), This, get({get({This, commonStrings}), 'GET_INSTANCE'}));
                false -> ok
            end,
            OwnerTransformInfoHttpInterface = OwnerTransformInfoInterface,
            TransformInfoEntity = 'TransformInfoEntityBuilder':getInstance(),
            TransformInfoInterface = (get({TransformInfoEntity, '$class'})):get(TransformInfoEntity, ViewName, (get({OwnerTransformInfoHttpInterface, '$class'})):getPropertiesHashMap(OwnerTransformInfoHttpInterface), (get({OwnerTransformInfoHttpInterface, '$class'})):getPageContext(OwnerTransformInfoHttpInterface)),
            case (TransformInfoInterface =:= undefined) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["No Such View In DB: ", ViewName])});
                false -> ok
            end,
            (get({TransformInfoInterface, '$class'})):setChild(TransformInfoInterface),
            AnyType = (fun(Target_N66775) -> (get({Target_N66775, '$class'})):getInstance(Target_N66775, AbeClientInformation, TransformInfoInterface) end)('TransformInfoObjectFactory':getInstance()),
            case (fun(Target_N66837) -> (get({Target_N66837, '$class'})):contains(Target_N66837, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Created Transform: ", ViewName]), This, get({get({This, commonStrings}), 'GET_INSTANCE'}));
                false -> ok
            end,
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67004) -> (get({Target_N67004, '$class'})):contains(Target_N67004, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({get({This, commonStrings}), 'GET_INSTANCE'}), E);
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
            case (fun(Target_N67354) -> (get({Target_N67354, '$class'})):contains(Target_N67354, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Creating Transform: ", (get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, get({TransformInfoData, 'NAME'}))]), This, get({get({This, commonStrings}), 'GET_INSTANCE'}));
                false -> ok
            end,
            TransformInfoEntity = 'TransformInfoEntityBuilder':getInstance(),
            put({local, transformInfoInterface}, (get({TransformInfoEntity, '$class'})):get(TransformInfoEntity, (get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, get({TransformInfoData, 'NAME'})), PropertiesHashMap, PageContext)),
            case (get({local, transformInfoInterface}) =/= undefined) of
                true ->
                (get({get({local, transformInfoInterface}), '$class'})):override(get({local, transformInfoInterface}), PropertiesHashMap);
                false ->
                put({local, transformInfoInterface}, 'TransformInfoHttpFactory':getInstance(PropertiesHashMap, PageContext))
            end,
            AnyType = (fun(Target_N67811) -> (get({Target_N67811, '$class'})):getInstance(Target_N67811, AbeClientInformation, get({local, transformInfoInterface})) end)('TransformInfoObjectFactory':getInstance()),
            case (fun(Target_N67873) -> (get({Target_N67873, '$class'})):contains(Target_N67873, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Created Transform: ", (get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, get({TransformInfoData, 'NAME'}))]), This, get({get({This, commonStrings}), 'GET_INSTANCE'}));
                false -> ok
            end,
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68067) -> (get({Target_N68067, '$class'})):contains(Target_N68067, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (get({StringBuffer, '$class'})):append(StringBuffer, "Failed To Get Instance: "),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, get({'TransformInfoData':getInstance(), 'NAME'}))),
                (get({StringBuffer, '$class'})):append(StringBuffer, "->TransformFactory"),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({get({This, commonStrings}), 'GET_INSTANCE'}), E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


% throws Exception
getInstance(This, AbeClientInformation, TransformInfoInterface) ->
        try
        try
            case (fun(Target_N68534) -> (get({Target_N68534, '$class'})):contains(Target_N68534, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Creating Transform: ", (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "getInstance(TransformInfoInterface)");
                false -> ok
            end,
            AnyType = (fun(Target_N68669) -> (get({Target_N68669, '$class'})):getInstance(Target_N68669, AbeClientInformation, TransformInfoInterface) end)('TransformInfoObjectFactory':getInstance()),
            case (fun(Target_N68731) -> (get({Target_N68731, '$class'})):contains(Target_N68731, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Created Transform: ", (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "getInstance(TransformInfoInterface)");
                false -> ok
            end,
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68891) -> (get({Target_N68891, '$class'})):contains(Target_N68891, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstance(TransformInfoInterface)", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

