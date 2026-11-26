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
% package org.allbinary.game.layer.geological.resources
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface

-module('GeologicalGeographicMapCellPositionFactoryInitVisitor').
-allbinary_package('org.allbinary.game.layer.geological.resources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GeographicMapCellPositionFactoryInitVisitorInterface
-allbinary_implements(['GeographicMapCellPositionFactoryInitVisitorInterface']).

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


% throws Exception
visit(This, TiledLayer, CellPosition) ->
        GeologicalGeographicMapCellPosition = (CellPosition),
        (fun(Target_N65787) -> (erlang:get({Target_N65787, '$class'})):init(Target_N65787) end)((erlang:get({GeologicalGeographicMapCellPosition, '$class'})):getGeologicalResource(GeologicalGeographicMapCellPosition)).

