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
% package org.allbinary.graphics.j2me.workarea.canvas
% import java.util.HashMap
% import org.allbinary.animation.vector.VectorCenterGenerator
% import org.allbinary.dom.DomHelper
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GraphicsStrings
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel
% import org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory
% import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface
% import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.BasicArrayList
% import org.w3c.dom.Node
% import org.w3c.dom.Document

-module('CanvasDom').
-allbinary_package('org.allbinary.graphics.j2me.workarea.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, 'FRAME'}, "frame"),
    put({?MODULE, 'ROTATE'}, "rotate"),
    put({?MODULE, 'SIZE'}, "size"),
    put({?MODULE, 'X'}, "X"),
    put({?MODULE, 'Y'}, "Y"),
    put({?MODULE, 'ZOOM'}, "zoom"),
    put({?MODULE, 'GRID'}, "grid"),
    put({?MODULE, 'ENABLED'}, "enabled"),
    put({?MODULE, 'POSSIBLE'}, "possible"),
    put({?MODULE, 'GRAPHICITEMS'}, "graphicItems"),
    put({?MODULE, 'REAL_SIZE'}, "realSize"),
    ok.

init_fields(This) ->
    put({This, graphicsStrings}, 'GraphicsStrings':getInstance()),
    allbinary_java:init_field(This, graphicItemHashMap, undefined),
    allbinary_java:init_field(This, angle, 0.0),
    allbinary_java:init_field(This, dimension, undefined),
    allbinary_java:init_field(This, grid, undefined),
    ok.


new(CanvasNode) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, CanvasNode),
    This.

'$init'(This, CanvasNode) ->
    init_fields(This),
        put({This, grid}, 'Grid':new()),
        put({get({This, grid}), grid}, (fun(Target_N66708) -> (get({Target_N66708, '$class'})):createXY(Target_N66708, 0, 0) end)('PointFactory':getInstance())),
        put({This, dimension}, 'IntegerDimension':new(0, 0)),
        Name = (get({CanvasNode, '$class'})):getNodeName(CanvasNode),
        case ((get({Name, '$class'})):compareTo(Name, get(allbinary_java:static_key('CanvasDom', 'FRAME'))) =:= 0) of
            true ->
            put({This, graphicItemHashMap}, (fun(Target_N66944) -> (get({Target_N66944, '$class'})):createHashMap(Target_N66944) end)('StdUtil':getInstance())),
            AngleNode = (fun(Target_N66981) -> (get({Target_N66981, '$class'})):searchNodeList(Target_N66981, get(allbinary_java:static_key(?MODULE, 'ROTATE')), (get({CanvasNode, '$class'})):getChildNodes(CanvasNode)) end)('DomHelper':getInstance()),
            AngleTextNode = (get({AngleNode, '$class'})):getFirstChild(AngleNode),
            Angle = (fun(Target_N67105) -> (get({Target_N67105, '$class'})):doubleValue(Target_N67105) end)((get({AngleTextNode, '$class'})):getNodeValue(AngleTextNode)),
            (get({This, '$class'})):setAngle(This, Angle),
            SizeNode = (fun(Target_N67193) -> (get({Target_N67193, '$class'})):searchNodeList(Target_N67193, get(allbinary_java:static_key(?MODULE, 'SIZE')), (get({CanvasNode, '$class'})):getChildNodes(CanvasNode)) end)('DomHelper':getInstance()),
            XNode = (fun(Target_N67274) -> (get({Target_N67274, '$class'})):searchNodeList(Target_N67274, get(allbinary_java:static_key(?MODULE, 'X')), (get({SizeNode, '$class'})):getChildNodes(SizeNode)) end)('DomHelper':getInstance()),
            XTextNode = (get({XNode, '$class'})):getFirstChild(XNode),
            X = (fun(Target_N67398) -> (get({Target_N67398, '$class'})):intValue(Target_N67398) end)((get({XTextNode, '$class'})):getNodeValue(XTextNode)),
            YNode = (fun(Target_N67460) -> (get({Target_N67460, '$class'})):searchNodeList(Target_N67460, get(allbinary_java:static_key(?MODULE, 'Y')), (get({SizeNode, '$class'})):getChildNodes(SizeNode)) end)('DomHelper':getInstance()),
            YTextNode = (get({YNode, '$class'})):getFirstChild(YNode),
            Y = (fun(Target_N67584) -> (get({Target_N67584, '$class'})):intValue(Target_N67584) end)((get({YTextNode, '$class'})):getNodeValue(YTextNode)),
            (get({This, '$class'})):setWorkArea(This, X, Y),
            ZoomNode = (fun(Target_N67680) -> (get({Target_N67680, '$class'})):searchNodeList(Target_N67680, get(allbinary_java:static_key(?MODULE, 'ZOOM')), (get({CanvasNode, '$class'})):getChildNodes(CanvasNode)) end)('DomHelper':getInstance()),
            ZoomTextNode = (get({ZoomNode, '$class'})):getFirstChild(ZoomNode),
            (get({get({This, grid}), '$class'})):setZoom(get({This, grid}), (fun(Target_N67816) -> (get({Target_N67816, '$class'})):intValue(Target_N67816) end)((get({ZoomTextNode, '$class'})):getNodeValue(ZoomTextNode))),
            GridNode = (fun(Target_N67869) -> (get({Target_N67869, '$class'})):searchNodeList(Target_N67869, get(allbinary_java:static_key(?MODULE, 'GRID')), (get({CanvasNode, '$class'})):getChildNodes(CanvasNode)) end)('DomHelper':getInstance()),
            GridSizeNode = (fun(Target_N67950) -> (get({Target_N67950, '$class'})):searchNodeList(Target_N67950, get(allbinary_java:static_key(?MODULE, 'SIZE')), (get({GridNode, '$class'})):getChildNodes(GridNode)) end)('DomHelper':getInstance()),
            GridXNode = (fun(Target_N68031) -> (get({Target_N68031, '$class'})):searchNodeList(Target_N68031, get(allbinary_java:static_key(?MODULE, 'X')), (get({GridSizeNode, '$class'})):getChildNodes(GridSizeNode)) end)('DomHelper':getInstance()),
            GridXTextNode = (get({GridXNode, '$class'})):getFirstChild(GridXNode),
            GridX = (fun(Target_N68155) -> (get({Target_N68155, '$class'})):intValue(Target_N68155) end)((get({GridXTextNode, '$class'})):getNodeValue(GridXTextNode)),
            GridYNode = (fun(Target_N68217) -> (get({Target_N68217, '$class'})):searchNodeList(Target_N68217, get(allbinary_java:static_key(?MODULE, 'Y')), (get({GridSizeNode, '$class'})):getChildNodes(GridSizeNode)) end)('DomHelper':getInstance()),
            GridYTextNode = (get({GridYNode, '$class'})):getFirstChild(GridYNode),
            GridY = (fun(Target_N68341) -> (get({Target_N68341, '$class'})):intValue(Target_N68341) end)((get({GridYTextNode, '$class'})):getNodeValue(GridYTextNode)),
            (get({This, '$class'})):setGrid(This, GridX, GridY),
            EnableNode = (fun(Target_N68437) -> (get({Target_N68437, '$class'})):searchNodeList(Target_N68437, get(allbinary_java:static_key(?MODULE, 'ENABLED')), (get({GridNode, '$class'})):getChildNodes(GridNode)) end)('DomHelper':getInstance()),
            EnableTextNode = (get({EnableNode, '$class'})):getFirstChild(EnableNode),
            (get({get({This, grid}), '$class'})):showGrid(get({This, grid}), (fun(Target_N68573) -> (get({Target_N68573, '$class'})):booleanValue(Target_N68573) end)((get({EnableTextNode, '$class'})):getNodeValue(EnableTextNode))),
            PossibleNode = (fun(Target_N68626) -> (get({Target_N68626, '$class'})):searchNodeList(Target_N68626, get(allbinary_java:static_key(?MODULE, 'POSSIBLE')), (get({GridNode, '$class'})):getChildNodes(GridNode)) end)('DomHelper':getInstance()),
            PossibleTextNode = (get({PossibleNode, '$class'})):getFirstChild(PossibleNode),
            put({get({This, grid}), isGridPossible}, (fun(Target_N68765) -> (get({Target_N68765, '$class'})):booleanValue(Target_N68765) end)((get({PossibleTextNode, '$class'})):getNodeValue(PossibleTextNode))),
            GraphicItemNodeList = (fun(Target_N68817) -> (get({Target_N68817, '$class'})):getChildrenWithoutTextNodes(Target_N68817, get(allbinary_java:static_key(?MODULE, 'GRAPHICITEMS')), (get({CanvasNode, '$class'})):getChildNodes(CanvasNode)) end)('DomHelper':getInstance()),
            case (GraphicItemNodeList =/= undefined) of
                true ->
                put({This, graphicItemHashMap}, (fun(Target_N68929) -> (get({Target_N68929, '$class'})):getInstance(Target_N68929, GraphicItemNodeList) end)('GraphicItemFactory':getInstance()));
                false -> ok
            end;
            false ->
            erlang:error({'Exception', allbinary_java:string_concat(["Frame Element Not Found but Found: ", Name])})
        end
% unreachable Java constructor overload with the same guards as an earlier clause
.


getAngle(This) ->
        get({This, angle}).

getGraphicItemHashMap(This) ->
        get({This, graphicItemHashMap}).

setAngle(This, Angle) when is_number(Angle) ->
        put({This, angle}, Angle).

% throws Exception
setWorkArea(This, X, Y) when is_integer(X), is_integer(Y) ->
        (get({This, '$class'})):setDimension(This, 'IntegerDimension':new(X, Y)).

% throws Exception
setGrid(This, GridX, GridY) when is_integer(GridX), is_integer(GridY) ->
        put({get({This, grid}), grid}, (fun(Target_N69580) -> (get({Target_N69580, '$class'})):createXY(Target_N69580, GridX, GridY) end)('PointFactory':getInstance())).

getPointNode(This, Point, PointName) when (is_list(PointName) orelse PointName =:= undefined) ->
        Document = 'WorkAreaJPanel':getDocument(),
        PointNode = (get({Document, '$class'})):createElement(Document, PointName),
        XNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key(?MODULE, 'X'))),
        XTextNode = (get({Document, '$class'})):createTextNode(Document, allbinary_java:to_string((get({Point, '$class'})):getX(Point))),
        (get({XNode, '$class'})):appendChild(XNode, XTextNode),
        YNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key(?MODULE, 'Y'))),
        YTextNode = (get({Document, '$class'})):createTextNode(Document, allbinary_java:to_string((get({Point, '$class'})):getY(Point))),
        (get({YNode, '$class'})):appendChild(YNode, YTextNode),
        (get({PointNode, '$class'})):appendChild(PointNode, XNode),
        (get({PointNode, '$class'})):appendChild(PointNode, YNode),
        PointNode.

% throws Exception
toDom(This) ->
        Document = 'WorkAreaJPanel':getDocument(),
        FrameNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key(?MODULE, 'FRAME'))),
        AngleNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key(?MODULE, 'ROTATE'))),
        AngleTextNode = (get({Document, '$class'})):createTextNode(Document, (fun(Target_N70538) -> (get({Target_N70538, '$class'})):toString(Target_N70538) end)((get({This, '$class'})):getAngle(This))),
        (get({AngleNode, '$class'})):appendChild(AngleNode, AngleTextNode),
        SizeNode = (get({This, '$class'})):getPointNode(This, (fun(Target_N70656) -> (get({Target_N70656, '$class'})):createXY(Target_N70656, (fun(Target_N70681) -> (get({Target_N70681, '$class'})):getWidth(Target_N70681) end)((get({This, '$class'})):getDimension(This)), (fun(Target_N70700) -> (get({Target_N70700, '$class'})):getHeight(Target_N70700) end)((get({This, '$class'})):getDimension(This))) end)('PointFactory':getInstance()), get(allbinary_java:static_key(?MODULE, 'SIZE'))),
        ZoomNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key(?MODULE, 'ZOOM'))),
        ZoomTextNode = (get({Document, '$class'})):createTextNode(Document, (fun(Target_N70859) -> (get({Target_N70859, '$class'})):toString(Target_N70859) end)((fun(Target_N70879) -> (get({Target_N70879, '$class'})):getZoom(Target_N70879) end)((get({This, '$class'})):getGrid(This)))),
        (get({ZoomNode, '$class'})):appendChild(ZoomNode, ZoomTextNode),
        GridNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key(?MODULE, 'GRID'))),
        GridSizeNode = (get({This, '$class'})):getPointNode(This, get({(get({This, '$class'})):getGrid(This), grid}), get(allbinary_java:static_key(?MODULE, 'SIZE'))),
        (get({GridNode, '$class'})):appendChild(GridNode, GridSizeNode),
        EnableNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key(?MODULE, 'ENABLED'))),
        EnableTextNode = (get({Document, '$class'})):createTextNode(Document, (fun(Target_N71242) -> (get({Target_N71242, '$class'})):toString(Target_N71242) end)((fun(Target_N71262) -> (get({Target_N71262, '$class'})):isGridOn(Target_N71262) end)((get({This, '$class'})):getGrid(This)))),
        (get({EnableNode, '$class'})):appendChild(EnableNode, EnableTextNode),
        (get({GridNode, '$class'})):appendChild(GridNode, EnableNode),
        PossibleNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key(?MODULE, 'POSSIBLE'))),
        PossibleTextNode = (get({Document, '$class'})):createTextNode(Document, (fun(Target_N71473) -> (get({Target_N71473, '$class'})):toString(Target_N71473) end)((fun(Target_N71493) -> (get({Target_N71493, '$class'})):isGridPossible(Target_N71493) end)((get({This, '$class'})):getGrid(This)))),
        (get({PossibleNode, '$class'})):appendChild(PossibleNode, PossibleTextNode),
        (get({GridNode, '$class'})):appendChild(GridNode, PossibleNode),
        RealSizeNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('CanvasDom', 'REAL_SIZE'))),
        VectorCenterGenerator = 'VectorCenterGenerator':new(),
        (get({VectorCenterGenerator, '$class'})):calculate(VectorCenterGenerator, (get({This, '$class'})):getGraphicItemHashMap(This)),
        WidthNode = (get({Document, '$class'})):createElement(Document, get({get({This, graphicsStrings}), 'WIDTH'})),
        WidthTextNode = (get({Document, '$class'})):createTextNode(Document, allbinary_java:to_string((get({VectorCenterGenerator, '$class'})):getWidth(VectorCenterGenerator))),
        (get({WidthNode, '$class'})):appendChild(WidthNode, WidthTextNode),
        (get({RealSizeNode, '$class'})):appendChild(RealSizeNode, WidthNode),
        HeightNode = (get({Document, '$class'})):createElement(Document, get({get({This, graphicsStrings}), 'HEIGHT'})),
        HeightTextNode = (get({Document, '$class'})):createTextNode(Document, allbinary_java:to_string((get({VectorCenterGenerator, '$class'})):getHeight(VectorCenterGenerator))),
        (get({HeightNode, '$class'})):appendChild(HeightNode, HeightTextNode),
        (get({RealSizeNode, '$class'})):appendChild(RealSizeNode, HeightNode),
        (get({FrameNode, '$class'})):appendChild(FrameNode, AngleNode),
        (get({FrameNode, '$class'})):appendChild(FrameNode, SizeNode),
        (get({FrameNode, '$class'})):appendChild(FrameNode, ZoomNode),
        (get({FrameNode, '$class'})):appendChild(FrameNode, GridNode),
        (get({FrameNode, '$class'})):appendChild(FrameNode, RealSizeNode),
        GraphicItemNode = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key(?MODULE, 'GRAPHICITEMS'))),
        GraphicItemArray = (fun(Target_N72449) -> (get({Target_N72449, '$class'})):toArray(Target_N72449) end)((fun(Target_N72456) -> (get({Target_N72456, '$class'})):keySet(Target_N72456) end)((get({This, '$class'})):getGraphicItemHashMap(This))),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (get({get({This, graphicItemHashMap}), '$class'})):get(get({This, graphicItemHashMap}), array:get(Index, GraphicItemArray)),
            case ((get({Item, '$class'})):getName(Item) =:= 'LinesGraphicItem':getStaticName()) of
                true ->
                case (get({Item, '$class'})):isValid(Item) of
                    true ->
                    (get({GraphicItemNode, '$class'})):appendChild(GraphicItemNode, (get({Item, '$class'})):toDom(Item, This));
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (get({FrameNode, '$class'})):appendChild(FrameNode, GraphicItemNode),
        FrameNode.

getDimension(This) ->
        get({This, dimension}).

setDimension(This, Dimension) ->
        put({This, dimension}, Dimension).

getGrid(This) ->
        get({This, grid}).

