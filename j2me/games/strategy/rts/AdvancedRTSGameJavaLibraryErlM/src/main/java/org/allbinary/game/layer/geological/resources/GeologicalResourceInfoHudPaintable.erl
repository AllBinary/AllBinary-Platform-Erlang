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
% import javax.microedition.lcdui.Font
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.waypoint.WaypointInfoHudPaintable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.graphics.draw.KeyValueDrawCharArray

-module('GeologicalResourceInfoHudPaintable').
-allbinary_package('org.allbinary.game.layer.geological.resources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['WaypointInfoHudPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointInfoHudPaintable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'RESOURCES'}, "Resources: "),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, keyvalueDrawString, undefined),
    erlang:put({This, fontHeight}, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'WaypointInfoHudPaintable':'$init'(This),
    init_fields(This),
        erlang:put({This, keyvalueDrawString}, 'KeyValueDrawCharArray':new(erlang:get(allbinary_java:static_key('GeologicalResourceInfoHudPaintable', 'RESOURCES')), erlang:get({This, textX}))).

updateMeasurement(This, Graphics) ->
        'WaypointInfoHudPaintable':updateMeasurement(This, Graphics),
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, fontHeight}, ((2 * (erlang:get({Font, '$class'})):getHeight(Font)))).

updateSelectionInfo(This) ->
        'WaypointInfoHudPaintable':updateSelectionInfo(This),
        RtsLayer = erlang:get({This, rtsLayerP}),
        List = (fun(Target_N66258) -> (erlang:get({Target_N66258, '$class'})):getOccupyingGeographicMapCellPositionList(Target_N66258) end)(erlang:get({RtsLayer, geographicMapCellPositionAreaBase})),
        erlang:put({local, ?MODULE, 'N66160', total}, 0),
        erlang:put({local, ?MODULE, 'N66160', index}, (erlang:get({List, '$class'})):size(List)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66160', index}, erlang:get({local, ?MODULE, 'N66160', index}) - 1), erlang:get({local, ?MODULE, 'N66160', index}) end >= 0) of true ->
            GeographicMapCellPosition = (erlang:get({List, '$class'})):get(List, erlang:get({local, ?MODULE, 'N66160', index})),
            erlang:put({local, ?MODULE, 'N66160', total}, (erlang:get({local, ?MODULE, 'N66160', total}) + (fun(Target_N66414) -> (erlang:get({Target_N66414, '$class'})):getTotal(Target_N66414) end)((erlang:get({GeographicMapCellPosition, '$class'})):getGeologicalResource(GeographicMapCellPosition)))),
            Loop();
        false -> ok end end)(),
        (fun(Target_N66506) -> (erlang:get({Target_N66506, '$class'})):update(Target_N66506, (fun(Target_N66526) -> (erlang:get({Target_N66526, '$class'})):getCharArray(Target_N66526, erlang:get({local, ?MODULE, 'N66160', total})) end)((erlang:get({This, '$class'})):getPrimitiveLongUtil(This)), (fun(Target_N66556) -> (erlang:get({Target_N66556, '$class'})):getCurrentTotalDigits(Target_N66556) end)((erlang:get({This, '$class'})):getPrimitiveLongUtil(This))) end)(erlang:get({This, keyvalueDrawString})).

paint(This, Graphics) ->
        'WaypointInfoHudPaintable':paint(This, Graphics),
        (fun(Target_N66643) -> (erlang:get({Target_N66643, '$class'})):paint(Target_N66643, Graphics, ((erlang:get({This, y}) + erlang:get({This, fontHeight})))) end)(erlang:get({This, keyvalueDrawString})).

