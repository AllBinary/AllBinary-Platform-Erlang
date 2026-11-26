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
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListS

-module('VectorMirrorGenerator').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'VectorMirrorGenerator':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, vectorAnimationUtil}, 'VectorAnimationUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('VectorMirrorGenerator', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance(This, Points, Width) when (is_tuple(Points) orelse Points =:= undefined), is_integer(Width) ->
        try
        try
            PointFactory = 'PointFactory':getInstance(),
            erlang:put({local, ?MODULE, 'N65990', pointBasicArrayList}, undefined),
            erlang:put({local, ?MODULE, 'N65990', nextPoints}, undefined),
            erlang:put({local, ?MODULE, 'N65990', size2}, 0),
            Size = array:size(Points),
            PointsBasicArrayList = 'BasicArrayListS':new(Size),
            lists:foreach(fun(Frame) ->
                erlang:put({local, ?MODULE, 'N65990', nextPoints}, array:get(Frame, Points)),
                erlang:put({local, ?MODULE, 'N65990', size2}, array:size(erlang:get({local, ?MODULE, 'N65990', nextPoints}))),
                erlang:put({local, ?MODULE, 'N65990', pointBasicArrayList}, 'BasicArrayListS':new(erlang:get({local, ?MODULE, 'N65990', size2}))),
                lists:foreach(fun(Index) ->
                    (fun(Target_N66375) -> (erlang:get({Target_N66375, '$class'})):add(Target_N66375, (erlang:get({PointFactory, '$class'})):createXY(PointFactory, array:get(0, array:get(Index, erlang:get({local, ?MODULE, 'N65990', nextPoints}))), array:get(1, array:get(Index, erlang:get({local, ?MODULE, 'N65990', nextPoints}))))) end)(erlang:get({local, ?MODULE, 'N65990', pointBasicArrayList}))
                end, lists:seq(0, erlang:get({local, ?MODULE, 'N65990', size2}) - 1)),
                (erlang:get({PointsBasicArrayList, '$class'})):add(PointsBasicArrayList, erlang:get({local, ?MODULE, 'N65990', pointBasicArrayList}))
            end, lists:seq(0, Size - 1)),
            lists:foreach(fun(Index) ->
                (erlang:get({PointsBasicArrayList, '$class'})):add(PointsBasicArrayList, (erlang:get({This, '$class'})):getInstance(This, array:get(Index, erlang:get({PointsBasicArrayList, objectArray})), Width))
            end, lists:seq(0, array:size(Points) - 1)),
            NewPoints = (fun(Target_N66811) -> (erlang:get({Target_N66811, '$class'})):toAnimationArrayFromListOfPointList(Target_N66811, PointsBasicArrayList) end)(erlang:get({This, vectorAnimationUtil})),
            throw({'$return', NewPoints})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66949) -> (erlang:get({Target_N66949, '$class'})):put(Target_N66949, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY_ARRAY_ARRAY'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
% throws Exception
getInstance(This, PointBasicArrayList, Width) when is_integer(Width) ->
        GraphicsPipe = 'BasicGraphicsPipeline':new(PointBasicArrayList),
        (erlang:get({GraphicsPipe, '$class'})):createMatrix(GraphicsPipe),
        (erlang:get({GraphicsPipe, '$class'})):mirror(GraphicsPipe, Width),
        (erlang:get({GraphicsPipe, '$class'})):getMatrix(GraphicsPipe).


