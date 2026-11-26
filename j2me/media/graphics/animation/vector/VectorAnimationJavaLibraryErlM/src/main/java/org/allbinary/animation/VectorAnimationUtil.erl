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
% import org.allbinary.util.BasicArrayList

-module('VectorAnimationUtil').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'VectorAnimationUtil':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('VectorAnimationUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

toAnimationArrayFromListOfPointListWithPointsPerFrame(This, Vector, PointsPerFrame) when is_integer(PointsPerFrame) ->
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        erlang:put({local, ?MODULE, 'N65750', points}, array:new(Size, {default, array:new(PointsPerFrame, {default, array:new(2, {default, 0})})})),
        erlang:put({local, ?MODULE, 'N65750', nextBasicArrayList}, undefined),
        erlang:put({local, ?MODULE, 'N65750', framePoints}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65750', nextBasicArrayList}, array:get(Index, erlang:get({Vector, objectArray}))),
            erlang:put({local, ?MODULE, 'N65750', framePoints}, (erlang:get({This, '$class'})):toFrameArrayFromPointBasicArrayList(This, erlang:get({local, ?MODULE, 'N65750', nextBasicArrayList}))),
            lists:foreach(fun(PointIndex) ->
                erlang:put({local, ?MODULE, 'N65750', points}, array:set(Index, array:set(PointIndex, array:set(0, array:get(0, array:get(PointIndex, erlang:get({local, ?MODULE, 'N65750', framePoints}))), array:get(PointIndex, array:get(Index, erlang:get({local, ?MODULE, 'N65750', points})))), array:get(Index, erlang:get({local, ?MODULE, 'N65750', points}))), erlang:get({local, ?MODULE, 'N65750', points}))),
                erlang:put({local, ?MODULE, 'N65750', points}, array:set(Index, array:set(PointIndex, array:set(1, array:get(1, array:get(PointIndex, erlang:get({local, ?MODULE, 'N65750', framePoints}))), array:get(PointIndex, array:get(Index, erlang:get({local, ?MODULE, 'N65750', points})))), array:get(Index, erlang:get({local, ?MODULE, 'N65750', points}))), erlang:get({local, ?MODULE, 'N65750', points})))
            end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N65750', framePoints})) - 1))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N65750', points}).

toAnimationArrayFromListOfPointList(This, Vector) ->
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        erlang:put({local, ?MODULE, 'N66450', points}, array:new(Size, {default, array:new(0, {default, array:new(0, {default, 0})})})),
        erlang:put({local, ?MODULE, 'N66450', nextBasicArrayList}, undefined),
        erlang:put({local, ?MODULE, 'N66450', framePoints}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66450', nextBasicArrayList}, array:get(Index, erlang:get({Vector, objectArray}))),
            erlang:put({local, ?MODULE, 'N66450', framePoints}, (erlang:get({This, '$class'})):toFrameArrayFromPointBasicArrayList(This, erlang:get({local, ?MODULE, 'N66450', nextBasicArrayList}))),
            erlang:put({local, ?MODULE, 'N66450', points}, array:set(Index, array:new(array:size(erlang:get({local, ?MODULE, 'N66450', framePoints})), {default, array:new(2, {default, 0})}), erlang:get({local, ?MODULE, 'N66450', points}))),
            lists:foreach(fun(PointIndex) ->
                erlang:put({local, ?MODULE, 'N66450', points}, array:set(Index, array:set(PointIndex, array:set(0, array:get(0, array:get(PointIndex, erlang:get({local, ?MODULE, 'N66450', framePoints}))), array:get(PointIndex, array:get(Index, erlang:get({local, ?MODULE, 'N66450', points})))), array:get(Index, erlang:get({local, ?MODULE, 'N66450', points}))), erlang:get({local, ?MODULE, 'N66450', points}))),
                erlang:put({local, ?MODULE, 'N66450', points}, array:set(Index, array:set(PointIndex, array:set(1, array:get(1, array:get(PointIndex, erlang:get({local, ?MODULE, 'N66450', framePoints}))), array:get(PointIndex, array:get(Index, erlang:get({local, ?MODULE, 'N66450', points})))), array:get(Index, erlang:get({local, ?MODULE, 'N66450', points}))), erlang:get({local, ?MODULE, 'N66450', points})))
            end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N66450', framePoints})) - 1))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N66450', points}).

toFrameArrayFromPointBasicArrayList(This, List) ->
        erlang:put({local, ?MODULE, 'N67198', points}, array:new((erlang:get({List, '$class'})):size(List), {default, array:new(2, {default, 0})})),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            NextPoint = array:get(Index, erlang:get({List, objectArray})),
            erlang:put({local, ?MODULE, 'N67198', points}, array:set(Index, array:set(0, (erlang:get({NextPoint, '$class'})):getX(NextPoint), array:get(Index, erlang:get({local, ?MODULE, 'N67198', points}))), erlang:get({local, ?MODULE, 'N67198', points}))),
            erlang:put({local, ?MODULE, 'N67198', points}, array:set(Index, array:set(1, (erlang:get({NextPoint, '$class'})):getY(NextPoint), array:get(Index, erlang:get({local, ?MODULE, 'N67198', points}))), erlang:get({local, ?MODULE, 'N67198', points})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67198', points}).

