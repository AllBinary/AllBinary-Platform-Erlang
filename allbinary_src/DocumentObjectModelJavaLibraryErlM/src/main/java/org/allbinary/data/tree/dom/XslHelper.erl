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
% package org.allbinary.data.tree.dom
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
% import org.allbinary.data.tree.dom.XslHelper.Processor

-module('XslHelper').
-allbinary_package('org.allbinary.data.tree.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'XslHelper':new()),
    ok.

init_fields(This) ->
    erlang:put({This, processor}, erlang:get(allbinary_java:static_key('Processor', 'JAXP'))),
    ok.


getProcessor(This) ->
        erlang:get({This, processor}).

setProcessor(This, Processor) ->
        erlang:put({This, processor}, 'Objects':requireNonNull(Processor)).

newTransformerFactory(This) ->
        (fun(Target_N66251) -> (erlang:get({Target_N66251, '$class'})):newTransformerFactory(Target_N66251) end)(erlang:get({This, processor})).

getInstance() ->
        erlang:get(allbinary_java:static_key('XslHelper', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
translate(This, XsltStreamSource, XmlStreamSource, StreamResult) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(XsltStreamSource, 'URIResolver') andalso allbinary_java:instance_of(StreamResult, 'StreamSource')), translate__LURIResolver_2LStreamSource_2LStreamSource_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N66419} -> apply(?MODULE, AllBinaryOverload_N66419, [This, XsltStreamSource, XmlStreamSource, StreamResult]);
        false -> translate__LStreamSource_2LStreamSource_2LStreamResult_2(This, XsltStreamSource, XmlStreamSource, StreamResult)
    end
% unreachable Java overload translate(URIResolver resolver, StreamSource xsltStreamSource, StreamSource xmlStreamSource) has the same guards as an earlier clause
.

% throws Exception
translate__LStreamSource_2LStreamSource_2LStreamResult_2(This, XsltStreamSource, XmlStreamSource, StreamResult) ->
        try
        try
            TransformerFactory = (erlang:get({This, '$class'})):newTransformerFactory(This),
            Transformer = (erlang:get({TransformerFactory, '$class'})):newTransformer(TransformerFactory, XsltStreamSource),
            (erlang:get({Transformer, '$class'})):transform(Transformer, XmlStreamSource, StreamResult),
            throw({'$return', (erlang:get({StreamResult, '$class'})):getOutputStream(StreamResult)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
translate__LURIResolver_2LStreamSource_2LStreamSource_2(This, Resolver, XsltStreamSource, XmlStreamSource) ->
        try
        try
            OutputStream = 'ByteArrayOutputStream':new(),
            throw({'$return', (fun(Target_N68108) -> (erlang:get({Target_N68108, '$class'})):toString(Target_N68108) end)((erlang:get({This, '$class'})):translate(This, Resolver, XsltStreamSource, XmlStreamSource, 'StreamResult':new(OutputStream)))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
translate(This, Resolver, XsltStreamSource, XmlStreamSource, StreamResult) ->
        try
        try
            TFactory = (erlang:get({This, '$class'})):newTransformerFactory(This),
            (erlang:get({TFactory, '$class'})):setURIResolver(TFactory, Resolver),
            Transformer = (erlang:get({TFactory, '$class'})):newTransformer(TFactory, XsltStreamSource),
            (erlang:get({Transformer, '$class'})):transform(Transformer, XmlStreamSource, StreamResult),
            throw({'$return', (erlang:get({StreamResult, '$class'})):getOutputStream(StreamResult)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
translateTemplate(This, Templates, XmlStreamSource) ->
        try
        try
            OutputStream = 'ByteArrayOutputStream':new(),
            StreamResult = 'StreamResult':new(OutputStream),
            (fun(Target_N67278) -> (erlang:get({Target_N67278, '$class'})):transform(Target_N67278, XmlStreamSource, StreamResult) end)((erlang:get({Templates, '$class'})):newTransformer(Templates)),
            throw({'$return', (fun(Target_N67325) -> (erlang:get({Target_N67325, '$class'})):toString(Target_N67325) end)((erlang:get({StreamResult, '$class'})):getOutputStream(StreamResult))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
translate(This, XsltStreamSource, XmlDocument) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(XmlDocument, 'StreamSource')), translate__LStreamSource_2LStreamSource_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N67480} -> apply(?MODULE, AllBinaryOverload_N67480, [This, XsltStreamSource, XmlDocument]);
        false -> translate__LStreamSource_2LDocument_2(This, XsltStreamSource, XmlDocument)
    end
% unreachable Java overload translate(StreamSource xsltStreamSource, StreamSource xmlStreamSource) has the same guards as an earlier clause
.

% throws Exception
translate__LStreamSource_2LDocument_2(This, XsltStreamSource, XmlDocument) ->
        try
        try
            OutputStream = 'ByteArrayOutputStream':new(),
            throw({'$return', (fun(Target_N67545) -> (erlang:get({Target_N67545, '$class'})):toString(Target_N67545) end)((erlang:get({This, '$class'})):translate(This, XsltStreamSource, 'StreamSource':new('StringBufferInputStream':new('XmlDocumentHelper':toString(XmlDocument))), 'StreamResult':new(OutputStream)))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
translate__LStreamSource_2LStreamSource_2(This, XsltStreamSource, XmlStreamSource) ->
        try
        try
            OutputStream = 'ByteArrayOutputStream':new(),
            throw({'$return', (fun(Target_N67851) -> (erlang:get({Target_N67851, '$class'})):toString(Target_N67851) end)((erlang:get({This, '$class'})):translate(This, XsltStreamSource, XmlStreamSource, 'StreamResult':new(OutputStream)))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.



% throws Exception
export(This, OutputFile, XsltFilePath, XmlDocument) when (is_list(XsltFilePath) orelse XsltFilePath =:= undefined) ->
        try
            (erlang:get({OutputFile, '$class'})):createNewFile(OutputFile),
            (erlang:get({This, '$class'})):translate(This, 'StreamSource':new(XsltFilePath), 'StreamSource':new('StringBufferInputStream':new('XmlDocumentHelper':toString(XmlDocument))), 'StreamResult':new(OutputFile))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

