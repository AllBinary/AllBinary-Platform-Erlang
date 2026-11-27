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
% package org.allbinary.data.tree.dom.XslHelper
% import java.io.ByteArrayOutputStream
% import java.io.File
% import java.io.OutputStream
% import java.io.StringBufferInputStream
% import java.util.Objects
% import java.util.concurrent.Callable
% import java.util.function.Supplier
% import javax.xml.transform.Source
% import javax.xml.transform.Templates
% import javax.xml.transform.Transformer
% import javax.xml.transform.TransformerFactory
% import javax.xml.transform.TransformerFactoryConfigurationError
% import javax.xml.transform.URIResolver
% import javax.xml.transform.stream.StreamResult
% import javax.xml.transform.stream.StreamSource
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.w3c.dom.Document
% import org.allbinary.data.tree.dom.XslHelper

-module('Processor').
-allbinary_package('org.allbinary.data.tree.dom.XslHelper').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'QUIXSLT_FACTORY_PROPERTY'}, "allbinary.xslt.quixslt.factory"),
    erlang:put({?MODULE, 'GAE'}, named("GAE", "org.apache.xalan.processor.TransformerFactoryImpl")),
    erlang:put({?MODULE, 'JAXP'}, 'Processor':new("JAXP", ok % Otherwise - expression - MethodReferenceExpr
)),
    erlang:put({?MODULE, 'JDK_XSLTC'}, named("JDK_XSLTC", "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl")),
    erlang:put({?MODULE, 'SAXON'}, named("SAXON", "net.sf.saxon.TransformerFactoryImpl")),
    erlang:put({?MODULE, 'XALAN'}, named("XALAN", "org.apache.xalan.xsltc.trax.TransformerFactoryImpl")),
    erlang:put({?MODULE, 'QUIXSLT'}, 'Processor':new("QUIXSLT", ok % Otherwise - expression - MethodReferenceExpr
)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, factory, undefined),
    ok.


new(Name, Factory) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Factory),
    This.

'$init'(This, Name, Factory) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, factory}, Factory).

named(Name, FactoryClass) when (is_list(Name) orelse Name =:= undefined), (is_list(FactoryClass) orelse FactoryClass =:= undefined) ->
        'Processor':new(Name, ok % Otherwise - expression - LambdaExpr
).

loadFactory(FactoryClass) when (is_list(FactoryClass) orelse FactoryClass =:= undefined) ->
        'TransformerFactory':newInstance(FactoryClass, (fun(Target_N66846) -> (erlang:get({Target_N66846, '$class'})):getContextClassLoader(Target_N66846) end)('Thread':currentThread())).

newQuiXsltFactory() ->
        FactoryClass = (fun(Target_N66952) -> (erlang:get({Target_N66952, '$class'})):trim(Target_N66952) end)('System':getProperty(erlang:get(allbinary_java:static_key('Processor', 'QUIXSLT_FACTORY_PROPERTY')), "")),
        case (FactoryClass =:= "") of
            true ->
            erlang:error('TransformerFactoryConfigurationError':new(allbinary_java:string_concat([allbinary_java:string_concat(["QuiXSLT requires a JAXP adapter on the classpath. Set ", erlang:get(allbinary_java:static_key('Processor', 'QUIXSLT_FACTORY_PROPERTY'))]), " to its TransformerFactory class name."])));
            false -> ok
        end,
        loadFactory(FactoryClass).

newTransformerFactory(This) ->
        (fun(Target_N67139) -> (erlang:get({Target_N67139, '$class'})):get(Target_N67139) end)(erlang:get({This, factory})).

toString(This) ->
        erlang:get({This, name}).

