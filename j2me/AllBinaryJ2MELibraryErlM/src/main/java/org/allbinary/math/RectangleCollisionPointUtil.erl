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
% package org.allbinary.math
% import org.allbinary.graphics.GPoint
% import org.allbinary.util.BasicArrayList

-module('RectangleCollisionPointUtil').
-allbinary_package('org.allbinary.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

allPointsInside(RectX1, RectY1, RectX2, RectY2, List) when is_integer(RectX1), is_integer(RectY1), is_integer(RectX2), is_integer(RectY2) ->
        try
        RectangleCollisionUtil = 'RectangleCollisionUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N65650', point}, undefined),
        erlang:put({local, ?MODULE, 'N65650', index}, (erlang:get({List, '$class'})):size(List)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N65650', index}, erlang:get({local, ?MODULE, 'N65650', index}) - 1), erlang:get({local, ?MODULE, 'N65650', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N65650', point}, array:get(erlang:get({local, ?MODULE, 'N65650', index}), erlang:get({List, objectArray}))),
            case (not (erlang:get({RectangleCollisionUtil, '$class'})):isInside(RectangleCollisionUtil, RectX1, RectY1, RectX2, RectY2, (fun(Target_N65856) -> (erlang:get({Target_N65856, '$class'})):getX(Target_N65856) end)(erlang:get({local, ?MODULE, 'N65650', point})), (fun(Target_N65872) -> (erlang:get({Target_N65872, '$class'})):getY(Target_N65872) end)(erlang:get({local, ?MODULE, 'N65650', point})))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

allPointsInsideCell(RectX1, RectY1, RectX2, RectY2, List, XCellSize, YCellSize) when is_integer(RectX1), is_integer(RectY1), is_integer(RectX2), is_integer(RectY2), is_integer(XCellSize), is_integer(YCellSize) ->
        try
        RectangleCollisionUtil = 'RectangleCollisionUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N66072', point}, undefined),
        erlang:put({local, ?MODULE, 'N66072', index}, (erlang:get({List, '$class'})):size(List)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66072', index}, erlang:get({local, ?MODULE, 'N66072', index}) - 1), erlang:get({local, ?MODULE, 'N66072', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66072', point}, array:get(erlang:get({local, ?MODULE, 'N66072', index}), erlang:get({List, objectArray}))),
            case (not (erlang:get({RectangleCollisionUtil, '$class'})):isInside(RectangleCollisionUtil, RectX1, RectY1, RectX2, RectY2, ((fun(Target_N66282) -> (erlang:get({Target_N66282, '$class'})):getX(Target_N66282) end)(erlang:get({local, ?MODULE, 'N66072', point})) * XCellSize), ((fun(Target_N66311) -> (erlang:get({Target_N66311, '$class'})):getY(Target_N66311) end)(erlang:get({local, ?MODULE, 'N66072', point})) * YCellSize))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

