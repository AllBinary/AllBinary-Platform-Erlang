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
% package org.allbinary.graphics.j2me.workarea.tools
% import java.util.HashMap
% import org.allbinary.log.LOGGING
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.BasicArrayList
% import org.w3c.dom.Node

-module('GraphicItemFactory').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GraphicItemFactory':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, graphicItems, undefined),
    erlang:put({This, 'DEFAULT'}, 'SelectionToolFactory':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GraphicItemFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, graphicItems}, (fun(Target_N65927) -> (erlang:get({Target_N65927, '$class'})):createHashMap(Target_N65927) end)('StdUtil':getInstance())),
        (fun(Target_N65956) -> (erlang:get({Target_N65956, '$class'})):put(Target_N65956, 'LinesGraphicItem':getStaticName(), 'LinesGraphicItemFactory':new()) end)(erlang:get({This, graphicItems})).

getInstance(This, ItemName) when (is_list(ItemName) orelse ItemName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66021', graphicsItemInterfaceFactoryInterface}, (fun(Target_N66043) -> (erlang:get({Target_N66043, '$class'})):get(Target_N66043, ItemName) end)(erlang:get({This, graphicItems}))),
        case (erlang:get({local, ?MODULE, 'N66021', graphicsItemInterfaceFactoryInterface}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66021', graphicsItemInterfaceFactoryInterface}, erlang:get({This, 'DEFAULT'}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66021', graphicsItemInterfaceFactoryInterface});
% throws Exception
getInstance(This, GraphicItemNodeList) ->
        NumberOfItems = (erlang:get({GraphicItemNodeList, '$class'})):size(GraphicItemNodeList),
        GraphicItemHashMap = (fun(Target_N66262) -> (erlang:get({Target_N66262, '$class'})):createHashMap(Target_N66262) end)('StdUtil':getInstance()),
        case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'MENUEVENT'))) of
            true ->
            ok;
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            GraphicItem = 'GraphicItemBuilder':getInstance((erlang:get({GraphicItemNodeList, '$class'})):get(GraphicItemNodeList, Index)),
            (erlang:get({GraphicItemHashMap, '$class'})):put(GraphicItemHashMap, (erlang:get({GraphicItem, '$class'})):getTreeNode(GraphicItem), GraphicItem)
        end, lists:seq(0, NumberOfItems - 1)),
        GraphicItemHashMap.


