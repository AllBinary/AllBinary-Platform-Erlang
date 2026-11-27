% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.input.form
% import org.allbinary.game.identification.GroupCommonFactory
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.layer.LayerInterfaceFactoryInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.util.ABHashtable

-module('RTSFormInput').
-allbinary_package('org.allbinary.game.input.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, groupCommonFactory}, 'GroupCommonFactory':getInstance()),
    erlang:put({This, hashtable}, (fun(Target_N66322) -> (erlang:get({Target_N66322, '$class'})):createHashtable(Target_N66322) end)('StdUtil':getInstance())),
    erlang:put({This, newUnconstructedRTSLayerInterfaceArray}, array:new(7, {default, undefined})),
    allbinary_java:init_field(This, groupInterfaceArray, undefined),
    erlang:put({This, selectedGeographicCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    allbinary_java:init_field(This, stickyItemSelected, false),
    allbinary_java:init_field(This, selectedStickyItemIndex, 0),
    erlang:put({This, selectedStickyItem}, 'ABCustomItem':getNullInstance()),
    ok.


new(GroupInterfaceArray) when (is_tuple(GroupInterfaceArray) orelse GroupInterfaceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GroupInterfaceArray),
    This.

'$init'(This, GroupInterfaceArray) when (is_tuple(GroupInterfaceArray) orelse GroupInterfaceArray =:= undefined) ->
    init_fields(This),
        Size = array:size(erlang:get({This, newUnconstructedRTSLayerInterfaceArray})),
        lists:foreach(fun(Index) ->
            erlang:put({This, newUnconstructedRTSLayerInterfaceArray}, array:set(Index, 'CollidableDestroyableDamageableLayer':getNullInstance(), erlang:get({This, newUnconstructedRTSLayerInterfaceArray})))
        end, lists:seq(0, Size - 1)),
        erlang:put({This, groupInterfaceArray}, GroupInterfaceArray),
        (fun(Target_N66840) -> (erlang:get({Target_N66840, '$class'})):put(Target_N66840, erlang:get({'DirectionFactory':getInstance(), 'NAME'}), erlang:get({'DirectionFactory':getInstance(), 'DOWN'})) end)(erlang:get({This, hashtable})),
        case (GroupInterfaceArray =/= undefined) of
            true ->
            (fun(Target_N66938) -> (erlang:get({Target_N66938, '$class'})):put(Target_N66938, erlang:get({erlang:get({This, groupCommonFactory}), 'ID'}), GroupInterfaceArray) end)(erlang:get({This, hashtable}));
            false -> ok
        end.

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        ok.

% throws Exception
processAtPoint(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Point) ->
        try
        Index = (erlang:get({This, '$class'})):getIndexAt(This, RtsPlayerLayerInterface, Point),
        case (Index < 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        ScrollSelectionForm = (erlang:get({RtsPlayerLayerInterface, '$class'})):getCurrentScrollSelectionForm(RtsPlayerLayerInterface),
        Item = (erlang:get({ScrollSelectionForm, '$class'})):get(ScrollSelectionForm, Index),
        case (Item =:= undefined) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({This, '$class'})):processGameSpecific(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, Index)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
process(This, LayerManager) ->
        (erlang:get({This, '$class'})):setAllBinaryGameLayerManager(This, LayerManager).

% throws Exception
processGameSpecific(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, Index) when is_integer(Index) ->
        ok.

% throws Exception
processSticky(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Point) ->
        try
        Index = (erlang:get({This, '$class'})):getIndexAt(This, RtsPlayerLayerInterface, Point),
        case (Index < 0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        ScrollSelectionForm = (erlang:get({RtsPlayerLayerInterface, '$class'})):getCurrentScrollSelectionForm(RtsPlayerLayerInterface),
        Item = (erlang:get({ScrollSelectionForm, '$class'})):get(ScrollSelectionForm, Index),
        case (Item =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (erlang:get({This, '$class'})):processStickyGameSpecific(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, Index),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processStickyGameSpecific(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, Index) when is_integer(Index) ->
        ok.

% throws Exception
getItemAt(This, RtsPlayerLayerInterface, Point) ->
        (fun(Target_N68350) -> (erlang:get({Target_N68350, '$class'})):putF(Target_N68350, (fun(Target_N68370) -> (erlang:get({Target_N68370, '$class'})):toString(Target_N68370) end)((fun(Target_N68377) -> (erlang:get({Target_N68377, '$class'})):append(Target_N68377, (fun(Target_N68413) -> (erlang:get({Target_N68413, '$class'})):toString(Target_N68413, Point) end)('StringUtil':getInstance())) end)((fun(Target_N68384) -> (erlang:get({Target_N68384, '$class'})):append(Target_N68384, "Point: ") end)('StringMaker':new()))), This, "getItemAt") end)(erlang:get({This, logUtil})),
        ScrollSelectionForm = (erlang:get({RtsPlayerLayerInterface, '$class'})):getCurrentScrollSelectionForm(RtsPlayerLayerInterface),
        (erlang:get({ScrollSelectionForm, '$class'})):getSelectedItem(ScrollSelectionForm, Point).

% throws Exception
getIndexAt(This, RtsPlayerLayerInterface, Point) ->
        (fun(Target_N68637) -> (erlang:get({Target_N68637, '$class'})):putF(Target_N68637, (fun(Target_N68657) -> (erlang:get({Target_N68657, '$class'})):toString(Target_N68657) end)((fun(Target_N68664) -> (erlang:get({Target_N68664, '$class'})):append(Target_N68664, (fun(Target_N68700) -> (erlang:get({Target_N68700, '$class'})):toString(Target_N68700, Point) end)('StringUtil':getInstance())) end)((fun(Target_N68671) -> (erlang:get({Target_N68671, '$class'})):append(Target_N68671, "Point: ") end)('StringMaker':new()))), This, "getItemAt") end)(erlang:get({This, logUtil})),
        ScrollSelectionForm = (erlang:get({RtsPlayerLayerInterface, '$class'})):getCurrentScrollSelectionForm(RtsPlayerLayerInterface),
        (erlang:get({ScrollSelectionForm, '$class'})):getSelectedIndexForPoint(ScrollSelectionForm, Point).

% throws Exception
getInstance(This, LayerManager, AItem, GeographicMapCellPosition) ->
        try
        Item = AItem,
        LayerInterfaceFactoryInterface = (erlang:get({Item, '$class'})):getLayerInterfaceFactoryInterface(Item),
        CellPoint = (erlang:get({GeographicMapCellPosition, '$class'})):getPoint(GeographicMapCellPosition),
        case (LayerInterfaceFactoryInterface =/= undefined) of
            true ->
            (fun(Target_N69098) -> (erlang:get({Target_N69098, '$class'})):put(Target_N69098, erlang:get(allbinary_java:static_key('AllBinaryGameLayerManager', 'ID')), LayerManager) end)(erlang:get({This, hashtable})),
            throw({'$return', (erlang:get({LayerInterfaceFactoryInterface, '$class'})):getNextInstance(LayerInterfaceFactoryInterface, (erlang:get({This, '$class'})):getHashtable(This), (erlang:get({CellPoint, '$class'})):getX(CellPoint), (erlang:get({CellPoint, '$class'})):getY(CellPoint), (erlang:get({CellPoint, '$class'})):getZ(CellPoint))});
            false -> ok
        end,
        'CollidableDestroyableDamageableLayer':getNullInstance()
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getSelectedGeographicCellPosition(This) ->
        erlang:get({This, selectedGeographicCellPosition}).

setSelectedGeographicCellPosition(This, SelectedGeographicCellPosition) ->
        (fun(Target_N69434) -> (erlang:get({Target_N69434, '$class'})):putF(Target_N69434, (fun(Target_N69454) -> (erlang:get({Target_N69454, '$class'})):toString(Target_N69454) end)((fun(Target_N69461) -> (erlang:get({Target_N69461, '$class'})):append(Target_N69461, (erlang:get({SelectedGeographicCellPosition, '$class'})):toString(SelectedGeographicCellPosition)) end)((fun(Target_N69468) -> (erlang:get({Target_N69468, '$class'})):append(Target_N69468, "Selected GeographicMapCellPosition: ") end)('StringMaker':new()))), This, "setSelectedGeographicCellPosition") end)(erlang:get({This, logUtil})),
        erlang:put({This, selectedGeographicCellPosition}, SelectedGeographicCellPosition).

isStickyItemSelected(This) ->
        erlang:get({This, stickyItemSelected}).

setStickyItemSelected(This, StickyItemSelected) when is_boolean(StickyItemSelected) ->
        erlang:put({This, stickyItemSelected}, StickyItemSelected).

getSelectedStickyItem(This) ->
        erlang:get({This, selectedStickyItem}).

setSelectedStickyItem(This, SelectedStickyItem) ->
        erlang:put({This, selectedStickyItem}, SelectedStickyItem).

getSelectedStickyItemIndex(This) ->
        erlang:get({This, selectedStickyItemIndex}).

setSelectedStickyItemIndex(This, SelectedStickyItemIndex) when is_integer(SelectedStickyItemIndex) ->
        erlang:put({This, selectedStickyItemIndex}, SelectedStickyItemIndex).

getHashtable(This) ->
        erlang:get({This, hashtable}).

