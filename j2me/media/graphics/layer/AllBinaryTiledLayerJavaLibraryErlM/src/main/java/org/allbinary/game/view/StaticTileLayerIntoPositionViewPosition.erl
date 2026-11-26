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
% package org.allbinary.game.view
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.Layer
% import org.allbinary.layer.NullLayer
% import org.allbinary.view.ViewPosition

-module('StaticTileLayerIntoPositionViewPosition').
-allbinary_package('org.allbinary.game.view').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ViewPosition']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ViewPosition', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, tiledLayer}, 'NullLayer':getInstance()),
    erlang:put({?MODULE, layer}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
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
        'ViewPosition':'$init'(This, 0, 0, 0),
        init_fields(This).

getX(This) ->
        ('ViewPosition':getX(This) - (fun(Target_N65900) -> (erlang:get({Target_N65900, '$class'})):getXP(Target_N65900) end)(erlang:get(allbinary_java:static_key('StaticTileLayerIntoPositionViewPosition', tiledLayer)))).

getY(This) ->
        ('ViewPosition':getY(This) - (fun(Target_N65981) -> (erlang:get({Target_N65981, '$class'})):getYP(Target_N65981) end)(erlang:get(allbinary_java:static_key('StaticTileLayerIntoPositionViewPosition', tiledLayer)))).

getZ(This) ->
        ('ViewPosition':getZ(This) - (fun(Target_N66062) -> (erlang:get({Target_N66062, '$class'})):getZP(Target_N66062) end)(erlang:get(allbinary_java:static_key('StaticTileLayerIntoPositionViewPosition', tiledLayer)))).

setTiledLayer(TiledLayer) ->
        erlang:put(allbinary_java:static_key('StaticTileLayerIntoPositionViewPosition', tiledLayer), TiledLayer).

