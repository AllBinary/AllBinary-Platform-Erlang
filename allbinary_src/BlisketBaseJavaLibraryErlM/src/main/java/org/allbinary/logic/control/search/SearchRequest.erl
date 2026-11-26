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
% package org.allbinary.logic.control.search
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.AbContext
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('SearchRequest').
-allbinary_package('org.allbinary.logic.control.search').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbContext']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbContext', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, xslFile, undefined),
    allbinary_java:init_field(This, pageName, undefined),
    allbinary_java:init_field(This, contentType, undefined),
    allbinary_java:init_field(This, searchParams, undefined),
    allbinary_java:init_field(This, storeFront, undefined),
    ok.


new(StoreFront, SearchParams, XslFile, ContentType, PropertiesHashMap, PageContext) when (is_list(XslFile) orelse XslFile =:= undefined), (is_list(ContentType) orelse ContentType =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFront, SearchParams, XslFile, ContentType, PropertiesHashMap, PageContext),
    This.

'$init'(This, StoreFront, SearchParams, XslFile, ContentType, PropertiesHashMap, PageContext) when (is_list(XslFile) orelse XslFile =:= undefined), (is_list(ContentType) orelse ContentType =:= undefined) ->
        'AbContext':'$init'(This, PropertiesHashMap, PageContext),
        init_fields(This),
        erlang:put({This, storeFront}, StoreFront),
        erlang:put({This, searchParams}, SearchParams),
        erlang:put({This, xslFile}, XslFile),
        erlang:put({This, pageName}, erlang:get({This, pageName})),
        erlang:put({This, contentType}, ContentType).

setStoreFront(This, StoreFront) ->
        erlang:put({This, storeFront}, StoreFront).

setParams(This, SearchParams) ->
        erlang:put({This, searchParams}, SearchParams).

setXslFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, xslFile}, Value);
setXslFile(This, Argument1) ->
    'AbContext':setXslFile(This, Argument1).

setFileBaseName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, pageName}, Value);
setFileBaseName(This, Argument1) ->
    'AbContext':setFileBaseName(This, Argument1).

setContentType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, contentType}, Value);
setContentType(This, Argument1) ->
    'AbContext':setContentType(This, Argument1).

getStoreFront(This) ->
        erlang:get({This, storeFront}).

getParams(This) ->
        erlang:get({This, searchParams}).

getXslFile(This) ->
        erlang:get({This, xslFile}).

getFileBaseName(This) ->
        erlang:get({This, pageName}).

getContentType(This) ->
        erlang:get({This, contentType}).

% throws Exception
getFileBaseNameNode(This, Document) ->
        'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('SearchData', 'FILENAME')), (erlang:get({This, '$class'})):getFileBaseName(This)).

