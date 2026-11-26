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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('AdvancedPlayerOwnedRTSLayers').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlayerOwnedRTSLayers']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlayerOwnedRTSLayers', Function, Arguments).

init_fields(This) ->
    erlang:put({This, unitsList}, 'BasicArrayListD':new()),
    erlang:put({This, waypointsList}, 'BasicArrayListD':new()),
    erlang:put({This, buildingList}, 'BasicArrayListD':new()),
    erlang:put({This, baseList}, 'BasicArrayListD':new()),
    erlang:put({This, garrisonList}, 'BasicArrayListD':new()),
    erlang:put({This, houseList}, 'BasicArrayListD':new()),
    erlang:put({This, labList}, 'BasicArrayListD':new()),
    erlang:put({This, factoryList}, 'BasicArrayListD':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'PlayerOwnedRTSLayers':'$init'(This),
    init_fields(This).


addUnit(This, RtsLayer) ->
        (fun(Target_N66057) -> (erlang:get({Target_N66057, '$class'})):add(Target_N66057, RtsLayer) end)(erlang:get({This, unitsList})),
        (fun(Target_N66091) -> (erlang:get({Target_N66091, '$class'})):add(Target_N66091, RtsLayer) end)(erlang:get({This, rtsLayerList})).

addWaypoint(This, RtsLayer) ->
        (fun(Target_N66170) -> (erlang:get({Target_N66170, '$class'})):add(Target_N66170, RtsLayer) end)(erlang:get({This, waypointsList})),
        (fun(Target_N66204) -> (erlang:get({Target_N66204, '$class'})):add(Target_N66204, RtsLayer) end)(erlang:get({This, rtsLayerList})).

addBase(This, RtsLayer) ->
        (fun(Target_N66283) -> (erlang:get({Target_N66283, '$class'})):add(Target_N66283, RtsLayer) end)(erlang:get({This, baseList})),
        (fun(Target_N66317) -> (erlang:get({Target_N66317, '$class'})):add(Target_N66317, RtsLayer) end)(erlang:get({This, buildingList})),
        (fun(Target_N66351) -> (erlang:get({Target_N66351, '$class'})):add(Target_N66351, RtsLayer) end)(erlang:get({This, rtsLayerList})).

addGarrison(This, RtsLayer) ->
        (fun(Target_N66430) -> (erlang:get({Target_N66430, '$class'})):add(Target_N66430, RtsLayer) end)(erlang:get({This, garrisonList})),
        (fun(Target_N66464) -> (erlang:get({Target_N66464, '$class'})):add(Target_N66464, RtsLayer) end)(erlang:get({This, buildingList})),
        (fun(Target_N66498) -> (erlang:get({Target_N66498, '$class'})):add(Target_N66498, RtsLayer) end)(erlang:get({This, rtsLayerList})).

addHouse(This, RtsLayer) ->
        (fun(Target_N66577) -> (erlang:get({Target_N66577, '$class'})):add(Target_N66577, RtsLayer) end)(erlang:get({This, houseList})),
        (fun(Target_N66611) -> (erlang:get({Target_N66611, '$class'})):add(Target_N66611, RtsLayer) end)(erlang:get({This, buildingList})),
        (fun(Target_N66645) -> (erlang:get({Target_N66645, '$class'})):add(Target_N66645, RtsLayer) end)(erlang:get({This, rtsLayerList})).

addLab(This, RtsLayer) ->
        (fun(Target_N66724) -> (erlang:get({Target_N66724, '$class'})):add(Target_N66724, RtsLayer) end)(erlang:get({This, labList})),
        (fun(Target_N66758) -> (erlang:get({Target_N66758, '$class'})):add(Target_N66758, RtsLayer) end)(erlang:get({This, buildingList})),
        (fun(Target_N66792) -> (erlang:get({Target_N66792, '$class'})):add(Target_N66792, RtsLayer) end)(erlang:get({This, rtsLayerList})).

addFactory(This, RtsLayer) ->
        (fun(Target_N66871) -> (erlang:get({Target_N66871, '$class'})):add(Target_N66871, RtsLayer) end)(erlang:get({This, factoryList})),
        (fun(Target_N66905) -> (erlang:get({Target_N66905, '$class'})):add(Target_N66905, RtsLayer) end)(erlang:get({This, buildingList})),
        (fun(Target_N66939) -> (erlang:get({Target_N66939, '$class'})):add(Target_N66939, RtsLayer) end)(erlang:get({This, rtsLayerList})).

removeUnit(This, GameLayer) ->
        (fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):remove(Target_N67018, GameLayer) end)(erlang:get({This, unitsList})),
        (fun(Target_N67052) -> (erlang:get({Target_N67052, '$class'})):remove(Target_N67052, GameLayer) end)(erlang:get({This, rtsLayerList})).

removeWaypoint(This, GameLayer) ->
        (fun(Target_N67131) -> (erlang:get({Target_N67131, '$class'})):remove(Target_N67131, GameLayer) end)(erlang:get({This, waypointsList})),
        (fun(Target_N67165) -> (erlang:get({Target_N67165, '$class'})):remove(Target_N67165, GameLayer) end)(erlang:get({This, rtsLayerList})).

getUnitsList(This) ->
        erlang:get({This, unitsList}).

getWaypointsList(This) ->
        erlang:get({This, waypointsList}).

getBaseList(This) ->
        erlang:get({This, baseList}).

getGarrisonList(This) ->
        erlang:get({This, garrisonList}).

getHouseList(This) ->
        erlang:get({This, houseList}).

getLabList(This) ->
        erlang:get({This, labList}).

getFactoryList(This) ->
        erlang:get({This, factoryList}).

getTotalBuildings(This) ->
        (((((fun(Target_N67603) -> (erlang:get({Target_N67603, '$class'})):size(Target_N67603) end)(erlang:get({This, baseList})) + (fun(Target_N67622) -> (erlang:get({Target_N67622, '$class'})):size(Target_N67622) end)(erlang:get({This, garrisonList}))) + (fun(Target_N67642) -> (erlang:get({Target_N67642, '$class'})):size(Target_N67642) end)(erlang:get({This, houseList}))) + (fun(Target_N67662) -> (erlang:get({Target_N67662, '$class'})):size(Target_N67662) end)(erlang:get({This, labList}))) + (fun(Target_N67682) -> (erlang:get({Target_N67682, '$class'})):size(Target_N67682) end)(erlang:get({This, factoryList}))).

removeBuilding(This, LayerInterface) ->
        (fun(Target_N67732) -> (erlang:get({Target_N67732, '$class'})):add(Target_N67732, LayerInterface) end)(erlang:get({This, buildingList})),
        case (fun(Target_N67766) -> (erlang:get({Target_N67766, '$class'})):remove(Target_N67766, LayerInterface) end)((erlang:get({This, '$class'})):getBaseList(This)) of
            true ->
            (fun(Target_N68104) -> (erlang:get({Target_N68104, '$class'})):remove(Target_N68104, LayerInterface) end)(erlang:get({This, rtsLayerList}));
            false ->
            case (fun(Target_N67799) -> (erlang:get({Target_N67799, '$class'})):remove(Target_N67799, LayerInterface) end)((erlang:get({This, '$class'})):getFactoryList(This)) of
            true ->
            (fun(Target_N68062) -> (erlang:get({Target_N68062, '$class'})):remove(Target_N68062, LayerInterface) end)(erlang:get({This, rtsLayerList}));
            false ->
            case (fun(Target_N67832) -> (erlang:get({Target_N67832, '$class'})):remove(Target_N67832, LayerInterface) end)((erlang:get({This, '$class'})):getGarrisonList(This)) of
            true ->
            (fun(Target_N68020) -> (erlang:get({Target_N68020, '$class'})):remove(Target_N68020, LayerInterface) end)(erlang:get({This, rtsLayerList}));
            false ->
            case (fun(Target_N67865) -> (erlang:get({Target_N67865, '$class'})):remove(Target_N67865, LayerInterface) end)((erlang:get({This, '$class'})):getLabList(This)) of
            true ->
            (fun(Target_N67978) -> (erlang:get({Target_N67978, '$class'})):remove(Target_N67978, LayerInterface) end)(erlang:get({This, rtsLayerList}));
            false ->
            case (fun(Target_N67898) -> (erlang:get({Target_N67898, '$class'})):remove(Target_N67898, LayerInterface) end)((erlang:get({This, '$class'})):getHouseList(This)) of
            true ->
            (fun(Target_N67936) -> (erlang:get({Target_N67936, '$class'})):remove(Target_N67936, LayerInterface) end)(erlang:get({This, rtsLayerList}));
            false -> ok
        end
        end
        end
        end
        end.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'PlayerOwnedRTSLayers':toString(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Bases: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N68314) -> (erlang:get({Target_N68314, '$class'})):size(Target_N68314) end)((erlang:get({This, '$class'})):getBaseList(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Factory: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N68383) -> (erlang:get({Target_N68383, '$class'})):size(Target_N68383) end)((erlang:get({This, '$class'})):getFactoryList(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Garrison: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N68452) -> (erlang:get({Target_N68452, '$class'})):size(Target_N68452) end)((erlang:get({This, '$class'})):getGarrisonList(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Labs: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N68521) -> (erlang:get({Target_N68521, '$class'})):size(Target_N68521) end)((erlang:get({This, '$class'})):getLabList(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Houses: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N68590) -> (erlang:get({Target_N68590, '$class'})):size(Target_N68590) end)((erlang:get({This, '$class'})):getHouseList(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Waypoints: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N68659) -> (erlang:get({Target_N68659, '$class'})):size(Target_N68659) end)((erlang:get({This, '$class'})):getWaypointsList(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Units: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N68728) -> (erlang:get({Target_N68728, '$class'})):size(Target_N68728) end)((erlang:get({This, '$class'})):getUnitsList(This))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getBuildingList(This) ->
        erlang:get({This, buildingList}).

