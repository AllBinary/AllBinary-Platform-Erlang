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
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.visual.transform.TransformInterface
% import org.allbinary.logic.visual.transform.data.TransformDocumentFactory
% import org.allbinary.logic.visual.transform.data.TransformDocumentInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.util.BasicArrayList
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('DirectoryDataModel').
-allbinary_package('org.allbinary.data.tree.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
% implements TransformInterface
-allbinary_implements(['DomNodeInterface', 'TransformInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, fileBasicArrayList, undefined),
    allbinary_java:init_field(This, transformDocumentInterface, undefined),
    erlang:put({This, 'NO_TYPE'}, 0),
    ok.


new(File) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, File),
    This.

'$init'(This, File) ->
    init_fields(This),
        erlang:put({This, fileBasicArrayList}, (fun(Target_N66042) -> (erlang:get({Target_N66042, '$class'})):search(Target_N66042, File) end)('Directory':getInstance())),
        erlang:put({This, transformDocumentInterface}, 'TransformDocumentFactory':getInstance()).

getTypeId(This) ->
        erlang:get({This, 'NO_TYPE'}).

% throws Exception
getTransformInfoInterface(This) ->
        undefined.

setTransformDocumentInterface(This, TransformDocumentInterface) ->
        erlang:put({This, transformDocumentInterface}, TransformDocumentInterface).

getTransformDocumentInterface(This) ->
        erlang:get({This, transformDocumentInterface}).

% throws Exception
toXmlNode(This, Document) ->
        DirNode = (erlang:get({Document, '$class'})):createElement(Document, "dir"),
        Size = (fun(Target_N66499) -> (erlang:get({Target_N66499, '$class'})):size(Target_N66499) end)(erlang:get({This, fileBasicArrayList})),
        erlang:put({local, ?MODULE, 'N66416', nextFile}, undefined),
        erlang:put({local, ?MODULE, 'N66416', fileNode}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66416', nextFile}, (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):get(Target_N66610, Index) end)(erlang:get({This, fileBasicArrayList}))),
            erlang:put({local, ?MODULE, 'N66416', fileNode}, (fun(Target_N66666) -> (erlang:get({Target_N66666, '$class'})):toXmlNode(Target_N66666, Document) end)('FileDomDataModel':new(erlang:get({local, ?MODULE, 'N66416', nextFile})))),
            (erlang:get({DirNode, '$class'})):appendChild(DirNode, erlang:get({local, ?MODULE, 'N66416', fileNode}))
        end, lists:seq(0, Size - 1)),
        DirNode.

% throws Exception
toXmlDoc(This) ->
        (fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):getDoc(Target_N66894) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This)).

% throws Exception
view(This) ->
        Node = (erlang:get({This, '$class'})):toXmlNode(This, (fun(Target_N66978) -> (erlang:get({Target_N66978, '$class'})):getDoc(Target_N66978) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This))),
        (fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):appendChild(Target_N67018, Node) end)((fun(Target_N67025) -> (erlang:get({Target_N67025, '$class'})):getBaseNode(Target_N67025) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This))),
        'XmlDocumentHelper':toString((fun(Target_N67077) -> (erlang:get({Target_N67077, '$class'})):getDoc(Target_N67077) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This))).

