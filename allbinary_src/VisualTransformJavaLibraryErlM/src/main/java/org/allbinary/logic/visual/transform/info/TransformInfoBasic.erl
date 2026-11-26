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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.AbContext
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface
% import org.w3c.dom.Document
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface

-module('TransformInfoBasic').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformInfoHttpInterface
-allbinary_super(['AbContext']).
-allbinary_implements(['TransformInfoHttpInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbContext', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    ok.


new(StoreFrontInterface, PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontInterface, PropertiesHashMap, PageContext),
    This.

'$init'(This, StoreFrontInterface, PropertiesHashMap, PageContext) ->
        'AbContext':'$init'(This, PropertiesHashMap, PageContext),
        init_fields(This),
        erlang:put({This, storeFrontInterface}, StoreFrontInterface).

getStoreName(This) ->
        (fun(Target_N66103) -> (erlang:get({Target_N66103, '$class'})):getName(Target_N66103) end)(erlang:get({This, storeFrontInterface})).

log(This) ->
        erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}).

override(This, HashMap) ->
        ok.

getName(This) ->
        undefined.

getObjectFile(This) ->
        undefined.

getObject(This) ->
        undefined.

getObjectConfigInterface(This) ->
        undefined.

setObjectConfigInterface(This, TransformInfoObjectConfigInterface) ->
        ok.

getTemplateFilePath(This) ->
        undefined.

getTemplateFile(This) ->
        undefined.

getTemplate(This) ->
        undefined.

getDataFilePath(This) ->
        undefined.

getDataFile(This) ->
        undefined.

% throws Exception
getDataDocument(This) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        ok;
setName(This, Argument1) ->
    'AbContext':setName(This, Argument1).

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        ok;
setStoreName(This, Argument1) ->
    'AbContext':setStoreName(This, Argument1).

setObjectFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        ok;
setObjectFile(This, Argument1) ->
    'AbContext':setObjectFile(This, Argument1).

setObject(This, AnyType) ->
        ok.

setObjectConfigFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        ok;
setObjectConfigFile(This, Argument1) ->
    'AbContext':setObjectConfigFile(This, Argument1).

setTemplateFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        ok;
setTemplateFile(This, Argument1) ->
    'AbContext':setTemplateFile(This, Argument1).

setTemplate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        ok;
setTemplate(This, Argument1) ->
    'AbContext':setTemplate(This, Argument1).

setDataFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        ok;
setDataFile(This, Argument1) ->
    'AbContext':setDataFile(This, Argument1).

setData(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        ok;
setData(This, Argument1) ->
    'AbContext':setData(This, Argument1).

setChild(This) ->
        ok.

isChild(This) ->
        true.

getImportUriPath(This) ->
        undefined.

setImportUriPath(This, ImportUriPath) when (is_list(ImportUriPath) orelse ImportUriPath =:= undefined) ->
        ok;
setImportUriPath(This, Argument1) ->
    'AbContext':setImportUriPath(This, Argument1).

% throws Exception
getKey(This) ->
        undefined.

% throws Exception
toVector(This) ->
        undefined.

% throws Exception
toHashMap(This) ->
        undefined.

getWeblisketSession(This) ->
        'AbContext':getWeblisketSession(This).

getPageContext(This) ->
        'AbContext':getPageContext(This).

getPropertiesHashMap(This) ->
        'AbContext':getPropertiesHashMap(This).

