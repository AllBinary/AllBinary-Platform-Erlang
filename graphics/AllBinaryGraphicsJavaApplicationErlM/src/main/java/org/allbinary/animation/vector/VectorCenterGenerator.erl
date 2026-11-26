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
% package org.allbinary.animation.vector
% import java.util.HashMap
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface
% import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem
% import org.allbinary.graphics.j2me.workarea.tools.Points
% import org.allbinary.graphics.pipeline.BasicGraphicsPipeline
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList

-module('VectorCenterGenerator').
-allbinary_package('org.allbinary.animation.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, minX}, 'Integer':'MAX_VALUE'()),
    erlang:put({This, minY}, 'Integer':'MAX_VALUE'()),
    erlang:put({This, maxX}, 'Integer':'MIN_VALUE'()),
    erlang:put({This, maxY}, 'Integer':'MIN_VALUE'()),
    erlang:put({This, dx}, 0),
    erlang:put({This, dy}, 0),
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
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

% throws Exception
calculate(This, HashMap) ->
        GraphicItemArray = (fun(Target_N66314) -> (erlang:get({Target_N66314, '$class'})):toArray(Target_N66314) end)((erlang:get({HashMap, '$class'})):keySet(HashMap)),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (erlang:get({HashMap, '$class'})):get(HashMap, array:get(Index, GraphicItemArray)),
            case ((erlang:get({Item, '$class'})):getName(Item) =:= 'LinesGraphicItem':getStaticName()) of
                true ->
                (erlang:get({This, '$class'})):getInstance(This, (fun(Target_N66551) -> (erlang:get({Target_N66551, '$class'})):getPoints(Target_N66551) end)((erlang:get({Item, '$class'})):getPointsInterface(Item)));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (fun(Target_N66650) -> (erlang:get({Target_N66650, '$class'})):putF(Target_N66650, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["minX: ", erlang:get({This, minX})]), " minY: "]), erlang:get({This, minY})]), " maxX: "]), erlang:get({This, maxX})]), " maxY: "]), erlang:get({This, maxY})]), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setWidth(This, (erlang:get({This, maxX}) - erlang:get({This, minX}))),
        (erlang:get({This, '$class'})):setHeight(This, (erlang:get({This, maxY}) - erlang:get({This, minY}))),
        erlang:put({local, ?MODULE, 'N66288', max}, (erlang:get({This, '$class'})):getWidth(This)),
        case ((erlang:get({This, '$class'})):getHeight(This) > erlang:get({local, ?MODULE, 'N66288', max})) of
            true ->
            erlang:put({local, ?MODULE, 'N66288', max}, (erlang:get({This, '$class'})):getHeight(This));
            false -> ok
        end,
        Middle = (erlang:get({local, ?MODULE, 'N66288', max}) div 2),
        CommonLabels = 'CommonLabels':getInstance(),
        S = (fun(Target_N67086) -> (erlang:get({Target_N67086, '$class'})):toString(Target_N67086) end)((fun(Target_N67093) -> (erlang:get({Target_N67093, '$class'})):appendint(Target_N67093, Middle) end)((fun(Target_N67100) -> (erlang:get({Target_N67100, '$class'})):append(Target_N67100, " middle: ") end)((fun(Target_N67107) -> (erlang:get({Target_N67107, '$class'})):appendint(Target_N67107, erlang:get({local, ?MODULE, 'N66288', max})) end)((fun(Target_N67114) -> (erlang:get({Target_N67114, '$class'})):append(Target_N67114, " max: ") end)((fun(Target_N67121) -> (erlang:get({Target_N67121, '$class'})):appendint(Target_N67121, (erlang:get({This, '$class'})):getHeight(This)) end)((fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):append(Target_N67128, erlang:get({CommonLabels, 'HEIGHT_LABEL'})) end)((fun(Target_N67135) -> (erlang:get({Target_N67135, '$class'})):appendint(Target_N67135, (erlang:get({This, '$class'})):getWidth(This)) end)((fun(Target_N67142) -> (erlang:get({Target_N67142, '$class'})):append(Target_N67142, erlang:get({CommonLabels, 'WIDTH_LABEL'})) end)('StringMaker':new()))))))))),
        (fun(Target_N67285) -> (erlang:get({Target_N67285, '$class'})):putF(Target_N67285, S, This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
        CurrentMiddleX = (erlang:get({This, minX}) + ((erlang:get({This, '$class'})):getWidth(This) div 2)),
        CurrentMiddleY = (erlang:get({This, minY}) + ((erlang:get({This, '$class'})):getHeight(This) div 2)),
        erlang:put({This, dx}, (Middle - CurrentMiddleX)),
        erlang:put({This, dy}, (Middle - CurrentMiddleY)).

% throws Exception
transform(This, HashMap) ->
        (erlang:get({This, '$class'})):calculate(This, HashMap),
        (fun(Target_N67623) -> (erlang:get({Target_N67623, '$class'})):putF(Target_N67623, (fun(Target_N67643) -> (erlang:get({Target_N67643, '$class'})):toString(Target_N67643) end)((fun(Target_N67650) -> (erlang:get({Target_N67650, '$class'})):appendint(Target_N67650, erlang:get({This, dy})) end)((fun(Target_N67657) -> (erlang:get({Target_N67657, '$class'})):append(Target_N67657, " dy: ") end)((fun(Target_N67664) -> (erlang:get({Target_N67664, '$class'})):appendint(Target_N67664, erlang:get({This, dx})) end)((fun(Target_N67671) -> (erlang:get({Target_N67671, '$class'})):append(Target_N67671, " dx: ") end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
        GraphicItemArray = (fun(Target_N67780) -> (erlang:get({Target_N67780, '$class'})):toArray(Target_N67780) end)((erlang:get({HashMap, '$class'})):keySet(HashMap)),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (erlang:get({HashMap, '$class'})):get(HashMap, array:get(Index, GraphicItemArray)),
            List = 'VectorCenterGenerator':translate((fun(Target_N67985) -> (erlang:get({Target_N67985, '$class'})):getPoints(Target_N67985) end)((erlang:get({Item, '$class'})):getPointsInterface(Item)), erlang:get({This, dx}), erlang:get({This, dy})),
            NewPoints = 'Points':new(),
            (erlang:get({NewPoints, '$class'})):addPoints(NewPoints, List),
            (erlang:get({Item, '$class'})):setPointsInterface(Item, NewPoints)
        end, lists:seq(0, Size - 1)).

% throws Exception
getInstance(This, PointVector) ->
        try
            Size = (erlang:get({PointVector, '$class'})):size(PointVector),
            lists:foreach(fun(Index) ->
                Point = (erlang:get({PointVector, '$class'})):get(PointVector, Index),
                case ((erlang:get({Point, '$class'})):getX(Point) < erlang:get({This, minX})) of
                    true ->
                    erlang:put({This, minX}, (erlang:get({Point, '$class'})):getX(Point));
                    false -> ok
                end,
                case ((erlang:get({Point, '$class'})):getX(Point) > erlang:get({This, maxX})) of
                    true ->
                    erlang:put({This, maxX}, (erlang:get({Point, '$class'})):getX(Point));
                    false -> ok
                end,
                case ((erlang:get({Point, '$class'})):getY(Point) < erlang:get({This, minY})) of
                    true ->
                    erlang:put({This, minY}, (erlang:get({Point, '$class'})):getY(Point));
                    false -> ok
                end,
                case ((erlang:get({Point, '$class'})):getY(Point) > erlang:get({This, maxY})) of
                    true ->
                    erlang:put({This, maxY}, (erlang:get({Point, '$class'})):getY(Point));
                    false -> ok
                end
            end, lists:seq(0, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68791) -> (erlang:get({Target_N68791, '$class'})):put(Target_N68791, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil})),
            erlang:error(E)
        end.

% throws Exception
translate(List, X, Y) when is_integer(X), is_integer(Y) ->
        GraphicsPipe = 'BasicGraphicsPipeline':new(List),
        (erlang:get({GraphicsPipe, '$class'})):createMatrix(GraphicsPipe),
        (erlang:get({GraphicsPipe, '$class'})):translate(GraphicsPipe, X, Y),
        (erlang:get({GraphicsPipe, '$class'})):getMatrix(GraphicsPipe).

getWidth(This) ->
        erlang:get({This, width}).

setWidth(This, Width) when is_integer(Width) ->
        erlang:put({This, width}, Width).

getHeight(This) ->
        erlang:get({This, height}).

setHeight(This, Height) when is_integer(Height) ->
        erlang:put({This, height}, Height).

