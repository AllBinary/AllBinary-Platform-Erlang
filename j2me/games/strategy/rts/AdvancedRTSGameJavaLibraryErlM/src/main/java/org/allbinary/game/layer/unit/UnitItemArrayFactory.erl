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
% package org.allbinary.game.layer.unit
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.MidpImageItem
% import org.allbinary.game.layer.RTSGameStrings
% import org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem
% import org.allbinary.game.layer.item.RTSLayerTextAnimation
% import org.allbinary.game.layer.resources.BasicGameResources
% import org.allbinary.game.layer.waypoint.FlagGameResources
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.image.GameFeatureImageCacheFactory
% import org.allbinary.string.CommonSeps
% import org.allbinary.animation.Animation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.form.item.CustomItemUtil
% import org.allbinary.graphics.form.item.ItemArraySingletonFactoryInterface
% import org.allbinary.image.ImageCache
% import org.allbinary.layer.LayerInterfaceFactoryInterface

-module('UnitItemArrayFactory').
-allbinary_package('org.allbinary.game.layer.unit').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ItemArraySingletonFactoryInterface
-allbinary_implements(['ItemArraySingletonFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, 'ITEMS'}, erlang:get({'CustomItemUtil':getInstance(), 'CUSTOM_ITEM_ARRAY'})),
    ok.

init_fields(This) ->
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})),
    allbinary_java:init_field(This, resources, undefined),
    ok.


new(Resources) when (is_tuple(Resources) orelse Resources =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Resources),
    This.

'$init'(This, Resources) when (is_tuple(Resources) orelse Resources =:= undefined) ->
    init_fields(This),
        erlang:put({This, resources}, Resources).

% throws Exception
createFlagItem(This, FlagResources, LayerInterfaceFactoryInterface) ->
        erlang:put({local, ?MODULE, 'N66400', name}, erlang:get({FlagResources, 'NAME'})),
        Index = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66400', name}), erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
        case (Index >= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66400', name}, string:slice(erlang:get({local, ?MODULE, 'N66400', name}), Index));
            false -> ok
        end,
        (erlang:get({This, '$class'})):createNamedFlagItem(This, FlagResources, erlang:get({local, ?MODULE, 'N66400', name}), LayerInterfaceFactoryInterface).

% throws Exception
createNamedFlagItem(This, FlagResources, Name, LayerInterfaceFactoryInterface) when (is_list(Name) orelse Name =:= undefined) ->
        IMAGE_CACHE = 'GameFeatureImageCacheFactory':getInstance(),
        Image = (erlang:get({IMAGE_CACHE, '$class'})):getWithKey(IMAGE_CACHE, erlang:get({FlagResources, 'RESOURCE_ICON'})),
        Item = 'LayerInterfaceFactoryImageItem':new(Name, Image, erlang:get(allbinary_java:static_key('MidpImageItem', 'LAYOUT_DEFAULT')), erlang:get({FlagResources, 'NAME'}), erlang:get({This, basicColor}), array:from_list(['RTSLayerTextAnimation':new(erlang:get({'RTSGameStrings':getInstance(), 'DRAGGABLE'}), Image)]), LayerInterfaceFactoryInterface),
        Item.

% throws Exception
getItems(This) ->
        erlang:get(allbinary_java:static_key('UnitItemArrayFactory', 'ITEMS')).

getResources(This) ->
        erlang:get({This, resources}).

indexOf(This, BasicGameResources) ->
        try
        lists:foreach(fun(Index) ->
            case (array:get(Index, erlang:get({This, resources})) =:= BasicGameResources) of
                true ->
                throw({'$return', Index});
                false -> ok
            end
        end, lists:seq((array:size(erlang:get({This, resources})) - 1), 0, -1)),
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

