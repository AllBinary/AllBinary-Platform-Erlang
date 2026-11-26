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
% package org.allbinary.animation
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.pipeline.RandomRotationFactory
% import org.allbinary.graphics.pipeline.RandomTranslation
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListS

-module('VectorExplosionGenerator').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'VectorExplosionGenerator':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'RANDOM'}, 'VectorExplosionType':new()),
    erlang:put({This, 'ROTATION'}, 'VectorExplosionType':new()),
    erlang:put({This, vectorAnimationUtil}, 'VectorAnimationUtil':getInstance()),
    erlang:put({This, randomRotationFactory}, 'RandomRotationFactory':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('VectorExplosionGenerator', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
createList(This, List, HowMuch, Type) when is_integer(HowMuch) ->
        erlang:put({local, ?MODULE, 'N66031', point}, undefined),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N66031', points}, array:new(Size, {default, array:new(2, {default, 0})})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66031', point}, array:get(Index, erlang:get({List, objectArray}))),
            erlang:put({local, ?MODULE, 'N66031', points}, array:set(Index, array:set(0, (fun(Target_N66283) -> (erlang:get({Target_N66283, '$class'})):getX(Target_N66283) end)(erlang:get({local, ?MODULE, 'N66031', point})), array:get(Index, erlang:get({local, ?MODULE, 'N66031', points}))), erlang:get({local, ?MODULE, 'N66031', points}))),
            erlang:put({local, ?MODULE, 'N66031', points}, array:set(Index, array:set(1, (fun(Target_N66336) -> (erlang:get({Target_N66336, '$class'})):getY(Target_N66336) end)(erlang:get({local, ?MODULE, 'N66031', point})), array:get(Index, erlang:get({local, ?MODULE, 'N66031', points}))), erlang:get({local, ?MODULE, 'N66031', points})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):createListFromPoints(This, List, erlang:get({local, ?MODULE, 'N66031', points}), HowMuch, Type).

% throws Exception
getInstance(This, Points, HowMuch, Type) when (is_tuple(Points) orelse Points =:= undefined), is_integer(HowMuch) ->
        PointsBasicArrayList = (erlang:get({This, '$class'})):getInstanceStartFrame(This, Points, HowMuch, Type, true),
        TempBasicArrayList = array:get(0, erlang:get({PointsBasicArrayList, objectArray})),
        NewPoints = (fun(Target_N66746) -> (erlang:get({Target_N66746, '$class'})):toAnimationArrayFromListOfPointListWithPointsPerFrame(Target_N66746, PointsBasicArrayList, (erlang:get({TempBasicArrayList, '$class'})):size(TempBasicArrayList)) end)(erlang:get({This, vectorAnimationUtil})),
        NewPoints.

% throws Exception
getInstanceStartFrame(This, Points, HowMuch, Type, StartFrame) when (is_tuple(Points) orelse Points =:= undefined), is_integer(HowMuch), is_boolean(StartFrame) ->
        try
        try
            PointsBasicArrayList = 'BasicArrayListS':new(HowMuch),
            (erlang:get({PointsBasicArrayList, '$class'})):add(PointsBasicArrayList, (erlang:get({This, '$class'})):createPointsBasicArrayList(This, Points)),
            erlang:put({local, ?MODULE, 'N66952', frameIndex}, 0),
            erlang:put({local, ?MODULE, 'N66952', tempBasicArrayList}, undefined),
            erlang:put({local, ?MODULE, 'N66952', pointBasicArrayList}, undefined),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66952', frameIndex}) < HowMuch) of true ->
                erlang:put({local, ?MODULE, 'N66952', tempBasicArrayList}, array:get(erlang:get({local, ?MODULE, 'N66952', frameIndex}), erlang:get({PointsBasicArrayList, objectArray}))),
                erlang:put({local, ?MODULE, 'N66952', pointBasicArrayList}, (erlang:get({This, '$class'})):createListFromPoints(This, erlang:get({local, ?MODULE, 'N66952', tempBasicArrayList}), Points, HowMuch, Type)),
                (erlang:get({PointsBasicArrayList, '$class'})):add(PointsBasicArrayList, erlang:get({local, ?MODULE, 'N66952', pointBasicArrayList})),
                erlang:put({local, ?MODULE, 'N66952', frameIndex}, erlang:get({local, ?MODULE, 'N66952', frameIndex}) + 1),
                Loop();
            false -> ok end end)(),
            case (not StartFrame) of
                true ->
                (erlang:get({PointsBasicArrayList, '$class'})):removeAt(PointsBasicArrayList, 0);
                false -> ok
            end,
            throw({'$return', PointsBasicArrayList})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createListFromPoints(This, TempBasicArrayList, Points, HowMuch, Type) when (is_tuple(Points) orelse Points =:= undefined), is_integer(HowMuch) ->
        erlang:put({local, ?MODULE, 'N67652', index}, 0),
        PointBasicArrayList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N67652', sectionBasicArrayList}, undefined),
        try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67652', index}) < array:size(Points)) of true ->
            erlang:put({local, ?MODULE, 'N67652', sectionBasicArrayList}, 'BasicArrayListD':new()),
            try (fun Loop() -> case (array:get(0, array:get(erlang:get({local, ?MODULE, 'N67652', index}), Points)) =/= 1000) of true ->
                (fun(Target_N67808) -> (erlang:get({Target_N67808, '$class'})):add(Target_N67808, array:get(erlang:get({local, ?MODULE, 'N67652', index}), erlang:get({TempBasicArrayList, objectArray}))) end)(erlang:get({local, ?MODULE, 'N67652', sectionBasicArrayList})),
                erlang:put({local, ?MODULE, 'N67652', index}, erlang:get({local, ?MODULE, 'N67652', index}) + 1),
                case (erlang:get({local, ?MODULE, 'N67652', index}) >= array:size(Points)) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end,
            erlang:put({local, ?MODULE, 'N67652', sectionBasicArrayList}, 'RandomTranslation':getInstance(erlang:get({local, ?MODULE, 'N67652', sectionBasicArrayList}), HowMuch)),
            case (Type =:= erlang:get({This, 'ROTATION'})) of
                true ->
                erlang:put({local, ?MODULE, 'N67652', sectionBasicArrayList}, (fun(Target_N68063) -> (erlang:get({Target_N68063, '$class'})):getInstanceList(Target_N68063, erlang:get({local, ?MODULE, 'N67652', sectionBasicArrayList}), HowMuch) end)(erlang:get({This, randomRotationFactory})));
                false -> ok
            end,
            Size = (fun(Target_N68117) -> (erlang:get({Target_N68117, '$class'})):size(Target_N68117) end)(erlang:get({local, ?MODULE, 'N67652', sectionBasicArrayList})),
            lists:foreach(fun(Index2) ->
                (erlang:get({PointBasicArrayList, '$class'})):add(PointBasicArrayList, array:get(Index2, erlang:get({erlang:get({local, ?MODULE, 'N67652', sectionBasicArrayList}), objectArray})))
            end, lists:seq(0, Size - 1)),
            case (erlang:get({local, ?MODULE, 'N67652', index}) >= array:size(Points)) of
                true ->
                throw('$break');
                false ->
                case (array:get(0, array:get(erlang:get({local, ?MODULE, 'N67652', index}), Points)) =:= 1000) of
                true ->
                (erlang:get({PointBasicArrayList, '$class'})):add(PointBasicArrayList, array:get(erlang:get({local, ?MODULE, 'N67652', index}), erlang:get({TempBasicArrayList, objectArray}))),
                erlang:put({local, ?MODULE, 'N67652', index}, erlang:get({local, ?MODULE, 'N67652', index}) + 1);
                false -> ok
            end
            end,
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        PointBasicArrayList.

% throws Exception
createPointsBasicArrayList(This, Points) when (is_tuple(Points) orelse Points =:= undefined) ->
        case (array:size(Points) =:= 0) of
            true ->
            erlang:error({'Exception', "Not Points Provided"});
            false -> ok
        end,
        FirstPointBasicArrayList = 'BasicArrayListS':new(array:size(Points)),
        PointFactory = 'PointFactory':getInstance(),
        lists:foreach(fun(Index) ->
            (erlang:get({FirstPointBasicArrayList, '$class'})):add(FirstPointBasicArrayList, (erlang:get({PointFactory, '$class'})):createXY(PointFactory, array:get(0, array:get(Index, Points)), array:get(1, array:get(Index, Points))))
        end, lists:seq(0, array:size(Points) - 1)),
        FirstPointBasicArrayList.

