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
% package tags.transform.info
% import javax.servlet.jsp.JspTagException
% import admin.taghelpers.TagHelperFactoryInterface
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.OutputTypeData
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import taghelpers.transform.info.TransformInfoRequestHelperFactory
% import tags.ModifyTag
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoTag').
-allbinary_package('tags.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifyTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifyTag', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, storeName, undefined),
    allbinary_java:init_field(This, objectFile, undefined),
    allbinary_java:init_field(This, anyType, undefined),
    allbinary_java:init_field(This, objectConfigFile, undefined),
    allbinary_java:init_field(This, objectConfig, undefined),
    allbinary_java:init_field(This, templateFile, undefined),
    allbinary_java:init_field(This, template, undefined),
    allbinary_java:init_field(This, dataFile, undefined),
    allbinary_java:init_field(This, data, undefined),
    allbinary_java:init_field(This, type, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'ModifyTag':'$init'(This, 'TransformInfoRequestHelperFactory':new()),
        init_fields(This).

new(TagHelperFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TagHelperFactoryInterface),
    This.

'$init'(This, TagHelperFactoryInterface) ->
        'ModifyTag':'$init'(This, TagHelperFactoryInterface),
        init_fields(This).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, name}, Value),
        (fun(Target_N66488) -> (get({Target_N66488, '$class'})):put(Target_N66488, get({'TransformInfoData':getInstance(), 'NAME'}), get({This, name})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setName(This, Argument1) ->
    'ModifyTag':setName(This, Argument1).

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, storeName}, Value),
        (fun(Target_N66622) -> (get({Target_N66622, '$class'})):put(Target_N66622, get({'StoreFrontData':getInstance(), 'NAME'}), get({This, storeName})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setStoreName(This, Argument1) ->
    'ModifyTag':setStoreName(This, Argument1).

setObjectFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, objectFile}, Value),
        (fun(Target_N66756) -> (get({Target_N66756, '$class'})):put(Target_N66756, get({'TransformInfoData':getInstance(), 'OBJECTFILENAME'}), get({This, objectFile})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setObjectFile(This, Argument1) ->
    'ModifyTag':setObjectFile(This, Argument1).

setObject(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, anyType}, Value),
        (fun(Target_N66890) -> (get({Target_N66890, '$class'})):put(Target_N66890, get({'TransformInfoData':getInstance(), 'OBJECT'}), get({This, anyType})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setObject(This, Argument1) ->
    'ModifyTag':setObject(This, Argument1).

setTemplateFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, templateFile}, Value),
        (fun(Target_N67024) -> (get({Target_N67024, '$class'})):put(Target_N67024, get({'TransformInfoData':getInstance(), 'TEMPLATEFILENAME'}), get({This, templateFile})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setTemplateFile(This, Argument1) ->
    'ModifyTag':setTemplateFile(This, Argument1).

setTemplate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, template}, Value),
        (fun(Target_N67158) -> (get({Target_N67158, '$class'})):put(Target_N67158, get({'TransformInfoData':getInstance(), 'TEMPLATE'}), get({This, template})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setTemplate(This, Argument1) ->
    'ModifyTag':setTemplate(This, Argument1).

setDataFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, dataFile}, Value),
        (fun(Target_N67292) -> (get({Target_N67292, '$class'})):put(Target_N67292, get({'TransformInfoData':getInstance(), 'DATAFILENAME'}), get({This, dataFile})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setDataFile(This, Argument1) ->
    'ModifyTag':setDataFile(This, Argument1).

setData(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, data}, Value),
        (fun(Target_N67426) -> (get({Target_N67426, '$class'})):put(Target_N67426, get({'TransformInfoData':getInstance(), 'DATA'}), get({This, data})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setData(This, Argument1) ->
    'ModifyTag':setData(This, Argument1).

setObjectConfigFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, objectConfigFile}, Value),
        (fun(Target_N67560) -> (get({Target_N67560, '$class'})):put(Target_N67560, get({'TransformInfoData':getInstance(), 'OBJECTCONFIGFILENAME'}), get({This, objectConfigFile})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setObjectConfigFile(This, Argument1) ->
    'ModifyTag':setObjectConfigFile(This, Argument1).

setObjectConfig(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, objectConfig}, Value),
        (fun(Target_N67694) -> (get({Target_N67694, '$class'})):put(Target_N67694, get({'TransformInfoData':getInstance(), 'OBJECTCONFIG'}), get({This, objectConfig})) end)((get({This, '$class'})):getPropertiesHashMap(This));
setObjectConfig(This, Argument1) ->
    'ModifyTag':setObjectConfig(This, Argument1).

setType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, type}, Value),
        (fun(Target_N67828) -> (get({Target_N67828, '$class'})):put(Target_N67828, get({'OutputTypeData':getInstance(), 'NAME'}), get({This, type})) end)((get({This, '$class'})):getPropertiesHashMap(This)),
        case (fun(Target_N67889) -> (get({Target_N67889, '$class'})):contains(Target_N67889, get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["TransformInfoTag type set: ", get({This, type})]), This, "setType");
            false -> ok
        end;
setType(This, Argument1) ->
    'ModifyTag':setType(This, Argument1).

getName(This) ->
        get({This, name}).

getObjectFile(This) ->
        get({This, objectFile}).

% throws JspTagException
doStartTag(This) ->
        try
        try
            throw({'$return', 'ModifyTag':doStartTag(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('ModifyTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

