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
% package org.allbinary.game.media.graphics.geography.map.racetrack
% import org.allbinary.util.BasicArrayList
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterfaceFactoryInterface
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTracksPathPrinter
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
% import org.allbinary.media.graphics.geography.pathfinding.PathGenerator

-module('DynamicRaceTracksPathPrinter').
-allbinary_package('org.allbinary.game.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RaceTracksPathPrinter']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RaceTracksPathPrinter', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'RaceTracksPathPrinter':'$init'(This),
    init_fields(This).


printAllPaths(This, RaceTrackGeographicMapInterfaceFactoryInterface, PathFindingInfo, Size) when is_integer(Size) ->
        try
            lists:foreach(fun(Index) ->
                GeographicMapInterface = (erlang:get({RaceTrackGeographicMapInterfaceFactoryInterface, '$class'})):getTrackInstance(RaceTrackGeographicMapInterfaceFactoryInterface, (fun(Target_N66090) -> (erlang:get({Target_N66090, '$class'})):getAt(Target_N66090, Index) end)('SmallIntegerSingletonFactory':getInstance())),
                List = (fun(Target_N66154) -> (erlang:get({Target_N66154, '$class'})):createList(Target_N66154, GeographicMapInterface, 'RaceTrackRoadsGeographicMapCellHistoryFactory':getInstance(), PathFindingInfo, 10) end)('PathGenerator':getInstance()),
                io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat(["Track ", Index]))]),
                (erlang:get({This, '$class'})):printPaths(This, List)
            end, lists:seq(0, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66442) -> (erlang:get({Target_N66442, '$class'})):put(Target_N66442, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end;
printAllPaths(This, Argument1, Argument2, Argument3) ->
    'RaceTracksPathPrinter':printAllPaths(This, Argument1, Argument2, Argument3).

