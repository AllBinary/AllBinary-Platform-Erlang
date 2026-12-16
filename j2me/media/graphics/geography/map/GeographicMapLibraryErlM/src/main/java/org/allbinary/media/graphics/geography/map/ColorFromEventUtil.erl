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
% package org.allbinary.media.graphics.geography.map
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory

-module('ColorFromEventUtil').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ColorFromEventUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'YELLOW_pColorFromEventUtil'}, erlang:get({'BasicColorFactory':getInstance(), 'YELLOW'})),
    erlang:put({This, 'COLOR_INT'}, (fun(Target_N65869) -> (erlang:get({Target_N65869, '$class'})):intValue(Target_N65869) end)(erlang:get({This, 'YELLOW_pColorFromEventUtil'}))),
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
        erlang:get(allbinary_java:static_key('ColorFromEventUtil', instance)).

getForegroundColor(This, GameCanvasInterface) ->
        erlang:put({local, ?MODULE, 'N65899', color}, erlang:get({This, 'YELLOW_pColorFromEventUtil'})),
        GeographicMapCompositeInterface = (erlang:get({GameCanvasInterface, '$class'})):getLayerManager(GameCanvasInterface),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        case (GeographicMapInterface =/= undefined) of
            true ->
            ForegroundBasicColor = (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface),
            erlang:put({local, ?MODULE, 'N65899', color}, ForegroundBasicColor);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N65899', color}).

