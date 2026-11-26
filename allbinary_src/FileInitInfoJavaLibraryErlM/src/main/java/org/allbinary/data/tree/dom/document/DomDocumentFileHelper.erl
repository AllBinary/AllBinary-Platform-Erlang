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
% import javax.xml.transform.Transformer
% import javax.xml.transform.TransformerFactory
% import javax.xml.transform.dom.DOMSource
% import javax.xml.transform.stream.StreamResult
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.AbFileInputStream
% import org.allbinary.logic.io.DataOutputStreamFactory
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.w3c.dom.Document

-module('DomDocumentFileHelper').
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

% throws Exception
createDocument(XmlFile) ->
        try
        try
            throw({'$return', 'DomDocumentHelper':create('AbFileInputStream':createFromAbFile(XmlFile))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
save(File, Document) ->
        erlang:put({local, ?MODULE, 'N66082', dataOutputStream}, undefined),
        try
            CopyTransformerFactory = 'TransformerFactory':newInstance(),
            CopyTransformer = (erlang:get({CopyTransformerFactory, '$class'})):newTransformer(CopyTransformerFactory),
            DomSource = 'DOMSource':new(Document),
            case (erlang:get({File, '$class'})):isFile(File) of
                true ->
                (erlang:get({File, '$class'})):delete(File);
                false -> ok
            end,
            (erlang:get({File, '$class'})):createNewFile(File),
            erlang:put({local, ?MODULE, 'N66082', dataOutputStream}, (fun(Target_N66392) -> (erlang:get({Target_N66392, '$class'})):getInstanceForAbFile(Target_N66392, File) end)('DataOutputStreamFactory':getInstance())),
            StreamResult = 'StreamResult':new(erlang:get({local, ?MODULE, 'N66082', dataOutputStream})),
            (erlang:get({CopyTransformer, '$class'})):transform(CopyTransformer, DomSource, StreamResult),
            (fun(Target_N66525) -> (erlang:get({Target_N66525, '$class'})):flush(Target_N66525) end)(erlang:get({local, ?MODULE, 'N66082', dataOutputStream}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        after
            (fun(Target_N66131) -> (erlang:get({Target_N66131, '$class'})):close(Target_N66131, erlang:get({local, ?MODULE, 'N66082', dataOutputStream})) end)('StreamUtil':getInstance())
        end.

