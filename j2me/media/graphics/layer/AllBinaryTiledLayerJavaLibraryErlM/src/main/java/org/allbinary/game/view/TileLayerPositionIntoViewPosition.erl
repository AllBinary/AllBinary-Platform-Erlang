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
% import org.allbinary.layer.Layer
% import org.allbinary.layer.NullLayer
% import org.allbinary.view.ViewPosition

-module('TileLayerPositionIntoViewPosition').
-allbinary_package('org.allbinary.game.view').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ViewPosition']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ViewPosition', Function, Arguments).

init_fields(This) ->
    erlang:put({This, tiledLayer}, 'NullLayer':getInstance()),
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
        ('ViewPosition':getX(This) - (fun(Target_N65821) -> (erlang:get({Target_N65821, '$class'})):getXP(Target_N65821) end)(erlang:get({This, tiledLayer}))).

getY(This) ->
        ('ViewPosition':getY(This) - (fun(Target_N65897) -> (erlang:get({Target_N65897, '$class'})):getYP(Target_N65897) end)(erlang:get({This, tiledLayer}))).

getZ(This) ->
        ('ViewPosition':getZ(This) - (fun(Target_N65973) -> (erlang:get({Target_N65973, '$class'})):getZP(Target_N65973) end)(erlang:get({This, tiledLayer}))).

setTiledLayer(This, TiledLayer) ->
        erlang:put({This, tiledLayer}, TiledLayer).

