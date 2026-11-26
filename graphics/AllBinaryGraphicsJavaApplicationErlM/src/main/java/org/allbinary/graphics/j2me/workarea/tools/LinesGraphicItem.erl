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
% import java.awt.Color
% import java.awt.Graphics2D
% import java.awt.BasicStroke
% import java.awt.Graphics
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.swing.tree.DefaultMutableTreeNode
% import javax.swing.tree.MutableTreeNode
% import org.allbinary.dom.DomHelper
% import org.allbinary.game.input.GameInputStrings
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.j2me.StatusFactory
% import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom
% import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension
% import org.allbinary.graphics.pipeline.BasicGraphicsPipeline
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import java.awt.event.KeyEvent
% import java.awt.event.MouseEvent

-module('LinesGraphicItem').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GraphicItemInterface
-allbinary_implements(['GraphicItemInterface']).

static_init() ->
    erlang:put({?MODULE, 'RECT'}, "rect"),
    erlang:put({?MODULE, 'ARC'}, "arc"),
    erlang:put({?MODULE, 'STRING'}, "string"),
    erlang:put({?MODULE, 'CHAR'}, "char"),
    erlang:put({?MODULE, 'IMAGE'}, "image"),
    erlang:put({?MODULE, item}, 0),
    erlang:put({?MODULE, 'NAME'}, "Line Tool"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, gameInputStrings}, 'GameInputStrings':getInstance()),
    allbinary_java:init_field(This, treeNode, undefined),
    allbinary_java:init_field(This, pointTreeNodeVector, undefined),
    allbinary_java:init_field(This, currentMousePoint, undefined),
    allbinary_java:init_field(This, fulcrumPoint, undefined),
    erlang:put({This, active}, false),
    erlang:put({This, theta}, 0.0),
    erlang:put({This, color}, 'Color':new((fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):intValue(Target_N66885) end)(erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})))),
    allbinary_java:init_field(This, points, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, points}, 'Points':new()),
        try
            (erlang:get({This, '$class'})):init(This),
            erlang:put({This, active}, true)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):put(Target_N67066, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

new(LinesNode) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LinesNode),
    This.

'$init'(This, LinesNode) ->
    init_fields(This),
        erlang:put({This, points}, 'Points':new()),
        (erlang:get({This, '$class'})):init(This),
        erlang:put({This, active}, false),
        LineNodes = (fun(Target_N67269) -> (erlang:get({Target_N67269, '$class'})):getWithoutTextNodes(Target_N67269, (erlang:get({LinesNode, '$class'})):getChildNodes(LinesNode)) end)('DomHelper':getInstance()),
        NumberOfLines = (erlang:get({LineNodes, '$class'})):size(LineNodes),
        lists:foreach(fun(Index) ->
            LineNode = (erlang:get({LineNodes, '$class'})):get(LineNodes, Index),
            PointNodes = (fun(Target_N67452) -> (erlang:get({Target_N67452, '$class'})):getWithoutTextNodes(Target_N67452, (erlang:get({LineNode, '$class'})):getChildNodes(LineNode)) end)('DomHelper':getInstance()),
            PointOneNode = (fun(Target_N67522) -> (erlang:get({Target_N67522, '$class'})):searchNodeList(Target_N67522, erlang:get({'PointsDomUtil':getInstance(), 'POINTONE'}), PointNodes) end)('DomHelper':getInstance()),
            (erlang:get({This, '$class'})):addPoint(This, (erlang:get({PointOneNode, '$class'})):getChildNodes(PointOneNode)),
            case (Index =:= (NumberOfLines - 1)) of
                true ->
                PointTwoNode = (fun(Target_N67680) -> (erlang:get({Target_N67680, '$class'})):searchNodeList(Target_N67680, erlang:get({'PointsDomUtil':getInstance(), 'POINTTWO'}), PointNodes) end)('DomHelper':getInstance()),
                (erlang:get({This, '$class'})):addPoint(This, (erlang:get({PointTwoNode, '$class'})):getChildNodes(PointTwoNode));
                false -> ok
            end
        end, lists:seq(0, NumberOfLines - 1)),
        case (NumberOfLines =:= 0) of
            true ->
            erlang:error({'Exception', "Lines node does not contain a line"});
            false -> ok
        end.

% throws Exception
init(This) ->
        erlang:put({This, treeNode}, 'DefaultMutableTreeNode':new((erlang:get({'PointsDomUtil':getInstance(), 'LINES'}) + erlang:get(allbinary_java:static_key('LinesGraphicItem', item))))),
        erlang:put(allbinary_java:static_key('LinesGraphicItem', item), erlang:get(allbinary_java:static_key('LinesGraphicItem', item)) + 1),
        (fun(Target_N68070) -> (erlang:get({Target_N68070, '$class'})):init(Target_N68070) end)(erlang:get({This, points})),
        erlang:put({This, pointTreeNodeVector}, 'BasicArrayListD':new()),
        erlang:put({This, fulcrumPoint}, (fun(Target_N68140) -> (erlang:get({Target_N68140, '$class'})):createXY(Target_N68140, 0, 0) end)('PointFactory':getInstance())).

% throws Exception
translate(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N68216) -> (erlang:get({Target_N68216, '$class'})):setStatus(Target_N68216, allbinary_java:string_concat(["Translating: ", (fun(Target_N68249) -> (erlang:get({Target_N68249, '$class'})):getPoints(Target_N68249) end)(erlang:get({This, points}))])) end)('StatusFactory':getInstance()),
        BasicGraphicsPipeline = 'BasicGraphicsPipeline':new((fun(Target_N68296) -> (erlang:get({Target_N68296, '$class'})):getPoints(Target_N68296) end)(erlang:get({This, points}))),
        (erlang:get({BasicGraphicsPipeline, '$class'})):translate(BasicGraphicsPipeline, X, Y),
        erlang:put({This, points}, 'Points':new()),
        (fun(Target_N68407) -> (erlang:get({Target_N68407, '$class'})):addPoints(Target_N68407, (erlang:get({BasicGraphicsPipeline, '$class'})):getMatrix(BasicGraphicsPipeline)) end)(erlang:get({This, points})).

setRotate(This, Theta) when is_number(Theta) ->
        erlang:put({local, ?MODULE, 'N68503', theta}, Theta),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N68503', theta}) > (2 * erlang:get(allbinary_java:static_key('Math', 'PI')))) of true ->
            erlang:put({local, ?MODULE, 'N68503', theta}, (erlang:get({local, ?MODULE, 'N68503', theta}) - (2 * erlang:get(allbinary_java:static_key('Math', 'PI'))))),
            Loop();
        false -> ok end end)(),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N68503', theta}) < 0.0) of true ->
            erlang:put({local, ?MODULE, 'N68503', theta}, (erlang:get({local, ?MODULE, 'N68503', theta}) + (2 * erlang:get(allbinary_java:static_key('Math', 'PI'))))),
            Loop();
        false -> ok end end)(),
        erlang:put({This, theta}, erlang:get({local, ?MODULE, 'N68503', theta})).

addRotate(This, Theta) when is_number(Theta) ->
        (erlang:get({This, '$class'})):setRotate(This, (erlang:get({This, theta}) + Theta)).

setAngle(This, Angle) when is_number(Angle) ->
        (erlang:get({This, '$class'})):setRotate(This, ((Angle) * math:pi() / 180)).

addAngle(This, Angle) when is_number(Angle) ->
        (erlang:get({This, '$class'})):setRotate(This, (erlang:get({This, theta}) + ((Angle) * math:pi() / 180))).

getTreeNode(This) ->
        erlang:get({This, treeNode}).

getName(This) ->
        erlang:get(allbinary_java:static_key('LinesGraphicItem', 'NAME')).

getStaticName() ->
        erlang:get(allbinary_java:static_key('LinesGraphicItem', 'NAME')).

% throws Exception
addPoint(This, PointNodes) ->
        List = (fun(Target_N69226) -> (erlang:get({Target_N69226, '$class'})):getWithoutTextNodes(Target_N69226, PointNodes) end)('DomHelper':getInstance()),
        XNode = (fun(Target_N69288) -> (erlang:get({Target_N69288, '$class'})):searchNodeList(Target_N69288, erlang:get({'PositionStrings':getInstance(), 'X'}), List) end)('DomHelper':getInstance()),
        XTextNode = (erlang:get({XNode, '$class'})):getFirstChild(XNode),
        XInteger = (erlang:get({XTextNode, '$class'})):getNodeValue(XTextNode),
        YNode = (fun(Target_N69475) -> (erlang:get({Target_N69475, '$class'})):searchNodeList(Target_N69475, erlang:get({'PositionStrings':getInstance(), 'Y'}), List) end)('DomHelper':getInstance()),
        YTextNode = (erlang:get({YNode, '$class'})):getFirstChild(YNode),
        YInteger = (erlang:get({YTextNode, '$class'})):getNodeValue(YTextNode),
        Point = (fun(Target_N69662) -> (erlang:get({Target_N69662, '$class'})):createXY(Target_N69662, (erlang:get({XInteger, '$class'})):intValue(XInteger), (erlang:get({YInteger, '$class'})):intValue(YInteger)) end)('PointFactory':getInstance()),
        (erlang:get({This, '$class'})):addPoint(This, Point)
% unreachable Java overload addPoint(GPoint point) has the same guards as an earlier clause
.

% throws Exception
addPoint__LNodeList_2(This, PointNodes) ->
        List = (fun(Target_N69226) -> (erlang:get({Target_N69226, '$class'})):getWithoutTextNodes(Target_N69226, PointNodes) end)('DomHelper':getInstance()),
        XNode = (fun(Target_N69288) -> (erlang:get({Target_N69288, '$class'})):searchNodeList(Target_N69288, erlang:get({'PositionStrings':getInstance(), 'X'}), List) end)('DomHelper':getInstance()),
        XTextNode = (erlang:get({XNode, '$class'})):getFirstChild(XNode),
        XInteger = (erlang:get({XTextNode, '$class'})):getNodeValue(XTextNode),
        YNode = (fun(Target_N69475) -> (erlang:get({Target_N69475, '$class'})):searchNodeList(Target_N69475, erlang:get({'PositionStrings':getInstance(), 'Y'}), List) end)('DomHelper':getInstance()),
        YTextNode = (erlang:get({YNode, '$class'})):getFirstChild(YNode),
        YInteger = (erlang:get({YTextNode, '$class'})):getNodeValue(YTextNode),
        Point = (fun(Target_N69662) -> (erlang:get({Target_N69662, '$class'})):createXY(Target_N69662, (erlang:get({XInteger, '$class'})):intValue(XInteger), (erlang:get({YInteger, '$class'})):intValue(YInteger)) end)('PointFactory':getInstance()),
        (erlang:get({This, '$class'})):addPoint(This, Point).

addPoint__LGPoint_2(This, Point) ->
        (fun(Target_N69826) -> (erlang:get({Target_N69826, '$class'})):add(Target_N69826, Point) end)((fun(Target_N69833) -> (erlang:get({Target_N69833, '$class'})):getPoints(Target_N69833) end)(erlang:get({This, points}))),
        (fun(Target_N69868) -> (erlang:get({Target_N69868, '$class'})):putF(Target_N69868, (erlang:get({Point, '$class'})):toString(Point), This, "addPoint") end)(erlang:get({This, logUtil})),
        (fun(Target_N69917) -> (erlang:get({Target_N69917, '$class'})):add(Target_N69917, 'DefaultMutableTreeNode':new((erlang:get({Point, '$class'})):toString(Point))) end)(erlang:get({This, pointTreeNodeVector})),
        (fun(Target_N69974) -> (erlang:get({Target_N69974, '$class'})):add(Target_N69974, (fun(Target_N69997) -> (erlang:get({Target_N69997, '$class'})):get(Target_N69997, ((fun(Target_N70021) -> (erlang:get({Target_N70021, '$class'})):size(Target_N70021) end)(erlang:get({This, pointTreeNodeVector})) - 1)) end)(erlang:get({This, pointTreeNodeVector}))) end)(erlang:get({This, treeNode})).


removePoint(This) ->
        erlang:put({local, ?MODULE, 'N70100', point}, undefined),
        case ((fun(Target_N70145) -> (erlang:get({Target_N70145, '$class'})):getSize(Target_N70145) end)(erlang:get({This, points})) > 0) of
            true ->
            LastPoint = ((fun(Target_N70189) -> (erlang:get({Target_N70189, '$class'})):getSize(Target_N70189) end)(erlang:get({This, points})) - 1),
            erlang:put({local, ?MODULE, 'N70100', point}, (fun(Target_N70243) -> (erlang:get({Target_N70243, '$class'})):removeAt(Target_N70243, LastPoint) end)((fun(Target_N70250) -> (erlang:get({Target_N70250, '$class'})):getPoints(Target_N70250) end)(erlang:get({This, points})))),
            Index = ((fun(Target_N70307) -> (erlang:get({Target_N70307, '$class'})):size(Target_N70307) end)(erlang:get({This, pointTreeNodeVector})) - 1),
            case (Index > 0) of
                true ->
                (fun(Target_N70371) -> (erlang:get({Target_N70371, '$class'})):remove(Target_N70371, (fun(Target_N70394) -> (erlang:get({Target_N70394, '$class'})):get(Target_N70394, Index) end)(erlang:get({This, pointTreeNodeVector}))) end)(erlang:get({This, treeNode})),
                (fun(Target_N70439) -> (erlang:get({Target_N70439, '$class'})):remove(Target_N70439, Index) end)(erlang:get({This, pointTreeNodeVector}));
                false -> ok
            end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N70100', point}).

isActive(This) ->
        erlang:get({This, active}).

deactivate(This) ->
        erlang:put({This, active}, false).

activate(This) ->
        erlang:put({This, active}, true).

% throws Exception
duplicatePoints(This, List) ->
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            Point = (erlang:get({List, '$class'})):get(List, Index),
            case (Point =/= undefined) of
                true ->
                (fun(Target_N70801) -> (erlang:get({Target_N70801, '$class'})):add(Target_N70801, (fun(Target_N70829) -> (erlang:get({Target_N70829, '$class'})):createXY(Target_N70829, (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)('PointFactory':getInstance())) end)((fun(Target_N70808) -> (erlang:get({Target_N70808, '$class'})):getPoints(Target_N70808) end)(erlang:get({This, points}))),
                (fun(Target_N70894) -> (erlang:get({Target_N70894, '$class'})):add(Target_N70894, 'DefaultMutableTreeNode':new((erlang:get({Point, '$class'})):toString(Point))) end)(erlang:get({This, pointTreeNodeVector})),
                (fun(Target_N70951) -> (erlang:get({Target_N70951, '$class'})):add(Target_N70951, (fun(Target_N70974) -> (erlang:get({Target_N70974, '$class'})):get(Target_N70974, ((fun(Target_N70998) -> (erlang:get({Target_N70998, '$class'})):size(Target_N70998) end)(erlang:get({This, pointTreeNodeVector})) - 1)) end)(erlang:get({This, pointTreeNodeVector}))) end)(erlang:get({This, treeNode}));
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

% throws Exception
duplicate(This) ->
        LinesGraphicItem = 'LinesGraphicItem':new(),
        (erlang:get({LinesGraphicItem, '$class'})):duplicatePoints(LinesGraphicItem, (fun(Target_N71220) -> (erlang:get({Target_N71220, '$class'})):getPoints(Target_N71220) end)(erlang:get({This, points}))),
        (erlang:get({LinesGraphicItem, '$class'})):deactivate(LinesGraphicItem),
        LinesGraphicItem.

getAngle(This) ->
        ((erlang:get({This, theta})) * 180 / math:pi()).

setFulcrumPoint(This, Point) ->
        erlang:put({This, fulcrumPoint}, Point).

paint(This, G, CanvasAngle, Dimension, X, Y) when is_integer(X), is_integer(Y) ->
        try
            Graphics = G,
            (erlang:get({Graphics, '$class'})):setColor(Graphics, (erlang:get({This, '$class'})):getColor(This)),
            (erlang:get({Graphics, '$class'})):setStroke(Graphics, 'BasicStroke':new(X)),
            case ((erlang:get({This, '$class'})):isActive(This) andalso (erlang:get({This, currentMousePoint}) =/= undefined)) of
                true ->
                (fun(Target_N71626) -> (erlang:get({Target_N71626, '$class'})):add(Target_N71626, erlang:get({This, currentMousePoint})) end)((fun(Target_N71633) -> (erlang:get({Target_N71633, '$class'})):getPoints(Target_N71633) end)(erlang:get({This, points})));
                false -> ok
            end,
            TempPointVector = (fun(Target_N71682) -> (erlang:get({Target_N71682, '$class'})):doTransforms(Target_N71682, (fun(Target_N71707) -> (erlang:get({Target_N71707, '$class'})):getPoints(Target_N71707) end)(erlang:get({This, points})), CanvasAngle, (fun(Target_N71734) -> (erlang:get({Target_N71734, '$class'})):createXY(Target_N71734, (erlang:get({Dimension, '$class'})):getWidth(Dimension), (erlang:get({Dimension, '$class'})):getHeight(Dimension)) end)('PointFactory':getInstance())) end)('PointsUtil':getInstance()),
            case ((erlang:get({This, '$class'})):isActive(This) andalso (erlang:get({This, currentMousePoint}) =/= undefined)) of
                true ->
                erlang:put({This, currentMousePoint}, (fun(Target_N71875) -> (erlang:get({Target_N71875, '$class'})):removeAt(Target_N71875, ((fun(Target_N71907) -> (erlang:get({Target_N71907, '$class'})):getSize(Target_N71907) end)(erlang:get({This, points})) - 1)) end)((fun(Target_N71882) -> (erlang:get({Target_N71882, '$class'})):getPoints(Target_N71882) end)(erlang:get({This, points}))));
                false -> ok
            end,
            Size = (erlang:get({TempPointVector, '$class'})):size(TempPointVector),
            erlang:put({local, ?MODULE, 'N71440', firstPoint}, undefined),
            case (Size > 0) of
                true ->
                erlang:put({local, ?MODULE, 'N71440', firstPoint}, (erlang:get({TempPointVector, '$class'})):get(TempPointVector, 0));
                false -> ok
            end,
            lists:foreach(fun(Index) ->
                SecondPoint = (erlang:get({TempPointVector, '$class'})):get(TempPointVector, Index),
                (erlang:get({Graphics, '$class'})):drawLine(Graphics, ((((fun(Target_N72201) -> (erlang:get({Target_N72201, '$class'})):getX(Target_N72201) end)(erlang:get({local, ?MODULE, 'N71440', firstPoint})) * X)) - ((X div 4))), ((((fun(Target_N72260) -> (erlang:get({Target_N72260, '$class'})):getY(Target_N72260) end)(erlang:get({local, ?MODULE, 'N71440', firstPoint})) * Y)) - ((Y div 4))), ((((erlang:get({SecondPoint, '$class'})):getX(SecondPoint) * X)) - ((X div 4))), ((((erlang:get({SecondPoint, '$class'})):getY(SecondPoint) * Y)) - ((Y div 4)))),
                erlang:put({local, ?MODULE, 'N71440', firstPoint}, SecondPoint)
            end, lists:seq(1, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72535) -> (erlang:get({Target_N72535, '$class'})):put(Target_N72535, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseMoved", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
toDom(This, CanvasDom) ->
        (fun(Target_N72722) -> (erlang:get({Target_N72722, '$class'})):toDom(Target_N72722, CanvasDom, (fun(Target_N72755) -> (erlang:get({Target_N72755, '$class'})):getPoints(Target_N72755) end)(erlang:get({This, points}))) end)('PointsDomUtil':getInstance()).

isValid(This) ->
        (fun(Target_N72841) -> (erlang:get({Target_N72841, '$class'})):isValid(Target_N72841) end)(erlang:get({This, points})).

getPointsInterface(This) ->
        erlang:get({This, points}).

setPointsInterface(This, Points) ->
        erlang:put({This, points}, Points).

getColor(This) ->
        erlang:get({This, color}).

setColor(This, Color) ->
        erlang:put({This, color}, Color).

mouseClicked(This, MouseEvent, X, Y) when is_integer(X), is_integer(Y) ->
        try
            MousePoint = (fun(Target_N73142) -> (erlang:get({Target_N73142, '$class'})):createXY(Target_N73142, erlang:get({(erlang:get({MouseEvent, '$class'})):getPoint(MouseEvent), x}), erlang:get({(erlang:get({MouseEvent, '$class'})):getPoint(MouseEvent), y})) end)('PointFactory':getInstance()),
            case ((((erlang:get({MouseEvent, '$class'})):getModifiers(MouseEvent) band erlang:get({MouseEvent, 'BUTTON1_MASK'}))) =:= erlang:get({MouseEvent, 'BUTTON1_MASK'})) of
                true ->
                Point = (fun(Target_N73437) -> (erlang:get({Target_N73437, '$class'})):createXY(Target_N73437, allbinary_java:divide((erlang:get({MousePoint, '$class'})):getX(MousePoint), X), allbinary_java:divide((erlang:get({MousePoint, '$class'})):getY(MousePoint), Y)) end)('PointFactory':getInstance()),
                (fun(Target_N73541) -> (erlang:get({Target_N73541, '$class'})):setStatus(Target_N73541, allbinary_java:string_concat(["Line Point Added: ", (erlang:get({Point, '$class'})):toString(Point)])) end)('StatusFactory':getInstance()),
                (erlang:get({This, '$class'})):addPoint(This, Point);
                false ->
                case ((((erlang:get({MouseEvent, '$class'})):getModifiers(MouseEvent) band erlang:get({MouseEvent, 'BUTTON3_MASK'}))) =:= erlang:get({MouseEvent, 'BUTTON3_MASK'})) of
                true ->
                (fun(Target_N73371) -> (erlang:get({Target_N73371, '$class'})):setStatus(Target_N73371, "Line Point Removed") end)('StatusFactory':getInstance()),
                (erlang:get({This, '$class'})):removePoint(This);
                false -> ok
            end
            end,
            erlang:put({This, currentMousePoint}, MousePoint)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73666) -> (erlang:get({Target_N73666, '$class'})):put(Target_N73666, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseMoved", E) end)(erlang:get({This, logUtil}))
        end.

mouseEntered(This, MouseEvent) ->
        ok.

mouseExited(This, MouseEvent) ->
        ok.

mousePressed(This, MouseEvent, XPixelsPerCell, YPixelsPerCell) when is_integer(XPixelsPerCell), is_integer(YPixelsPerCell) ->
        ok.

mouseReleased(This, MouseEvent, XPixelsPerCell, YPixelsPerCell) when is_integer(XPixelsPerCell), is_integer(YPixelsPerCell) ->
        ok.

mouseDragged(This, MouseEvent, XPixelsPerCell, YPixelsPerCell) when is_integer(XPixelsPerCell), is_integer(YPixelsPerCell) ->
        ok.

mouseMoved(This, MouseEvent, X, Y) when is_integer(X), is_integer(Y) ->
        try
            MousePoint = (fun(Target_N74122) -> (erlang:get({Target_N74122, '$class'})):createXY(Target_N74122, erlang:get({(erlang:get({MouseEvent, '$class'})):getPoint(MouseEvent), x}), erlang:get({(erlang:get({MouseEvent, '$class'})):getPoint(MouseEvent), y})) end)('PointFactory':getInstance()),
            Point = (fun(Target_N74224) -> (erlang:get({Target_N74224, '$class'})):createXY(Target_N74224, allbinary_java:divide((erlang:get({MousePoint, '$class'})):getX(MousePoint), X), allbinary_java:divide((erlang:get({MousePoint, '$class'})):getY(MousePoint), Y)) end)('PointFactory':getInstance()),
            erlang:put({This, currentMousePoint}, Point)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74368) -> (erlang:get({Target_N74368, '$class'})):put(Target_N74368, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "mouseMoved", E) end)(erlang:get({This, logUtil}))
        end.

keyPressed(This, KeyEvent) ->
        try
            KeyCode = (erlang:get({KeyEvent, '$class'})):getKeyCode(KeyEvent),
            case (KeyCode =:= erlang:get({KeyEvent, 'VK_ESCAPE'})) of
                true ->
                (fun(Target_N74879) -> (erlang:get({Target_N74879, '$class'})):setStatus(Target_N74879, "Deactivated") end)('StatusFactory':getInstance()),
                (erlang:get({This, '$class'})):deactivate(This);
                false ->
                case (KeyCode =:= erlang:get({KeyEvent, 'VK_UP'})) of
                true ->
                (erlang:get({This, '$class'})):translate(This, 0, (-1));
                false ->
                case (KeyCode =:= erlang:get({KeyEvent, 'VK_DOWN'})) of
                true ->
                (erlang:get({This, '$class'})):translate(This, 0, 1);
                false ->
                case (KeyCode =:= erlang:get({KeyEvent, 'VK_LEFT'})) of
                true ->
                (erlang:get({This, '$class'})):translate(This, (-1), 0);
                false ->
                case (KeyCode =:= erlang:get({KeyEvent, 'VK_RIGHT'})) of
                true ->
                (erlang:get({This, '$class'})):translate(This, 1, 0);
                false -> ok
            end
            end
            end
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74944) -> (erlang:get({Target_N74944, '$class'})):put(Target_N74944, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'KEY_PRESSED'}), E) end)(erlang:get({This, logUtil}))
        end.

keyReleased(This, KeyEvent) ->
        ok.

keyTyped(This, KeyEvent) ->
        ok.

