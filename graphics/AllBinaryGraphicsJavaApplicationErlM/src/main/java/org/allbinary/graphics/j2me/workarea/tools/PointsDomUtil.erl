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
% package org.allbinary.graphics.j2me.workarea.tools
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel
% import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom
% import org.allbinary.math.PositionStrings
% import org.allbinary.util.BasicArrayList
% import org.w3c.dom.Node
% import org.w3c.dom.Document

-module('PointsDomUtil').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PointsDomUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'LINES'}, "lines"),
    erlang:put({This, 'POINTONE'}, "pointOne"),
    erlang:put({This, 'POINTTWO'}, "pointTwo"),
    erlang:put({This, 'ROTATEDPOINTONE'}, "rotatedPointOne"),
    erlang:put({This, 'ROTATEDPOINTTWO'}, "rotatedPointTwo"),
    erlang:put({This, 'LINE'}, "line"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('PointsDomUtil', instance)).

% throws Exception
toDom(This, CanvasDom, PointVector) ->
        TempPointVector = (fun(Target_N66189) -> (erlang:get({Target_N66189, '$class'})):doTransforms(Target_N66189, PointVector, (erlang:get({CanvasDom, '$class'})):getAngle(CanvasDom), (fun(Target_N66253) -> (erlang:get({Target_N66253, '$class'})):createXY(Target_N66253, (fun(Target_N66278) -> (erlang:get({Target_N66278, '$class'})):getWidth(Target_N66278) end)((erlang:get({CanvasDom, '$class'})):getDimension(CanvasDom)), (fun(Target_N66302) -> (erlang:get({Target_N66302, '$class'})):getHeight(Target_N66302) end)((erlang:get({CanvasDom, '$class'})):getDimension(CanvasDom))) end)('PointFactory':getInstance())) end)('PointsUtil':getInstance()),
        Document = 'WorkAreaJPanel':getDocument(),
        LinesNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({This, 'LINES'})),
        Size2 = (erlang:get({TempPointVector, '$class'})):size(TempPointVector),
        Size = (erlang:get({PointVector, '$class'})):size(PointVector),
        erlang:put({local, ?MODULE, 'N66170', firstPoint}, undefined),
        erlang:put({local, ?MODULE, 'N66170', rotatedFirstPoint}, undefined),
        erlang:put({local, ?MODULE, 'N66170', index}, 0),
        case ((erlang:get({local, ?MODULE, 'N66170', index}) < Size) andalso (erlang:get({local, ?MODULE, 'N66170', index}) < Size2)) of
            true ->
            erlang:put({local, ?MODULE, 'N66170', rotatedFirstPoint}, (erlang:get({TempPointVector, '$class'})):get(TempPointVector, erlang:get({local, ?MODULE, 'N66170', index}))),
            erlang:put({local, ?MODULE, 'N66170', firstPoint}, (erlang:get({PointVector, '$class'})):get(PointVector, erlang:get({local, ?MODULE, 'N66170', index}))),
            erlang:put({local, ?MODULE, 'N66170', index}, erlang:get({local, ?MODULE, 'N66170', index}) + 1);
            false -> ok
        end,
        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N66170', index}) < Size) andalso (erlang:get({local, ?MODULE, 'N66170', index}) < Size2)) of true ->
            LineNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({This, 'LINE'})),
            RotatedSecondPoint = (erlang:get({TempPointVector, '$class'})):get(TempPointVector, erlang:get({local, ?MODULE, 'N66170', index})),
            SecondPoint = (erlang:get({PointVector, '$class'})):get(PointVector, erlang:get({local, ?MODULE, 'N66170', index})),
            PointOneNode = (erlang:get({This, '$class'})):getPointNode(This, erlang:get({local, ?MODULE, 'N66170', firstPoint}), erlang:get({This, 'POINTONE'})),
            PointTwoNode = (erlang:get({This, '$class'})):getPointNode(This, SecondPoint, erlang:get({This, 'POINTTWO'})),
            RotatedPointOneNode = (erlang:get({This, '$class'})):getPointNode(This, erlang:get({local, ?MODULE, 'N66170', rotatedFirstPoint}), erlang:get({This, 'ROTATEDPOINTONE'})),
            RotatedPointTwoNode = (erlang:get({This, '$class'})):getPointNode(This, RotatedSecondPoint, erlang:get({This, 'ROTATEDPOINTTWO'})),
            (erlang:get({LineNode, '$class'})):appendChild(LineNode, PointOneNode),
            (erlang:get({LineNode, '$class'})):appendChild(LineNode, PointTwoNode),
            (erlang:get({LineNode, '$class'})):appendChild(LineNode, RotatedPointOneNode),
            (erlang:get({LineNode, '$class'})):appendChild(LineNode, RotatedPointTwoNode),
            erlang:put({local, ?MODULE, 'N66170', firstPoint}, SecondPoint),
            erlang:put({local, ?MODULE, 'N66170', rotatedFirstPoint}, RotatedSecondPoint),
            (erlang:get({LinesNode, '$class'})):appendChild(LinesNode, LineNode),
            erlang:put({local, ?MODULE, 'N66170', index}, erlang:get({local, ?MODULE, 'N66170', index}) + 1),
            Loop();
        false -> ok end end)(),
        LinesNode.

getPointNode(This, Point, PointName) when (is_list(PointName) orelse PointName =:= undefined) ->
        Document = 'WorkAreaJPanel':getDocument(),
        PointNode = (erlang:get({Document, '$class'})):createElement(Document, PointName),
        XNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({'PositionStrings':getInstance(), 'X'})),
        XTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, allbinary_java:to_string((erlang:get({Point, '$class'})):getX(Point))),
        (erlang:get({XNode, '$class'})):appendChild(XNode, XTextNode),
        YNode = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({'PositionStrings':getInstance(), 'Y'})),
        YTextNode = (erlang:get({Document, '$class'})):createTextNode(Document, allbinary_java:to_string((erlang:get({Point, '$class'})):getY(Point))),
        (erlang:get({YNode, '$class'})):appendChild(YNode, YTextNode),
        (erlang:get({PointNode, '$class'})):appendChild(PointNode, XNode),
        (erlang:get({PointNode, '$class'})):appendChild(PointNode, YNode),
        PointNode.

