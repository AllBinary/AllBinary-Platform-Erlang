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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'ModifyTag':'$init'(This, 'TransformInfoRequestHelperFactory':new()),
        init_fields(This).

new(TagHelperFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TagHelperFactoryInterface),
    This.

'$init'(This, TagHelperFactoryInterface) ->
        'ModifyTag':'$init'(This, TagHelperFactoryInterface),
        init_fields(This).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, name}, Value),
        (fun(Target_N66488) -> (erlang:get({Target_N66488, '$class'})):put(Target_N66488, erlang:get({'TransformInfoData':getInstance(), 'NAME'}), erlang:get({This, name})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setName(This, Argument1) ->
    'ModifyTag':setName(This, Argument1).

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, storeName}, Value),
        (fun(Target_N66622) -> (erlang:get({Target_N66622, '$class'})):put(Target_N66622, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), erlang:get({This, storeName})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setStoreName(This, Argument1) ->
    'ModifyTag':setStoreName(This, Argument1).

setObjectFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, objectFile}, Value),
        (fun(Target_N66756) -> (erlang:get({Target_N66756, '$class'})):put(Target_N66756, erlang:get({'TransformInfoData':getInstance(), 'OBJECTFILENAME'}), erlang:get({This, objectFile})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setObjectFile(This, Argument1) ->
    'ModifyTag':setObjectFile(This, Argument1).

setObject(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, anyType}, Value),
        (fun(Target_N66890) -> (erlang:get({Target_N66890, '$class'})):put(Target_N66890, erlang:get({'TransformInfoData':getInstance(), 'OBJECT'}), erlang:get({This, anyType})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setObject(This, Argument1) ->
    'ModifyTag':setObject(This, Argument1).

setTemplateFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, templateFile}, Value),
        (fun(Target_N67024) -> (erlang:get({Target_N67024, '$class'})):put(Target_N67024, erlang:get({'TransformInfoData':getInstance(), 'TEMPLATEFILENAME'}), erlang:get({This, templateFile})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setTemplateFile(This, Argument1) ->
    'ModifyTag':setTemplateFile(This, Argument1).

setTemplate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, template}, Value),
        (fun(Target_N67158) -> (erlang:get({Target_N67158, '$class'})):put(Target_N67158, erlang:get({'TransformInfoData':getInstance(), 'TEMPLATE'}), erlang:get({This, template})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setTemplate(This, Argument1) ->
    'ModifyTag':setTemplate(This, Argument1).

setDataFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, dataFile}, Value),
        (fun(Target_N67292) -> (erlang:get({Target_N67292, '$class'})):put(Target_N67292, erlang:get({'TransformInfoData':getInstance(), 'DATAFILENAME'}), erlang:get({This, dataFile})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setDataFile(This, Argument1) ->
    'ModifyTag':setDataFile(This, Argument1).

setData(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, data}, Value),
        (fun(Target_N67426) -> (erlang:get({Target_N67426, '$class'})):put(Target_N67426, erlang:get({'TransformInfoData':getInstance(), 'DATA'}), erlang:get({This, data})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setData(This, Argument1) ->
    'ModifyTag':setData(This, Argument1).

setObjectConfigFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, objectConfigFile}, Value),
        (fun(Target_N67560) -> (erlang:get({Target_N67560, '$class'})):put(Target_N67560, erlang:get({'TransformInfoData':getInstance(), 'OBJECTCONFIGFILENAME'}), erlang:get({This, objectConfigFile})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setObjectConfigFile(This, Argument1) ->
    'ModifyTag':setObjectConfigFile(This, Argument1).

setObjectConfig(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, objectConfig}, Value),
        (fun(Target_N67694) -> (erlang:get({Target_N67694, '$class'})):put(Target_N67694, erlang:get({'TransformInfoData':getInstance(), 'OBJECTCONFIG'}), erlang:get({This, objectConfig})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setObjectConfig(This, Argument1) ->
    'ModifyTag':setObjectConfig(This, Argument1).

setType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, type}, Value),
        (fun(Target_N67828) -> (erlang:get({Target_N67828, '$class'})):put(Target_N67828, erlang:get({'OutputTypeData':getInstance(), 'NAME'}), erlang:get({This, type})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
        case (fun(Target_N67889) -> (erlang:get({Target_N67889, '$class'})):contains(Target_N67889, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67948) -> (erlang:get({Target_N67948, '$class'})):putF(Target_N67948, allbinary_java:string_concat(["TransformInfoTag type set: ", erlang:get({This, type})]), This, "setType") end)(erlang:get({This, logUtil}));
            false -> ok
        end;
setType(This, Argument1) ->
    'ModifyTag':setType(This, Argument1).

getName(This) ->
        erlang:get({This, name}).

getObjectFile(This) ->
        erlang:get({This, objectFile}).

% throws JspTagException
doStartTag(This) ->
        try
        try
            throw({'$return', 'ModifyTag':doStartTag(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('ModifyTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

