% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.string.CommonStrings
% import org.allbinary.game.identification.JGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.string.CommonLabels

-module('CompositeRTSFormInput').
-allbinary_package('org.allbinary.game.input.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RTSFormInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSFormInput', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, rtsFormInputArray, undefined),
    allbinary_java:init_field(This, itemIndex, undefined),
    allbinary_java:init_field(This, isPrimaryWaypointCreator, false),
    ok.


new(GroupInterface, IsPrimaryWaypointCreator, ItemIndex) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), is_boolean(IsPrimaryWaypointCreator), (is_tuple(ItemIndex) orelse ItemIndex =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, GroupInterface, IsPrimaryWaypointCreator, ItemIndex),
    This.

'$init'(This, GroupInterface, IsPrimaryWaypointCreator, ItemIndex) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), is_boolean(IsPrimaryWaypointCreator), (is_tuple(ItemIndex) orelse ItemIndex =:= undefined) ->
        'RTSFormInput':'$init'(This, GroupInterface),
        init_fields(This),
        put({This, itemIndex}, ItemIndex),
        put({This, isPrimaryWaypointCreator}, IsPrimaryWaypointCreator),
        put({This, rtsFormInputArray}, array:new(2, {default, undefined})),
        put({This, rtsFormInputArray}, array:set(0, 'WaypointRTSFormInput':new(get({This, groupInterfaceArray}), IsPrimaryWaypointCreator), get({This, rtsFormInputArray}))),
        put({This, rtsFormInputArray}, array:set(1, 'UnitRTSFormInput':new(get({This, groupInterfaceArray})), get({This, rtsFormInputArray}))).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        'RTSFormInput':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager),
        GeographicMapCompositeInterface = AllBinaryGameLayerManager,
        GeographicMapInterface = array:get(0, (get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        Size = array:size(get({This, rtsFormInputArray})),
        lists:foreach(fun(Index) ->
            (fun(Target_N66615) -> (get({Target_N66615, '$class'})):setAllBinaryGameLayerManager(Target_N66615, AllBinaryGameLayerManager) end)(array:get(Index, get({This, rtsFormInputArray})))
        end, lists:seq(0, Size - 1)).

% throws Exception
processAtPoint(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Point) ->
        ScrollSelectionForm = (get({RtsPlayerLayerInterface, '$class'})):getCurrentScrollSelectionForm(RtsPlayerLayerInterface),
        Index = (get({ScrollSelectionForm, '$class'})):getSelectedIndexForPoint(ScrollSelectionForm, Point),
        case ((get({This, '$class'})):isStickyItemSelected(This) andalso (AssociatedRtsLayer =:= 'CollidableDestroyableDamageableLayer':getNullInstance())) of
            true ->
            case ((get({This, '$class'})):getSelectedStickyItemIndex(This) =< array:get(0, get({This, itemIndex}))) of
                true ->
                (fun(Target_N67099) -> (get({Target_N67099, '$class'})):processAtPoint(Target_N67099, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Point) end)(array:get(0, get({This, rtsFormInputArray})));
                false -> ok
            end;
            false ->
            case (Index > array:get(0, get({This, itemIndex}))) of
            true ->
            (fun(Target_N66982) -> (get({Target_N66982, '$class'})):processAtPoint(Target_N66982, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Point) end)(array:get(1, get({This, rtsFormInputArray})));
            false -> ok
        end
        end.

% throws Exception
processGameSpecific(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, Index) when is_integer(Index) ->
        CommonStrings = 'CommonStrings':getInstance(),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([(get({'CommonLabels':getInstance(), 'INDEX_LABEL'}) + Index), " > "]), array:get(0, get({This, itemIndex}))]), This, get({CommonStrings, 'PROCESS'})),
        case ((get({This, '$class'})):isStickyItemSelected(This) andalso (AssociatedRtsLayer =:= 'CollidableDestroyableDamageableLayer':getNullInstance())) of
            true ->
            case ((get({This, '$class'})):getSelectedStickyItemIndex(This) =< array:get(0, get({This, itemIndex}))) of
                true ->
                (fun(Target_N67682) -> (get({Target_N67682, '$class'})):processGameSpecific(Target_N67682, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, Index) end)(array:get(0, get({This, rtsFormInputArray})));
                false -> ok
            end;
            false ->
            case (Index > array:get(0, get({This, itemIndex}))) of
            true ->
            (fun(Target_N67557) -> (get({Target_N67557, '$class'})):processGameSpecific(Target_N67557, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, Index) end)(array:get(1, get({This, rtsFormInputArray})));
            false -> ok
        end
        end;
processGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RTSFormInput':processGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
processSticky(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Point) ->
        (fun(Target_N67904) -> (get({Target_N67904, '$class'})):processSticky(Target_N67904, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Point) end)(array:get(0, get({This, rtsFormInputArray}))).

% throws Exception
processStickyGameSpecific(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, Index) when is_integer(Index) ->
        (fun(Target_N68096) -> (get({Target_N68096, '$class'})):processStickyGameSpecific(Target_N68096, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, Index) end)(array:get(0, get({This, rtsFormInputArray})));
processStickyGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RTSFormInput':processStickyGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5).

getSelectedStickyItemIndex(This) ->
        (fun(Target_N68308) -> (get({Target_N68308, '$class'})):getSelectedStickyItemIndex(Target_N68308) end)(array:get(0, get({This, rtsFormInputArray}))).

isStickyItemSelected(This) ->
        (fun(Target_N68376) -> (get({Target_N68376, '$class'})):isStickyItemSelected(Target_N68376) end)(array:get(0, get({This, rtsFormInputArray}))).

setStickyItemSelected(This, StickyItemSelected) when is_boolean(StickyItemSelected) ->
        (fun(Target_N68448) -> (get({Target_N68448, '$class'})):setStickyItemSelected(Target_N68448, StickyItemSelected) end)(array:get(0, get({This, rtsFormInputArray})));
setStickyItemSelected(This, Argument1) ->
    'RTSFormInput':setStickyItemSelected(This, Argument1).

getSelectedStickyItem(This) ->
        (fun(Target_N68546) -> (get({Target_N68546, '$class'})):getSelectedStickyItem(Target_N68546) end)(array:get(0, get({This, rtsFormInputArray}))).

setSelectedStickyItem(This, SelectedStickyItem) ->
        (fun(Target_N68622) -> (get({Target_N68622, '$class'})):setSelectedStickyItem(Target_N68622, SelectedStickyItem) end)(array:get(0, get({This, rtsFormInputArray}))).

