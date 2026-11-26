% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker

-module('RTSLayer2SelectedLogHelper').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RTSLayer2LogHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSLayer2LogHelper', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'RTSLayer2SelectedLogHelper':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'TRACK_TO_FIRE_OR_MOVE'}, "trackTo:fireOrMove"),
    erlang:put({This, 'BUILDING_CHASE'}, "buildingChase"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'RTSLayer2LogHelper':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('RTSLayer2SelectedLogHelper', instanceC)).

steeringUp(This, PathFindingLayerInterface) ->
        (fun(Target_N65908) -> (erlang:get({Target_N65908, '$class'})):putF(Target_N65908, (fun(Target_N65928) -> (erlang:get({Target_N65928, '$class'})):toString(Target_N65928) end)((fun(Target_N65935) -> (erlang:get({Target_N65935, '$class'})):append(Target_N65935, " steering - Up") end)((fun(Target_N65942) -> (erlang:get({Target_N65942, '$class'})):append(Target_N65942, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACK_TO_FIRE_OR_MOVE'})) end)(erlang:get({This, logUtil})).

steeringFireOrStop(This, PathFindingLayerInterface) ->
        (fun(Target_N66073) -> (erlang:get({Target_N66073, '$class'})):putF(Target_N66073, (fun(Target_N66093) -> (erlang:get({Target_N66093, '$class'})):toString(Target_N66093) end)((fun(Target_N66100) -> (erlang:get({Target_N66100, '$class'})):append(Target_N66100, " steering - Fire/All Stop") end)((fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):append(Target_N66107, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new()))), This, erlang:get({This, 'TRACK_TO_FIRE_OR_MOVE'})) end)(erlang:get({This, logUtil})).

buildingAbove(This, PathFindingLayerInterface) ->
        (fun(Target_N66238) -> (erlang:get({Target_N66238, '$class'})):putF(Target_N66238, (fun(Target_N66258) -> (erlang:get({Target_N66258, '$class'})):toString(Target_N66258) end)((fun(Target_N66265) -> (erlang:get({Target_N66265, '$class'})):append(Target_N66265, " Building Above") end)((fun(Target_N66272) -> (erlang:get({Target_N66272, '$class'})):append(Target_N66272, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new()))), This, erlang:get({This, 'BUILDING_CHASE'})) end)(erlang:get({This, logUtil})).

buildingChaseLeft(This, PathFindingLayerInterface, Angle) when is_integer(Angle) ->
        (fun(Target_N66403) -> (erlang:get({Target_N66403, '$class'})):putF(Target_N66403, (fun(Target_N66423) -> (erlang:get({Target_N66423, '$class'})):toString(Target_N66423) end)((fun(Target_N66430) -> (erlang:get({Target_N66430, '$class'})):appendint(Target_N66430, Angle) end)((fun(Target_N66437) -> (erlang:get({Target_N66437, '$class'})):append(Target_N66437, " steering - Going Left: ") end)((fun(Target_N66444) -> (erlang:get({Target_N66444, '$class'})):append(Target_N66444, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new())))), This, erlang:get({This, 'BUILDING_CHASE'})) end)(erlang:get({This, logUtil}));
buildingChaseLeft(This, Argument1, Argument2) ->
    'RTSLayer2LogHelper':buildingChaseLeft(This, Argument1, Argument2).

buildingChaseRight(This, PathFindingLayerInterface, Angle) when is_integer(Angle) ->
        (fun(Target_N66607) -> (erlang:get({Target_N66607, '$class'})):putF(Target_N66607, (fun(Target_N66627) -> (erlang:get({Target_N66627, '$class'})):toString(Target_N66627) end)((fun(Target_N66634) -> (erlang:get({Target_N66634, '$class'})):appendint(Target_N66634, Angle) end)((fun(Target_N66641) -> (erlang:get({Target_N66641, '$class'})):append(Target_N66641, " steering - Going Right: ") end)((fun(Target_N66648) -> (erlang:get({Target_N66648, '$class'})):append(Target_N66648, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new())))), This, erlang:get({This, 'BUILDING_CHASE'})) end)(erlang:get({This, logUtil}));
buildingChaseRight(This, Argument1, Argument2) ->
    'RTSLayer2LogHelper':buildingChaseRight(This, Argument1, Argument2).

buildingDown(This, PathFindingLayerInterface) ->
        (fun(Target_N66811) -> (erlang:get({Target_N66811, '$class'})):putF(Target_N66811, (fun(Target_N66831) -> (erlang:get({Target_N66831, '$class'})):toString(Target_N66831) end)((fun(Target_N66838) -> (erlang:get({Target_N66838, '$class'})):append(Target_N66838, " Building Below") end)((fun(Target_N66845) -> (erlang:get({Target_N66845, '$class'})):append(Target_N66845, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new()))), This, erlang:get({This, 'BUILDING_CHASE'})) end)(erlang:get({This, logUtil})).

buildingChaseDown(This, PathFindingLayerInterface, Angle) when is_integer(Angle) ->
        (fun(Target_N66976) -> (erlang:get({Target_N66976, '$class'})):putF(Target_N66976, (fun(Target_N66996) -> (erlang:get({Target_N66996, '$class'})):toString(Target_N66996) end)((fun(Target_N67003) -> (erlang:get({Target_N67003, '$class'})):appendint(Target_N67003, Angle) end)((fun(Target_N67010) -> (erlang:get({Target_N67010, '$class'})):append(Target_N67010, " steering - Going Down: ") end)((fun(Target_N67017) -> (erlang:get({Target_N67017, '$class'})):append(Target_N67017, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new())))), This, erlang:get({This, 'BUILDING_CHASE'})) end)(erlang:get({This, logUtil}));
buildingChaseDown(This, Argument1, Argument2) ->
    'RTSLayer2LogHelper':buildingChaseDown(This, Argument1, Argument2).

buildingChaseUp(This, PathFindingLayerInterface, Angle) when is_integer(Angle) ->
        (fun(Target_N67180) -> (erlang:get({Target_N67180, '$class'})):putF(Target_N67180, (fun(Target_N67200) -> (erlang:get({Target_N67200, '$class'})):toString(Target_N67200) end)((fun(Target_N67207) -> (erlang:get({Target_N67207, '$class'})):appendint(Target_N67207, Angle) end)((fun(Target_N67214) -> (erlang:get({Target_N67214, '$class'})):append(Target_N67214, " steering - Going Up: ") end)((fun(Target_N67221) -> (erlang:get({Target_N67221, '$class'})):append(Target_N67221, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new())))), This, erlang:get({This, 'BUILDING_CHASE'})) end)(erlang:get({This, logUtil}));
buildingChaseUp(This, Argument1, Argument2) ->
    'RTSLayer2LogHelper':buildingChaseUp(This, Argument1, Argument2).

buildingLeft(This, PathFindingLayerInterface) ->
        (fun(Target_N67384) -> (erlang:get({Target_N67384, '$class'})):putF(Target_N67384, (fun(Target_N67404) -> (erlang:get({Target_N67404, '$class'})):toString(Target_N67404) end)((fun(Target_N67411) -> (erlang:get({Target_N67411, '$class'})):append(Target_N67411, " Building Left") end)((fun(Target_N67418) -> (erlang:get({Target_N67418, '$class'})):append(Target_N67418, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new()))), This, erlang:get({This, 'BUILDING_CHASE'})) end)(erlang:get({This, logUtil})).

buildingRight(This, PathFindingLayerInterface) ->
        (fun(Target_N67538) -> (erlang:get({Target_N67538, '$class'})):putF(Target_N67538, (fun(Target_N67558) -> (erlang:get({Target_N67558, '$class'})):toString(Target_N67558) end)((fun(Target_N67565) -> (erlang:get({Target_N67565, '$class'})):append(Target_N67565, " Building Right") end)((fun(Target_N67572) -> (erlang:get({Target_N67572, '$class'})):append(Target_N67572, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new()))), This, erlang:get({This, 'BUILDING_CHASE'})) end)(erlang:get({This, logUtil})).

