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
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.pipeline.BasicGraphicsPipeline
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.math.Angle
% import org.allbinary.math.AngleFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListS
% import org.allbinary.vector.VectorInfo

-module('VectorRotationGenerator').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'VectorRotationGenerator':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, vectorAnimationUtil}, 'VectorAnimationUtil':getInstance()),
    erlang:put({This, angleFactory}, 'AngleFactory':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('VectorRotationGenerator', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance(This, VectorRotationInfo) ->
        (erlang:get({This, '$class'})):getInstanceFrames(This, (erlang:get({VectorRotationInfo, '$class'})):getWidth(VectorRotationInfo), (erlang:get({VectorRotationInfo, '$class'})):getHeight(VectorRotationInfo), (erlang:get({VectorRotationInfo, '$class'})):getPoints(VectorRotationInfo), (erlang:get({VectorRotationInfo, '$class'})):getTotalFrames(VectorRotationInfo)).

getInstanceFrames(This, Width, Height, Points, Frames) when is_integer(Width), is_integer(Height), (is_tuple(Points) orelse Points =:= undefined), is_integer(Frames) ->
        try
        try
            TotalAngle = erlang:get({erlang:get({This, angleFactory}), 'TOTAL_ANGLE'}),
            AngleIncrement = (TotalAngle div Frames),
            PointsBasicArrayList = 'BasicArrayListS':new((TotalAngle div AngleIncrement)),
            PointBasicArrayList = 'BasicArrayListS':new(array:size(Points)),
            PointFactory = 'PointFactory':getInstance(),
            Size = array:size(Points),
            lists:foreach(fun(Index) ->
                (erlang:get({PointBasicArrayList, '$class'})):add(PointBasicArrayList, (erlang:get({PointFactory, '$class'})):createXY(PointFactory, array:get(0, array:get(Index, Points)), array:get(1, array:get(Index, Points))))
            end, lists:seq(0, Size - 1)),
            erlang:put({local, ?MODULE, 'N66269', index}, 0),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66269', index}) < TotalAngle) of true ->
                (erlang:get({PointsBasicArrayList, '$class'})):add(PointsBasicArrayList, (erlang:get({This, '$class'})):getListAtAngle(This, Width, Height, PointBasicArrayList, (fun(Target_N66841) -> (erlang:get({Target_N66841, '$class'})):getAt(Target_N66841, erlang:get({local, ?MODULE, 'N66269', index})) end)(erlang:get({This, angleFactory})))),
                erlang:put({local, ?MODULE, 'N66269', index}, (erlang:get({local, ?MODULE, 'N66269', index}) + AngleIncrement)),
                Loop();
            false -> ok end end)(),
            NewPoints = (fun(Target_N66936) -> (erlang:get({Target_N66936, '$class'})):toAnimationArrayFromListOfPointListWithPointsPerFrame(Target_N66936, PointsBasicArrayList, (erlang:get({PointBasicArrayList, '$class'})):size(PointBasicArrayList)) end)(erlang:get({This, vectorAnimationUtil})),
            throw({'$return', NewPoints})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67090) -> (erlang:get({Target_N67090, '$class'})):put(Target_N67090, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY_ARRAY_ARRAY'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getListAtAngle(This, Width, Height, PointBasicArrayList, Angle) when is_integer(Width), is_integer(Height) ->
        GraphicsPipe = 'BasicGraphicsPipeline':new(PointBasicArrayList),
        (erlang:get({GraphicsPipe, '$class'})):createMatrix(GraphicsPipe),
        (erlang:get({GraphicsPipe, '$class'})):translate(GraphicsPipe, (-(Width bsr 1)), (-(Height bsr 1))),
        (erlang:get({GraphicsPipe, '$class'})):rotateToAngle(GraphicsPipe, Angle),
        (erlang:get({GraphicsPipe, '$class'})):translate(GraphicsPipe, ((Width bsr 1)), ((Height bsr 1))),
        (erlang:get({GraphicsPipe, '$class'})):getMatrix(GraphicsPipe).

