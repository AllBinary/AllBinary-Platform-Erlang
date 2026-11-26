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
% package org.allbinary.game.ai.path
% import org.allbinary.util.BasicArrayList
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil
% import org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo

-module('BasicAIProcessor').
-allbinary_package('org.allbinary.game.ai.path').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, geographicMapCellHistory, undefined),
    allbinary_java:init_field(This, geographicMapCellPositionBasicArrayList, undefined),
    allbinary_java:init_field(This, geographicMapCellPathHistoryInfo, undefined),
    allbinary_java:init_field(This, basicAI, undefined),
    erlang:put({This, geographicMapDirectionUtil}, 'GeographicMapDirectionUtil':getInstance()),
    ok.


new(Name, GeographicMapCellHistory, GeographicMapCellPathHistoryInfo, ChosenPathList, AngleInfo, Seed) when (is_list(Name) orelse Name =:= undefined), is_integer(Seed) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, GeographicMapCellHistory, GeographicMapCellPathHistoryInfo, ChosenPathList, AngleInfo, Seed),
    This.

'$init'(This, Name, GeographicMapCellHistory, GeographicMapCellPathHistoryInfo, ChosenPathList, AngleInfo, Seed) when (is_list(Name) orelse Name =:= undefined), is_integer(Seed) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, geographicMapCellHistory}, GeographicMapCellHistory),
        erlang:put({This, geographicMapCellPositionBasicArrayList}, ChosenPathList),
        erlang:put({This, geographicMapCellPathHistoryInfo}, GeographicMapCellPathHistoryInfo),
        (erlang:get({This, '$class'})):setName(This, Name),
        (erlang:get({This, '$class'})):setNewPath(This, GeographicMapCellHistory, ChosenPathList),
        erlang:put({This, basicAI}, 'BasicDirectionAIHelper':new((erlang:get({This, '$class'})):getName(This), AngleInfo)).

setNewPath(This, GeographicMapCellHistory, ChosenPathList) ->
        (erlang:get({This, '$class'})):setGeographicMapCellHistory(This, GeographicMapCellHistory),
        erlang:put({This, geographicMapCellPositionBasicArrayList}, ChosenPathList),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        erlang:put({This, geographicMapCellPathHistoryInfo}, 'GeographicMapCellPathHistoryInfo':new()),
        (fun(Target_N66615) -> (erlang:get({Target_N66615, '$class'})):setPreviousOnPathGeographicMapCellPosition(Target_N66615, (fun(Target_N66638) -> (erlang:get({Target_N66638, '$class'})):get(Target_N66638, ((fun(Target_N66662) -> (erlang:get({Target_N66662, '$class'})):size(Target_N66662) end)(erlang:get({This, geographicMapCellPositionBasicArrayList})) - 1)) end)(erlang:get({This, geographicMapCellPositionBasicArrayList}))) end)(erlang:get({This, geographicMapCellPathHistoryInfo})),
        (fun(Target_N66703) -> (erlang:get({Target_N66703, '$class'})):setNextOnPathGeographicMapCellPosition(Target_N66703, (fun(Target_N66726) -> (erlang:get({Target_N66726, '$class'})):get(Target_N66726, ((fun(Target_N66750) -> (erlang:get({Target_N66750, '$class'})):size(Target_N66750) end)(erlang:get({This, geographicMapCellPositionBasicArrayList})) - 1)) end)(erlang:get({This, geographicMapCellPositionBasicArrayList}))) end)(erlang:get({This, geographicMapCellPathHistoryInfo})),
        (erlang:get({This, '$class'})):update(This).

% throws Exception
goTowardNextChosenOnPathPosition(This, CurrentGeographicMapCellPosition) ->
        erlang:put({local, ?MODULE, 'N66870', keyDirection}, (-1)),
        GoToGeographicMapCellPosition = (fun(Target_N66921) -> (erlang:get({Target_N66921, '$class'})):getNextChosenOnPathGeographicMapCellPosition(Target_N66921) end)(erlang:get({This, geographicMapCellPathHistoryInfo})),
        erlang:put({local, ?MODULE, 'N66870', geographicMapDirectionData}, (fun(Target_N66971) -> (erlang:get({Target_N66971, '$class'})):getDirectionFromCellPositionToAdjacentCellPosition(Target_N66971, CurrentGeographicMapCellPosition, GoToGeographicMapCellPosition) end)(erlang:get({This, geographicMapDirectionUtil}))),
        case (erlang:get({local, ?MODULE, 'N66870', geographicMapDirectionData}) =:= erlang:get({'DirectionFactory':getInstance(), 'NOT_BORDERED_WITH'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66870', geographicMapDirectionData}, (fun(Target_N67085) -> (erlang:get({Target_N67085, '$class'})):getDirectionFromCellPositionToCellPosition(Target_N67085, CurrentGeographicMapCellPosition, GoToGeographicMapCellPosition) end)(erlang:get({This, geographicMapDirectionUtil})));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66870', keyDirection}, (fun(Target_N67143) -> (erlang:get({Target_N67143, '$class'})):getAIKeyPressedFromDirection(Target_N67143, erlang:get({local, ?MODULE, 'N66870', geographicMapDirectionData})) end)(erlang:get({This, basicAI}))),
        erlang:get({local, ?MODULE, 'N66870', keyDirection}).

update(This) ->
        (fun(Target_N67251) -> (erlang:get({Target_N67251, '$class'})):setNextUnvisitedOnPathGeographicMapCellPosition(Target_N67251, (fun(Target_N67271) -> (erlang:get({Target_N67271, '$class'})):getFirstUnvisited(Target_N67271) end)((erlang:get({This, '$class'})):getGeographicMapCellHistory(This))) end)(erlang:get({This, geographicMapCellPathHistoryInfo})),
        (fun(Target_N67300) -> (erlang:get({Target_N67300, '$class'})):setNextChosenOnPathGeographicMapCellPosition(Target_N67300, (fun(Target_N67320) -> (erlang:get({Target_N67320, '$class'})):getNextUnvisitedOnPathGeographicMapCellPosition(Target_N67320) end)(erlang:get({This, geographicMapCellPathHistoryInfo}))) end)(erlang:get({This, geographicMapCellPathHistoryInfo})).

% throws Exception
processAI(This, MyManager, CurrentGeographicMapCellPosition) ->
        erlang:put({local, ?MODULE, 'N67363', keyDirection}, (-1)),
        case (fun(Target_N67406) -> (erlang:get({Target_N67406, '$class'})):contains(Target_N67406, CurrentGeographicMapCellPosition) end)(erlang:get({This, geographicMapCellPositionBasicArrayList})) of
            true ->
            (erlang:get({This, '$class'})):update(This),
            erlang:put({local, ?MODULE, 'N67363', keyDirection}, (erlang:get({This, '$class'})):goTowardNextChosenOnPathPosition(This, CurrentGeographicMapCellPosition)),
            (fun(Target_N67548) -> (erlang:get({Target_N67548, '$class'})):setPreviousOnPathGeographicMapCellPosition(Target_N67548, CurrentGeographicMapCellPosition) end)(erlang:get({This, geographicMapCellPathHistoryInfo}));
            false ->
            erlang:put({local, ?MODULE, 'N67363', keyDirection}, (erlang:get({This, '$class'})):goTowardNextChosenOnPathPosition(This, CurrentGeographicMapCellPosition))
        end,
        erlang:get({local, ?MODULE, 'N67363', keyDirection}).

getName(This) ->
        erlang:get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

getGeographicMapCellPathHistoryInfo(This) ->
        erlang:get({This, geographicMapCellPathHistoryInfo}).

setGeographicMapCellPathHistoryInfo(This, GeographicMapCellPathHistoryInfo) ->
        erlang:put({This, geographicMapCellPathHistoryInfo}, GeographicMapCellPathHistoryInfo).

getGeographicMapCellHistory(This) ->
        erlang:get({This, geographicMapCellHistory}).

setGeographicMapCellHistory(This, GeographicMapCellHistory) ->
        erlang:put({This, geographicMapCellHistory}, GeographicMapCellHistory).

