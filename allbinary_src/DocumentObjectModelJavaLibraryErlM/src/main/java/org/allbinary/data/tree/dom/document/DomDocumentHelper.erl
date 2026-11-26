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
% package org.allbinary.data.tree.dom.document
% import java.io.InputStream
% import java.io.StringBufferInputStream
% import javax.xml.parsers.DocumentBuilder
% import javax.xml.parsers.DocumentBuilderFactory
% import org.allbinary.string.CommonPhoneStrings
% import org.w3c.dom.Document

-module('DomDocumentHelper').
-allbinary_package('org.allbinary.data.tree.dom.document').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init() ->
        CommonPhoneStrings = 'CommonPhoneStrings':getInstance(),
        'System':setProperty("jdk.xml.maxElementDepth", erlang:get({CommonPhoneStrings, 'ZERO'})),
        'System':setProperty("jdk.xml.xpathExprOpLimit", erlang:get({CommonPhoneStrings, 'ZERO'})),
        'System':setProperty("jdk.xml.xpathTotalOpLimit", erlang:get({CommonPhoneStrings, 'ZERO'})),
        LIMIT = "500000",
        'System':setProperty("jdk.xml.maxGeneralEntitySizeLimit", LIMIT),
        'System':setProperty("jdk.xml.totalEntitySizeLimit", LIMIT).

create() ->
        try
        try
            Factory = 'DocumentBuilderFactory':newInstance(),
            Builder = (erlang:get({Factory, '$class'})):newDocumentBuilder(Factory),
            Document = (erlang:get({Builder, '$class'})):newDocument(Builder),
            throw({'$return', Document})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
create(XmlString) when (is_list(XmlString) orelse XmlString =:= undefined) ->
        try
        try
            Factory = 'DocumentBuilderFactory':newInstance(),
            Builder = (erlang:get({Factory, '$class'})):newDocumentBuilder(Factory),
            Document = (erlang:get({Builder, '$class'})):parse(Builder, 'StringBufferInputStream':new(XmlString)),
            throw({'$return', Document})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
% throws Exception
create(InputStream) ->
        try
        try
            Factory = 'DocumentBuilderFactory':newInstance(),
            Builder = (erlang:get({Factory, '$class'})):newDocumentBuilder(Factory),
            Document = (erlang:get({Builder, '$class'})):parse(Builder, InputStream),
            throw({'$return', Document})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


