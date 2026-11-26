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
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('TableSearchRequest').
-allbinary_package('org.allbinary.logic.control.search').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, xslFile, undefined),
    allbinary_java:init_field(This, pageName, undefined),
    allbinary_java:init_field(This, contentType, undefined),
    allbinary_java:init_field(This, keywords, undefined),
    allbinary_java:init_field(This, searchParams, undefined),
    ok.


new(Keywords, SearchParams, XslFile, ContentType) when (is_list(Keywords) orelse Keywords =:= undefined), (is_list(XslFile) orelse XslFile =:= undefined), (is_list(ContentType) orelse ContentType =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Keywords, SearchParams, XslFile, ContentType),
    This.

'$init'(This, Keywords, SearchParams, XslFile, ContentType) when (is_list(Keywords) orelse Keywords =:= undefined), (is_list(XslFile) orelse XslFile =:= undefined), (is_list(ContentType) orelse ContentType =:= undefined) ->
    init_fields(This),
        erlang:put({This, keywords}, Keywords),
        erlang:put({This, searchParams}, SearchParams),
        erlang:put({This, xslFile}, XslFile),
        erlang:put({This, pageName}, erlang:get({This, pageName})),
        erlang:put({This, contentType}, ContentType).

setKeywords(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, keywords}, Value).

setParams(This, SearchParams) ->
        erlang:put({This, searchParams}, SearchParams).

setXslFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, xslFile}, Value).

setFileBaseName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, pageName}, Value).

setContentType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, contentType}, Value).

getKeywords(This) ->
        erlang:get({This, keywords}).

getParams(This) ->
        erlang:get({This, searchParams}).

% throws Exception
getXslFile(This) ->
        Path = allbinary_java:string_concat([('URLGLOBALS':getMainPath() + erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})), erlang:get({This, xslFile})]),
        Path.

getFileBaseName(This) ->
        erlang:get({This, pageName}).

getContentType(This) ->
        erlang:get({This, contentType}).

% throws Exception
getFileBaseNameNode(This, Document) ->
        'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('SearchData', 'FILENAME')), (erlang:get({This, '$class'})):getFileBaseName(This)).

