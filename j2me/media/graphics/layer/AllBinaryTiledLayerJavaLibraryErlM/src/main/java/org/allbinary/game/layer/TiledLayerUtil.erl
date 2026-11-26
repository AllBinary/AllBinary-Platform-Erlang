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
% package org.allbinary.game.layer

-module('TiledLayerUtil').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TiledLayerUtil':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('TiledLayerUtil', instance)).

keepOnBorderdMapX(This, TerrainTiledLayer, X, Width, MapBorderBufferWidth) when is_integer(X), is_integer(Width), is_integer(MapBorderBufferWidth) ->
        erlang:put({local, ?MODULE, 'N65692', newX}, X),
        MaxRight = (((erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer) - Width) - MapBorderBufferWidth),
        case ((X + Width) > MaxRight) of
            true ->
            erlang:put({local, ?MODULE, 'N65692', newX}, MaxRight);
            false -> ok
        end,
        case (X < MapBorderBufferWidth) of
            true ->
            erlang:put({local, ?MODULE, 'N65692', newX}, MapBorderBufferWidth);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N65692', newX}).

keepOnBorderdMapY(This, TerrainTiledLayer, Y, Height, MapBorderBufferHeight) when is_integer(Y), is_integer(Height), is_integer(MapBorderBufferHeight) ->
        erlang:put({local, ?MODULE, 'N66028', newY}, Y),
        MaxBottom = (((erlang:get({TerrainTiledLayer, '$class'})):getHeight(TerrainTiledLayer) - Height) - MapBorderBufferHeight),
        case ((Y + Height) > MaxBottom) of
            true ->
            erlang:put({local, ?MODULE, 'N66028', newY}, MaxBottom);
            false -> ok
        end,
        case (Y < MapBorderBufferHeight) of
            true ->
            erlang:put({local, ?MODULE, 'N66028', newY}, MapBorderBufferHeight);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66028', newY}).

keepOnMapX(This, TerrainTiledLayer, X, Width) when is_integer(X), is_integer(Width) ->
        erlang:put({local, ?MODULE, 'N66360', newX}, X),
        MaxRight = ((erlang:get({TerrainTiledLayer, '$class'})):getWidth(TerrainTiledLayer) - Width),
        case (X >= MaxRight) of
            true ->
            erlang:put({local, ?MODULE, 'N66360', newX}, MaxRight);
            false -> ok
        end,
        case (X < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66360', newX}, 0);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66360', newX}).

keepOnMapY(This, TerrainTiledLayer, Y, Height) when is_integer(Y), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N66645', newY}, Y),
        MaxBottom = ((erlang:get({TerrainTiledLayer, '$class'})):getHeight(TerrainTiledLayer) - Height),
        case (Y >= MaxBottom) of
            true ->
            erlang:put({local, ?MODULE, 'N66645', newY}, MaxBottom);
            false -> ok
        end,
        case (Y < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66645', newY}, 0);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66645', newY}).

