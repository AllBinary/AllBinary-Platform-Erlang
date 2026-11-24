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
% package org.allbinary.logic.visual.transform.template.util
% import java.util.HashMap
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData
% import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData
% import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformTemplateCustomizerUtil').
-allbinary_package('org.allbinary.logic.visual.transform.template.util').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'TransformTemplateCustomizerUtil':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, 'CUSTOMIZER_NAME', undefined),
    allbinary_java:init_field(This, 'BODY_VIEWNAMEKEY', undefined),
    allbinary_java:init_field(This, 'TITLE_VIEWNAMEKEY', undefined),
    allbinary_java:init_field(This, 'GLOBALS_NEW', undefined),
    allbinary_java:init_field(This, 'GLOBALS_INSERT', undefined),
    allbinary_java:init_field(This, 'GLOBALS_DELETE', undefined),
    allbinary_java:init_field(This, 'GLOBALS_EDIT', undefined),
    allbinary_java:init_field(This, 'GLOBALS_UPDATE', undefined),
    ok.


getInstance() ->
        get(allbinary_java:static_key('TransformTemplateCustomizerUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        CommonStrings = 'CommonStrings':getInstance(),
        SPACE = get({'CommonSeps':getInstance(), 'SPACE'}),
        put({This, 'CUSTOMIZER_NAME'}, allbinary_java:string_concat([SPACE, get(allbinary_java:static_key('CustomizerTransformInfoData', 'NAME'))])),
        put({This, 'BODY_VIEWNAMEKEY'}, allbinary_java:string_concat([SPACE, get({'BodyData':getInstance(), 'VIEWNAMEKEY'})])),
        put({This, 'TITLE_VIEWNAMEKEY'}, allbinary_java:string_concat([SPACE, get({'TitleData':getInstance(), 'VIEWNAMEKEY'})])),
        put({This, 'GLOBALS_NEW'}, allbinary_java:string_concat([get(allbinary_java:static_key('GLOBALS2', 'NEW')), SPACE])),
        put({This, 'GLOBALS_INSERT'}, allbinary_java:string_concat([get({CommonStrings, 'INSERT'}), SPACE])),
        put({This, 'GLOBALS_DELETE'}, allbinary_java:string_concat([get({CommonStrings, 'DELETE'}), SPACE])),
        put({This, 'GLOBALS_EDIT'}, allbinary_java:string_concat([get(allbinary_java:static_key('GLOBALS2', 'EDIT')), SPACE])),
        put({This, 'GLOBALS_UPDATE'}, allbinary_java:string_concat([get({CommonStrings, 'UPDATE'}), SPACE])).

getPageNameHack(This, ViewName, StoreName) when (is_list(ViewName) orelse ViewName =:= undefined), (is_list(StoreName) orelse StoreName =:= undefined) ->
        SPACE = get({'CommonSeps':getInstance(), 'SPACE'}),
        ONE_EMPTY_STRING_ARRAY = get({'StringUtil':getInstance(), 'ONE_EMPTY_STRING_ARRAY'}),
        HashMap = (fun(Target_N67166) -> (get({Target_N67166, '$class'})):createHashMap(Target_N67166) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, array:from_list([allbinary_java:string_concat([ViewName, SPACE])]), ONE_EMPTY_STRING_ARRAY),
        (get({HashMap, '$class'})):put(HashMap, array:from_list([allbinary_java:string_concat([StoreName, SPACE])]), ONE_EMPTY_STRING_ARRAY),
        (get({HashMap, '$class'})):put(HashMap, array:from_list([get({This, 'CUSTOMIZER_NAME'})]), ONE_EMPTY_STRING_ARRAY),
        (get({HashMap, '$class'})):put(HashMap, array:from_list([get({This, 'BODY_VIEWNAMEKEY'})]), ONE_EMPTY_STRING_ARRAY),
        (get({HashMap, '$class'})):put(HashMap, array:from_list([get({This, 'TITLE_VIEWNAMEKEY'})]), ONE_EMPTY_STRING_ARRAY),
        (get({HashMap, '$class'})):put(HashMap, array:from_list([get({This, 'GLOBALS_NEW'})]), ONE_EMPTY_STRING_ARRAY),
        (get({HashMap, '$class'})):put(HashMap, array:from_list([get({This, 'GLOBALS_INSERT'})]), ONE_EMPTY_STRING_ARRAY),
        (get({HashMap, '$class'})):put(HashMap, array:from_list([get({This, 'GLOBALS_DELETE'})]), ONE_EMPTY_STRING_ARRAY),
        (get({HashMap, '$class'})):put(HashMap, array:from_list([get({This, 'GLOBALS_EDIT'})]), ONE_EMPTY_STRING_ARRAY),
        (get({HashMap, '$class'})):put(HashMap, array:from_list([get({This, 'GLOBALS_UPDATE'})]), ONE_EMPTY_STRING_ARRAY),
        Replace = undefined,
        RootViewName = (get({Replace, '$class'})):all(Replace, ViewName),
        case (fun(Target_N68007) -> (get({Target_N68007, '$class'})):contains(Target_N68007, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["RootViewName for ObjectConfig: ", RootViewName]), This, "getPageNameHack");
            false -> ok
        end,
        RootViewName.

