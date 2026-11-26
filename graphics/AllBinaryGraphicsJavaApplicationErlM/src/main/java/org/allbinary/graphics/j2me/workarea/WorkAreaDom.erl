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
% package org.allbinary.graphics.j2me.workarea
% import org.allbinary.dom.DomHelper
% import org.allbinary.util.BasicArrayList
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('WorkAreaDom').
-allbinary_package('org.allbinary.graphics.j2me.workarea').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'WORKAREA'}, "workArea"),
    erlang:put({?MODULE, 'NAME'}, "name"),
    erlang:put({?MODULE, 'FRAMES'}, "frames"),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, canvasNodeList, undefined),
    ok.


new(Document) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Document),
    This.

'$init'(This, Document) ->
    init_fields(This),
        WorkAreaNodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get(allbinary_java:static_key(?MODULE, 'WORKAREA'))),
        case (WorkAreaNodeList =/= undefined) of
            true ->
            NumberOfworkAreas = (erlang:get({WorkAreaNodeList, '$class'})):getLength(WorkAreaNodeList),
            case (NumberOfworkAreas =:= 1) of
                true ->
                NumberOfNodes = (erlang:get({WorkAreaNodeList, '$class'})):getLength(WorkAreaNodeList),
                NameNode = (fun(Target_N66175) -> (erlang:get({Target_N66175, '$class'})):searchNodeList(Target_N66175, erlang:get(allbinary_java:static_key(?MODULE, 'NAME')), (fun(Target_N66211) -> (erlang:get({Target_N66211, '$class'})):getChildNodes(Target_N66211) end)((erlang:get({WorkAreaNodeList, '$class'})):item(WorkAreaNodeList, 0))) end)('DomHelper':getInstance()),
                NameTextNode = (erlang:get({NameNode, '$class'})):getFirstChild(NameNode),
                erlang:put({This, name}, (erlang:get({NameTextNode, '$class'})):getNodeValue(NameTextNode));
                false ->
                erlang:error({'Exception', allbinary_java:string_concat(["Wrong Number of WorkAreas: ", NumberOfworkAreas])})
            end,
            erlang:put({This, canvasNodeList}, (fun(Target_N66364) -> (erlang:get({Target_N66364, '$class'})):getChildrenWithoutTextNodes(Target_N66364, erlang:get(allbinary_java:static_key('WorkAreaDom', 'FRAMES')), (fun(Target_N66405) -> (erlang:get({Target_N66405, '$class'})):getChildNodes(Target_N66405) end)((erlang:get({WorkAreaNodeList, '$class'})):item(WorkAreaNodeList, 0))) end)('DomHelper':getInstance()));
            false ->
            erlang:error({'Exception', "workArea Node Not Found"})
        end.

getName(This) ->
        erlang:get({This, name}).

getCanvasNodes(This) ->
        erlang:get({This, canvasNodeList}).

