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
% import javax.xml.transform.Templates
% import javax.xml.transform.Transformer
% import javax.xml.transform.TransformerFactory
% import javax.xml.transform.URIResolver
% import javax.xml.transform.stream.StreamResult
% import javax.xml.transform.stream.StreamSource
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.w3c.dom.Document

-module('XslHelper').
-allbinary_package('org.allbinary.data.tree.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'XslHelper':new()),
    ok.

init_fields(This) ->
    ok.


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
        try
        try
            TransformerFactory = 'TransformerFactory':newInstance(),
            Transformer = (erlang:get({TransformerFactory, '$class'})):newTransformer(TransformerFactory, XsltStreamSource),
            (erlang:get({Transformer, '$class'})):transform(Transformer, XmlStreamSource, StreamResult),
            throw({'$return', (erlang:get({StreamResult, '$class'})):getOutputStream(StreamResult)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload translate(URIResolver resolver, StreamSource xsltStreamSource, StreamSource xmlStreamSource) has the same guards as an earlier clause
.

% throws Exception
translate__LStreamSource_2LStreamSource_2LStreamResult_2(This, XsltStreamSource, XmlStreamSource, StreamResult) ->
        try
        try
            TransformerFactory = 'TransformerFactory':newInstance(),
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
            throw({'$return', (fun(Target_N67740) -> (erlang:get({Target_N67740, '$class'})):toString(Target_N67740) end)((erlang:get({This, '$class'})):translate(This, Resolver, XsltStreamSource, XmlStreamSource, 'StreamResult':new(OutputStream)))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
translate(This, Resolver, XsltStreamSource, XmlStreamSource, StreamResult) ->
        try
        try
            TFactory = 'TransformerFactory':newInstance(),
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
            (fun(Target_N66910) -> (erlang:get({Target_N66910, '$class'})):transform(Target_N66910, XmlStreamSource, StreamResult) end)((erlang:get({Templates, '$class'})):newTransformer(Templates)),
            throw({'$return', (fun(Target_N66957) -> (erlang:get({Target_N66957, '$class'})):toString(Target_N66957) end)((erlang:get({StreamResult, '$class'})):getOutputStream(StreamResult))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
translate(This, XsltStreamSource, XmlDocument) ->
        try
        try
            OutputStream = 'ByteArrayOutputStream':new(),
            throw({'$return', (fun(Target_N67177) -> (erlang:get({Target_N67177, '$class'})):toString(Target_N67177) end)((erlang:get({This, '$class'})):translate(This, XsltStreamSource, 'StreamSource':new('StringBufferInputStream':new('XmlDocumentHelper':toString(XmlDocument))), 'StreamResult':new(OutputStream)))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload translate(StreamSource xsltStreamSource, StreamSource xmlStreamSource) has the same guards as an earlier clause
.

% throws Exception
translate__LStreamSource_2LDocument_2(This, XsltStreamSource, XmlDocument) ->
        try
        try
            OutputStream = 'ByteArrayOutputStream':new(),
            throw({'$return', (fun(Target_N67177) -> (erlang:get({Target_N67177, '$class'})):toString(Target_N67177) end)((erlang:get({This, '$class'})):translate(This, XsltStreamSource, 'StreamSource':new('StringBufferInputStream':new('XmlDocumentHelper':toString(XmlDocument))), 'StreamResult':new(OutputStream)))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
translate__LStreamSource_2LStreamSource_2(This, XsltStreamSource, XmlStreamSource) ->
        try
        try
            OutputStream = 'ByteArrayOutputStream':new(),
            throw({'$return', (fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):toString(Target_N67483) end)((erlang:get({This, '$class'})):translate(This, XsltStreamSource, XmlStreamSource, 'StreamResult':new(OutputStream)))})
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

