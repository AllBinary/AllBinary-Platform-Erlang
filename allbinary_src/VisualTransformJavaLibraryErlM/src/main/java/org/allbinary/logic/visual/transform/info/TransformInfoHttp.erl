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
% package org.allbinary.logic.visual.transform.info
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.AbContext
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlData
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoHttp').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformInfoHttpInterface
-allbinary_super(['TransformInfo']).
-allbinary_implements(['TransformInfoHttpInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfo', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, abContext, undefined),
    ok.


new(PropertiesHashMap, PageContext, Crud) when is_boolean(Crud) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext, Crud),
    This;
new(Request, PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Request, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext, Crud) when is_boolean(Crud) ->
        'TransformInfo':'$init'(This),
        init_fields(This),
        erlang:put({This, abContext}, 'AbContext':new(PropertiesHashMap, PageContext)),
        case (fun(Target_N66310) -> (erlang:get({Target_N66310, '$class'})):contains(Target_N66310, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):putF(Target_N66369, allbinary_java:string_concat(["Properties HashMap: ", (erlang:get({PropertiesHashMap, '$class'})):toString(PropertiesHashMap)]), This, "Constructor(HashMap, PageContext, boolean)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):override(This, PropertiesHashMap);
'$init'(This, Request, PropertiesHashMap, PageContext) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Request, 'HashMap')), '$ctor_N66881'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66532} -> apply(?MODULE, AllBinaryCtor_N66532, [This, Request, PropertiesHashMap, PageContext]);
        false ->
        'TransformInfo':'$init'(This),
        init_fields(This),
        erlang:put({This, abContext}, 'AbContext':new(PropertiesHashMap, PageContext)),
        case (fun(Target_N66598) -> (erlang:get({Target_N66598, '$class'})):contains(Target_N66598, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66657) -> (erlang:get({Target_N66657, '$class'})):putF(Target_N66657, allbinary_java:string_concat(["Properties HashMap: ", (erlang:get({PropertiesHashMap, '$class'})):toString(PropertiesHashMap)]), This, "Constructor(HttpServletRequest, HashMap, PageContext)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):set(This, (fun(Target_N66730) -> (erlang:get({Target_N66730, '$class'})):toHashMap(Target_N66730) end)('RequestParams':new(Request))),
        (erlang:get({This, '$class'})):override(This, PropertiesHashMap)
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66881'(This, DatabaseHashMap, PropertiesHashMap, PageContext) ->
        'TransformInfo':'$init'(This),
        init_fields(This),
        erlang:put({This, abContext}, 'AbContext':new(PropertiesHashMap, PageContext)),
        case (fun(Target_N66947) -> (erlang:get({Target_N66947, '$class'})):contains(Target_N66947, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67006) -> (erlang:get({Target_N67006, '$class'})):putF(Target_N67006, allbinary_java:string_concat(["Properties HashMap: ", (erlang:get({PropertiesHashMap, '$class'})):toString(PropertiesHashMap)]), This, "Constructor(HashMap, HashMap, PageContext)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):set(This, DatabaseHashMap).



new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
        'TransformInfo':'$init'(This),
        init_fields(This),
        erlang:put({This, abContext}, 'AbContext':new(PropertiesHashMap, PageContext)),
        case (fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):contains(Target_N67239, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67298) -> (erlang:get({Target_N67298, '$class'})):putF(Target_N67298, allbinary_java:string_concat(["Properties HashMap: ", (erlang:get({PropertiesHashMap, '$class'})):toString(PropertiesHashMap)]), This, "Constructor(HashMap, PageContext)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):set(This, PropertiesHashMap).

new(ParentViewOfThisTransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ParentViewOfThisTransformInfoInterface),
    This.

'$init'(This, ParentViewOfThisTransformInfoInterface) ->
        'TransformInfo':'$init'(This),
        init_fields(This),
        erlang:put({This, abContext}, 'AbContext':new((erlang:get({ParentViewOfThisTransformInfoInterface, '$class'})):getPropertiesHashMap(ParentViewOfThisTransformInfoInterface), (erlang:get({ParentViewOfThisTransformInfoInterface, '$class'})):getPageContext(ParentViewOfThisTransformInfoInterface))).

% throws Exception
set(This, HashMap) ->
        case (fun(Target_N67583) -> (erlang:get({Target_N67583, '$class'})):contains(Target_N67583, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67642) -> (erlang:get({Target_N67642, '$class'})):putF(Target_N67642, allbinary_java:string_concat(["Properties HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "set()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoData = 'TransformInfoData':getInstance(),
        (erlang:get({This, '$class'})):setName(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'NAME'}))),
        (erlang:get({This, '$class'})):setStoreName(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'}))),
        (erlang:get({This, '$class'})):setObjectFile(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECTFILENAME'}))),
        (erlang:get({This, '$class'})):setObject(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECT'}))),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        ObjectConfigString = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECTCONFIG'})),
        case (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, ObjectConfigString, 10, erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))) of
            true ->
            (erlang:get({This, '$class'})):setObjectConfig(This, ObjectConfigString);
            false ->
            (erlang:get({This, '$class'})):setObjectConfig(This, (fun(Target_N68198) -> (erlang:get({Target_N68198, '$class'})):toString(Target_N68198) end)('TransformInfoObjectConfig':new(This)))
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECTCONFIGFILENAME'})))) of
            true ->
            (erlang:get({This, '$class'})):setObjectConfigFile(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECTCONFIGFILENAME'})));
            false -> ok
        end,
        (erlang:get({This, '$class'})):setTemplateFile(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'TEMPLATEFILENAME'}))),
        (erlang:get({This, '$class'})):setTemplate(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'TEMPLATE'}))),
        (erlang:get({This, '$class'})):setDataFile(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'DATAFILENAME'}))),
        (erlang:get({This, '$class'})):setData(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'DATA'}))),
        case (fun(Target_N68673) -> (erlang:get({Target_N68673, '$class'})):contains(Target_N68673, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68732) -> (erlang:get({Target_N68732, '$class'})):putF(Target_N68732, (erlang:get({This, '$class'})):log(This), This, "set()") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

getWeblisketSession(This) ->
        (fun(Target_N68835) -> (erlang:get({Target_N68835, '$class'})):getWeblisketSession(Target_N68835) end)(erlang:get({This, abContext})).

getPageContext(This) ->
        (fun(Target_N68888) -> (erlang:get({Target_N68888, '$class'})):getPageContext(Target_N68888) end)(erlang:get({This, abContext})).

getPropertiesHashMap(This) ->
        (fun(Target_N68941) -> (erlang:get({Target_N68941, '$class'})):getPropertiesHashMap(Target_N68941) end)(erlang:get({This, abContext})).

% throws Exception
getTemplateFilePath(This) ->
        'AbPath':new(('URLGLOBALS':getMainPath() + erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})), (erlang:get({This, '$class'})):getTemplateFile(This)).

% throws Exception
getObjectConfigFilePath(This) ->
        'AbPath':new(('URLGLOBALS':getMainPath() + erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})), (erlang:get({This, '$class'})):getObjectConfigFile(This)).

% throws Exception
getDataFilePath(This) ->
        'AbPath':new(('URLGLOBALS':getMainPath() + erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})), (erlang:get({This, '$class'})):getDataFile(This)).

