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
% import java.awt.Color
% import java.awt.Dimension
% import java.awt.Graphics
% import java.util.HashMap
% import javax.swing.tree.DefaultMutableTreeNode
% import javax.swing.tree.MutableTreeNode
% import org.allbinary.animation.VectorExplosionGenerator
% import org.allbinary.animation.VectorMirrorGenerator
% import org.allbinary.animation.vector.VectorCenterGenerator
% import org.allbinary.game.input.GameInputStrings
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.j2me.GraphicsException
% import org.allbinary.graphics.j2me.StatusFactory
% import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel
% import org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory
% import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface
% import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem
% import org.allbinary.graphics.j2me.workarea.tools.MouseStrings
% import org.allbinary.graphics.j2me.workarea.tools.Points
% import org.allbinary.graphics.j2me.workarea.tools.ToolFactory
% import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent
% import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener
% import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService
% import org.allbinary.graphics.pipeline.RandomRotationFactory
% import org.allbinary.log.LOGGING
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.GuiLog
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.w3c.dom.Node
% import java.awt.GridLayout
% import java.awt.event.KeyEvent
% import java.awt.event.KeyListener
% import java.awt.event.MouseEvent
% import java.awt.event.MouseListener
% import java.awt.event.MouseMotionListener
% import javax.swing.JPanel

-module('CanvasJPanel').
-allbinary_package('org.allbinary.graphics.j2me.workarea.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MouseListener
% implements MouseMotionListener
% implements KeyListener
% implements MyGraphicItemEventListener
-allbinary_super(['JPanel']).
-allbinary_implements(['MouseListener', 'MouseMotionListener', 'KeyListener', 'MyGraphicItemEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, frame}, 0),
    erlang:put({?MODULE, gridColor}, 'Color':new((fun(Target_N67343) -> (erlang:get({Target_N67343, '$class'})):intValue(Target_N67343) end)(erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})))),
    erlang:put({?MODULE, backgroundColor}, 'Color':new((fun(Target_N67428) -> (erlang:get({Target_N67428, '$class'})):intValue(Target_N67428) end)(erlang:get({'BasicColorFactory':getInstance(), 'CLEAR_COLOR'})))),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, guiLog}, 'GuiLog':getInstance()),
    erlang:put({This, gameInputStrings}, 'GameInputStrings':getInstance()),
    erlang:put({This, selectedTool}, undefined),
    allbinary_java:init_field(This, graphicItemHashMap, undefined),
    allbinary_java:init_field(This, canvasDimension, undefined),
    erlang:put({This, angle}, 0.0),
    allbinary_java:init_field(This, canvasTreeNode, undefined),
    allbinary_java:init_field(This, frameLabel, undefined),
    allbinary_java:init_field(This, workAreaJTreeJPanel, undefined),
    allbinary_java:init_field(This, grid, undefined),
    ok.


new(WorkAreaJTreeJPanel, Dimension, X, Y) when is_integer(X), is_integer(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, WorkAreaJTreeJPanel, Dimension, X, Y),
    This.

'$init'(This, WorkAreaJTreeJPanel, Dimension, X, Y) when is_integer(X), is_integer(Y) ->
    'JPanel':'$init'(This),
    init_fields(This),
        erlang:put({This, grid}, 'Grid':new()),
        try
            erlang:put({This, workAreaJTreeJPanel}, WorkAreaJTreeJPanel),
            (erlang:get({This, '$class'})):initComponents(This),
            (erlang:get({This, '$class'})):initMyComponents(This),
            (erlang:get({This, '$class'})):setSize(This, Dimension),
            (erlang:get({This, '$class'})):setCanvasSize(This, X, Y)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'GRAPHICSCREATION'))) of
                true ->
                (fun(Target_N67735) -> (erlang:get({Target_N67735, '$class'})):put(Target_N67735, "Constructor Error", This, "contructor", E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

new(WorkAreaJTreeJPanel, Dimension, CanvasDom) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, WorkAreaJTreeJPanel, Dimension, CanvasDom),
    This.

'$init'(This, WorkAreaJTreeJPanel, Dimension, CanvasDom) ->
    'JPanel':'$init'(This),
    init_fields(This),
        erlang:put({This, grid}, 'Grid':new((erlang:get({CanvasDom, '$class'})):getGrid(CanvasDom))),
        try
            erlang:put({This, workAreaJTreeJPanel}, WorkAreaJTreeJPanel),
            (erlang:get({This, '$class'})):initComponents(This),
            (erlang:get({This, '$class'})):initMyComponents(This),
            (erlang:get({This, '$class'})):setSize(This, Dimension),
            (erlang:get({This, '$class'})):setCanvasSize(This, (fun(Target_N68045) -> (erlang:get({Target_N68045, '$class'})):getWidth(Target_N68045) end)((erlang:get({CanvasDom, '$class'})):getDimension(CanvasDom)), (fun(Target_N68069) -> (erlang:get({Target_N68069, '$class'})):getHeight(Target_N68069) end)((erlang:get({CanvasDom, '$class'})):getDimension(CanvasDom))),
            erlang:put({This, graphicItemHashMap}, (erlang:get({CanvasDom, '$class'})):getGraphicItemHashMap(CanvasDom)),
            GraphicItemArray = (fun(Target_N68150) -> (erlang:get({Target_N68150, '$class'})):toArray(Target_N68150) end)((fun(Target_N68157) -> (erlang:get({Target_N68157, '$class'})):keySet(Target_N68157) end)(erlang:get({This, graphicItemHashMap}))),
            Size = array:size(GraphicItemArray),
            lists:foreach(fun(Index) ->
                GraphicItemTreeNode = array:get(Index, GraphicItemArray),
                (fun(Target_N68314) -> (erlang:get({Target_N68314, '$class'})):add(Target_N68314, GraphicItemTreeNode) end)(erlang:get({This, canvasTreeNode}))
            end, lists:seq(0, Size - 1)),
            (erlang:get({This, '$class'})):repaint(This),
            (erlang:get({This, '$class'})):setAngle(This, (erlang:get({CanvasDom, '$class'})):getAngle(CanvasDom)),
            (fun(Target_N68463) -> (erlang:get({Target_N68463, '$class'})):updateTree(Target_N68463) end)(erlang:get({This, workAreaJTreeJPanel})),
            (fun(Target_N68486) -> (erlang:get({Target_N68486, '$class'})):expand(Target_N68486) end)(erlang:get({This, workAreaJTreeJPanel})),
            (fun(Target_N68509) -> (erlang:get({Target_N68509, '$class'})):repaint(Target_N68509) end)(erlang:get({This, workAreaJTreeJPanel}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'GRAPHICSCREATION'))) of
                true ->
                (fun(Target_N68587) -> (erlang:get({Target_N68587, '$class'})):put(Target_N68587, "Constructor Error", This, "contructor", E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

% throws Exception
initMyComponents(This) ->
        erlang:put({This, frameLabel}, 'CanvasTreeLabel':new(allbinary_java:string_concat(["FrameLabel", (fun(Target_N68769) -> (erlang:get({Target_N68769, '$class'})):toString(Target_N68769) end)(erlang:get(allbinary_java:static_key('CanvasJPanel', frame)))]))),
        erlang:put({This, canvasTreeNode}, 'DefaultMutableTreeNode':new(erlang:get({This, frameLabel}))),
        erlang:put(allbinary_java:static_key('CanvasJPanel', frame), erlang:get(allbinary_java:static_key('CanvasJPanel', frame)) + 1),
        (fun(Target_N68887) -> (erlang:get({Target_N68887, '$class'})):add(Target_N68887, (erlang:get({This, '$class'})):getTreeNode(This)) end)(erlang:get({This, workAreaJTreeJPanel})),
        erlang:put({This, graphicItemHashMap}, (fun(Target_N68939) -> (erlang:get({Target_N68939, '$class'})):createHashMap(Target_N68939) end)('StdUtil':getInstance())),
        erlang:put({erlang:get({This, grid}), grid}, (fun(Target_N68991) -> (erlang:get({Target_N68991, '$class'})):createXY(Target_N68991, 0, 0) end)('PointFactory':getInstance())),
        (erlang:get({This, '$class'})):setCanvasDimension(This, 'IntegerDimension':new(0, 0)),
        erlang:put({This, selectedTool}, undefined),
        (erlang:get({This, '$class'})):addKeyListener(This, This),
        (erlang:get({This, '$class'})):addMouseListener(This, This),
        (erlang:get({This, '$class'})):addMouseMotionListener(This, This),
        'MyGraphicItemEventService':addListener(This).

getTreeNode(This) ->
        erlang:get({This, canvasTreeNode}).

initComponents(This) ->
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new(1, 1)).

% throws Exception
setCanvasSize(This, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:put({erlang:get({This, grid}), isGridPossible}, true),
        case (X =< 0) of
            true ->
            erlang:put({erlang:get({This, grid}), isGridPossible}, false),
            erlang:error({'GraphicsException', allbinary_java:string_concat(["X Size Error: ", X]), This, "setWorkAreaSize"});
            false -> ok
        end,
        case (Y =< 0) of
            true ->
            erlang:put({erlang:get({This, grid}), isGridPossible}, false),
            erlang:error({'GraphicsException', allbinary_java:string_concat(["Y Size Error: ", Y]), This, "setWorkAreaSize"});
            false -> ok
        end,
        case (X > (erlang:get({This, '$class'})):getWidth(This)) of
            true ->
            erlang:put({erlang:get({This, grid}), isGridPossible}, false);
            false -> ok
        end,
        case (Y > (erlang:get({This, '$class'})):getHeight(This)) of
            true ->
            erlang:put({erlang:get({This, grid}), isGridPossible}, false);
            false -> ok
        end,
        (erlang:get({This, '$class'})):setCanvasDimension(This, 'IntegerDimension':new(X, Y)),
        erlang:put({erlang:get({This, grid}), isChanged}, true);
setCanvasSize(This, Argument1, Argument2) ->
    'JPanel':setCanvasSize(This, Argument1, Argument2).

setGrid(This, Point) ->
        (erlang:get({This, '$class'})):setGrid(This, (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)).

setGrid(This, XSize, YSize) when is_integer(XSize), is_integer(YSize) ->
        try
            case ((XSize >= allbinary_java:divide((fun(Target_N69983) -> (erlang:get({Target_N69983, '$class'})):getWidth(Target_N69983) end)((erlang:get({This, '$class'})):getCanvasDimension(This)), 2)) orelse (XSize < 1)) of
                true ->
                erlang:error({'GraphicsException', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["X Size Error: ", XSize]), " WorkArea X: "]), (fun(Target_N70074) -> (erlang:get({Target_N70074, '$class'})):getWidth(Target_N70074) end)((erlang:get({This, '$class'})):getCanvasDimension(This))]), This, "setGrid"});
                false -> ok
            end,
            case ((YSize >= allbinary_java:divide((fun(Target_N70127) -> (erlang:get({Target_N70127, '$class'})):getHeight(Target_N70127) end)((erlang:get({This, '$class'})):getCanvasDimension(This)), 2)) orelse (YSize < 1)) of
                true ->
                erlang:error({'GraphicsException', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Y Size Error", YSize]), " WorkArea Y: "]), (fun(Target_N70218) -> (erlang:get({Target_N70218, '$class'})):getHeight(Target_N70218) end)((erlang:get({This, '$class'})):getCanvasDimension(This))]), This, "setGrid"});
                false -> ok
            end,
            erlang:put({erlang:get({This, grid}), grid}, (fun(Target_N70274) -> (erlang:get({Target_N70274, '$class'})):createXY(Target_N70274, XSize, YSize) end)('PointFactory':getInstance())),
            erlang:put({erlang:get({This, grid}), isChanged}, true)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end;
setGrid(This, Argument1, Argument2) ->
    'JPanel':setGrid(This, Argument1, Argument2).

% throws Exception
setDefaultGrid(This) ->
        XPixelsPerWorkAreaPixel = allbinary_java:divide((erlang:get({This, '$class'})):getWidth(This), (fun(Target_N70465) -> (erlang:get({Target_N70465, '$class'})):getWidth(Target_N70465) end)((erlang:get({This, '$class'})):getCanvasDimension(This))),
        YPixelsPerWorkAreaPixel = allbinary_java:divide((erlang:get({This, '$class'})):getHeight(This), (fun(Target_N70523) -> (erlang:get({Target_N70523, '$class'})):getHeight(Target_N70523) end)((erlang:get({This, '$class'})):getCanvasDimension(This))),
        (erlang:get({This, '$class'})):setGrid(This, 1, 1),
        erlang:put({erlang:get({This, grid}), isChanged}, true).

getAngle(This) ->
        erlang:get({This, angle}).

setAngle(This, Angle) when is_number(Angle) ->
        erlang:put({This, angle}, Angle);
setAngle(This, Argument1) ->
    'JPanel':setAngle(This, Argument1).

addAngle(This, Angle) when is_number(Angle) ->
        (erlang:get({This, '$class'})):setAngle(This, (erlang:get({This, angle}) + Angle));
addAngle(This, Argument1) ->
    'JPanel':addAngle(This, Argument1).

explodeAll(This) ->
        NewPoints = 'BasicArrayListD':new(),
        GraphicItemArray = (fun(Target_N70907) -> (erlang:get({Target_N70907, '$class'})):toArray(Target_N70907) end)((fun(Target_N70914) -> (erlang:get({Target_N70914, '$class'})):keySet(Target_N70914) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This))),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            GraphicItemNode = array:get(Index, GraphicItemArray),
            GraphicItem = (fun(Target_N71082) -> (erlang:get({Target_N71082, '$class'})):get(Target_N71082, GraphicItemNode) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
            case ((erlang:get({GraphicItem, '$class'})):getName(GraphicItem) =:= 'LinesGraphicItem':getStaticName()) of
                true ->
                (fun Loop() -> case ((fun(Target_N71549) -> (erlang:get({Target_N71549, '$class'})):getSize(Target_N71549) end)((erlang:get({GraphicItem, '$class'})):getPointsInterface(GraphicItem)) > 2) of true ->
                    erlang:put({local, ?MODULE, 'N70842', newGraphicItem}, (fun(Target_N71201) -> (erlang:get({Target_N71201, '$class'})):getInstance(Target_N71201, This) end)((fun(Target_N71208) -> (erlang:get({Target_N71208, '$class'})):getInstance(Target_N71208, (erlang:get({GraphicItem, '$class'})):getName(GraphicItem)) end)('GraphicItemFactory':getInstance()))),
                    PointOne = 'GPoint':getInstance((erlang:get({GraphicItem, '$class'})):removePoint(GraphicItem)),
                    PointTwo = 'GPoint':getInstance((erlang:get({GraphicItem, '$class'})):removePoint(GraphicItem)),
                    case ((PointOne =/= undefined) andalso (PointTwo =/= undefined)) of
                        true ->
                        (fun(Target_N71446) -> (erlang:get({Target_N71446, '$class'})):addPoint(Target_N71446, PointOne) end)(erlang:get({local, ?MODULE, 'N70842', newGraphicItem})),
                        (fun(Target_N71477) -> (erlang:get({Target_N71477, '$class'})):addPoint(Target_N71477, PointTwo) end)(erlang:get({local, ?MODULE, 'N70842', newGraphicItem}));
                        false -> ok
                    end,
                    (erlang:get({NewPoints, '$class'})):add(NewPoints, erlang:get({local, ?MODULE, 'N70842', newGraphicItem})),
                    Loop();
                false -> ok end end)();
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Size2 = (erlang:get({NewPoints, '$class'})):size(NewPoints),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N70842', newGraphicItem}, (erlang:get({NewPoints, '$class'})):get(NewPoints, Index)),
            (fun(Target_N71771) -> (erlang:get({Target_N71771, '$class'})):add(Target_N71771, (fun(Target_N71791) -> (erlang:get({Target_N71791, '$class'})):getTreeNode(Target_N71791) end)(erlang:get({local, ?MODULE, 'N70842', newGraphicItem}))) end)(erlang:get({This, canvasTreeNode})),
            (fun(Target_N71813) -> (erlang:get({Target_N71813, '$class'})):put(Target_N71813, (fun(Target_N71833) -> (erlang:get({Target_N71833, '$class'})):getTreeNode(Target_N71833) end)(erlang:get({local, ?MODULE, 'N70842', newGraphicItem})), erlang:get({local, ?MODULE, 'N70842', newGraphicItem})) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This))
        end, lists:seq(0, Size2 - 1)),
        (fun(Target_N71929) -> (erlang:get({Target_N71929, '$class'})):updateTree(Target_N71929) end)(erlang:get({This, workAreaJTreeJPanel})),
        (fun(Target_N71952) -> (erlang:get({Target_N71952, '$class'})):expand(Target_N71952) end)(erlang:get({This, workAreaJTreeJPanel})),
        (fun(Target_N71975) -> (erlang:get({Target_N71975, '$class'})):repaint(Target_N71975) end)(erlang:get({This, workAreaJTreeJPanel})).

% throws Exception
explode(This, HowMuch, ExplosionType) when is_integer(HowMuch), is_integer(ExplosionType) ->
        GraphicItemArray = (fun(Target_N72042) -> (erlang:get({Target_N72042, '$class'})):toArray(Target_N72042) end)((fun(Target_N72049) -> (erlang:get({Target_N72049, '$class'})):keySet(Target_N72049) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This))),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (fun(Target_N72162) -> (erlang:get({Target_N72162, '$class'})):get(Target_N72162, array:get(Index, GraphicItemArray)) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
            BasicArrayList = (fun(Target_N72240) -> (erlang:get({Target_N72240, '$class'})):createList(Target_N72240, (fun(Target_N72265) -> (erlang:get({Target_N72265, '$class'})):getPoints(Target_N72265) end)((erlang:get({Item, '$class'})):getPointsInterface(Item)), HowMuch, erlang:get({'VectorExplosionGenerator':getInstance(), 'RANDOM'})) end)('VectorExplosionGenerator':getInstance()),
            NewPoints = 'Points':new(),
            (erlang:get({NewPoints, '$class'})):addPoints(NewPoints, BasicArrayList),
            (erlang:get({Item, '$class'})):setPointsInterface(Item, NewPoints),
            AngleDelta = (fun(Target_N72451) -> (erlang:get({Target_N72451, '$class'})):getNextRandomAngle(Target_N72451, HowMuch) end)('RandomRotationFactory':getInstance()),
            (erlang:get({Item, '$class'})):setAngle(Item, AngleDelta)
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):repaint(This);
explode(This, Argument1, Argument2) ->
    'JPanel':explode(This, Argument1, Argument2).

% throws Exception
mirror(This) ->
        Width = (fun(Target_N72690) -> (erlang:get({Target_N72690, '$class'})):getWidth(Target_N72690) end)((erlang:get({This, '$class'})):getCanvasDimension(This)),
        GraphicItemArray = (fun(Target_N72739) -> (erlang:get({Target_N72739, '$class'})):toArray(Target_N72739) end)((fun(Target_N72746) -> (erlang:get({Target_N72746, '$class'})):keySet(Target_N72746) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This))),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (fun(Target_N72859) -> (erlang:get({Target_N72859, '$class'})):get(Target_N72859, array:get(Index, GraphicItemArray)) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
            BasicArrayList = (fun(Target_N72937) -> (erlang:get({Target_N72937, '$class'})):getInstance(Target_N72937, (fun(Target_N72962) -> (erlang:get({Target_N72962, '$class'})):getPoints(Target_N72962) end)((erlang:get({Item, '$class'})):getPointsInterface(Item)), Width) end)('VectorMirrorGenerator':getInstance()),
            NewPoints = 'Points':new(),
            (erlang:get({NewPoints, '$class'})):addPoints(NewPoints, BasicArrayList),
            (erlang:get({Item, '$class'})):setPointsInterface(Item, NewPoints)
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):repaint(This).

% throws Exception
center(This) ->
        (fun(Target_N73233) -> (erlang:get({Target_N73233, '$class'})):transform(Target_N73233, (erlang:get({This, '$class'})):getGraphicItemHashMap(This)) end)('VectorCenterGenerator':new()),
        (erlang:get({This, '$class'})):repaint(This).

setNewTool(This) ->
        try
            (fun(Target_N73330) -> (erlang:get({Target_N73330, '$class'})):setStatus(Target_N73330, "Tool Selected") end)('StatusFactory':getInstance()),
            erlang:put({This, selectedTool}, (fun(Target_N73380) -> (erlang:get({Target_N73380, '$class'})):getInstance(Target_N73380, This) end)((fun(Target_N73387) -> (erlang:get({Target_N73387, '$class'})):getSelectedToolFactory(Target_N73387) end)('ToolFactory':getInstance()))),
            NewNode = (fun(Target_N73435) -> (erlang:get({Target_N73435, '$class'})):getTreeNode(Target_N73435) end)(erlang:get({This, selectedTool})),
            (fun(Target_N73477) -> (erlang:get({Target_N73477, '$class'})):put(Target_N73477, NewNode, erlang:get({This, selectedTool})) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
            (fun(Target_N73522) -> (erlang:get({Target_N73522, '$class'})):add(Target_N73522, NewNode) end)(erlang:get({This, canvasTreeNode})),
            case ((erlang:get({This, '$class'})):getSelectedTool(This) =:= undefined) of
                true ->
                erlang:error({'GraphicsException', "No Tool Selected", This, "setSelectedTool"});
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.

% throws Exception
duplicateGraphicItem(This, GraphicItem) ->
        GraphicItemClone = (erlang:get({GraphicItem, '$class'})):duplicate(GraphicItem),
        (fun(Target_N73722) -> (erlang:get({Target_N73722, '$class'})):put(Target_N73722, (erlang:get({GraphicItemClone, '$class'})):getTreeNode(GraphicItemClone), GraphicItemClone) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
        (fun(Target_N73772) -> (erlang:get({Target_N73772, '$class'})):add(Target_N73772, (erlang:get({GraphicItemClone, '$class'})):getTreeNode(GraphicItemClone)) end)(erlang:get({This, canvasTreeNode})).

% throws Exception
duplicateGraphicItemHashMap(This, HashMap) ->
        MutableTreeNodeArray = (fun(Target_N73885) -> (erlang:get({Target_N73885, '$class'})):toArray(Target_N73885) end)((erlang:get({HashMap, '$class'})):keySet(HashMap)),
        Size = array:size(MutableTreeNodeArray),
        lists:foreach(fun(Index) ->
            TreeNode = array:get(Index, MutableTreeNodeArray),
            GraphicItem = (erlang:get({HashMap, '$class'})):get(HashMap, TreeNode),
            (erlang:get({This, '$class'})):duplicateGraphicItem(This, GraphicItem)
        end, lists:seq(0, Size - 1)).

getGraphicItemHashMap(This) ->
        erlang:get({This, graphicItemHashMap}).

getXPixelsPerWorkAreaPixel(This) ->
        try
        X = allbinary_java:divide(((fun(Target_N74321) -> (erlang:get({Target_N74321, '$class'})):getX(Target_N74321) end)(erlang:get({(erlang:get({This, '$class'})):getGrid(This), grid})) * (((erlang:get({This, '$class'})):getWidth(This) - 10))), (fun(Target_N74373) -> (erlang:get({Target_N74373, '$class'})):getWidth(Target_N74373) end)((erlang:get({This, '$class'})):getCanvasDimension(This))),
        case ((fun(Target_N74416) -> (erlang:get({Target_N74416, '$class'})):getZoom(Target_N74416) end)((erlang:get({This, '$class'})):getGrid(This)) =:= 1) of
            true ->
            throw({'$return', 1});
            false ->
            throw({'$return', X})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getYPixelsPerWorkAreaPixel(This) ->
        try
        Y = allbinary_java:divide(((fun(Target_N74520) -> (erlang:get({Target_N74520, '$class'})):getY(Target_N74520) end)(erlang:get({(erlang:get({This, '$class'})):getGrid(This), grid})) * (((erlang:get({This, '$class'})):getHeight(This) - 10))), (fun(Target_N74572) -> (erlang:get({Target_N74572, '$class'})):getHeight(Target_N74572) end)((erlang:get({This, '$class'})):getCanvasDimension(This))),
        case ((fun(Target_N74611) -> (erlang:get({Target_N74611, '$class'})):getZoom(Target_N74611) end)((erlang:get({This, '$class'})):getGrid(This)) =:= 1) of
            true ->
            throw({'$return', 1});
            false ->
            throw({'$return', Y})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getSelectedTool(This) ->
        erlang:get({This, selectedTool}).

drawItems(This, Graphics) ->
        AngleDouble = erlang:get({This, angle}),
        GraphicItemArray = (fun(Target_N74812) -> (erlang:get({Target_N74812, '$class'})):toArray(Target_N74812) end)((fun(Target_N74819) -> (erlang:get({Target_N74819, '$class'})):keySet(Target_N74819) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This))),
        Size = array:size(GraphicItemArray),
        lists:foreach(fun(Index) ->
            Item = (fun(Target_N74932) -> (erlang:get({Target_N74932, '$class'})):get(Target_N74932, array:get(Index, GraphicItemArray)) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
            (erlang:get({Item, '$class'})):paint(Item, Graphics, AngleDouble, (erlang:get({This, '$class'})):getCanvasDimension(This), (erlang:get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This))
        end, lists:seq(0, Size - 1)).

drawGrid(This, Graphics) ->
        XAdjust = allbinary_java:divide((((erlang:get({This, '$class'})):getWidth(This) rem (erlang:get({This, '$class'})):getXPixelsPerWorkAreaPixel(This))), 2),
        YAdjust = allbinary_java:divide((((erlang:get({This, '$class'})):getHeight(This) rem (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This))), 2),
        XLeft = XAdjust,
        YUpper = YAdjust,
        XRight = ((erlang:get({This, '$class'})):getWidth(This) - XAdjust),
        YLower = ((erlang:get({This, '$class'})):getHeight(This) - YAdjust),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get(allbinary_java:static_key('CanvasJPanel', gridColor))),
        lists:foreach(fun(Value) ->
            (erlang:get({Graphics, '$class'})):drawLine(Graphics, XLeft, Value, XRight, Value)
        end, lists:seq(YAdjust, ((erlang:get({This, '$class'})):getHeight(This) - YAdjust), (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This))),
        lists:foreach(fun(Value) ->
            (erlang:get({Graphics, '$class'})):drawLine(Graphics, Value, YUpper, Value, YLower)
        end, lists:seq(XAdjust, ((erlang:get({This, '$class'})):getWidth(This) - XAdjust), (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This))).

paint(This, Graphics) ->
        try
            case erlang:get({(erlang:get({This, '$class'})):getGrid(This), isChanged}) of
                true ->
                (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get(allbinary_java:static_key('CanvasJPanel', backgroundColor))),
                (erlang:get({Graphics, '$class'})):fillRect(Graphics, 0, 0, (erlang:get({This, '$class'})):getWidth(This), (erlang:get({This, '$class'})):getHeight(This)),
                case ((((fun(Target_N76004) -> (erlang:get({Target_N76004, '$class'})):getZoom(Target_N76004) end)((erlang:get({This, '$class'})):getGrid(This)) > 2) andalso erlang:get({(erlang:get({This, '$class'})):getGrid(This), isGridOn})) andalso erlang:get({(erlang:get({This, '$class'})):getGrid(This), isGridPossible})) of
                    true ->
                    (erlang:get({This, '$class'})):setDefaultGrid(This),
                    (erlang:get({This, '$class'})):drawGrid(This, Graphics);
                    false -> ok
                end,
                (erlang:get({This, '$class'})):drawItems(This, Graphics),
                (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N76167) -> (erlang:get({Target_N76167, '$class'})):toString(Target_N76167) end)((erlang:get({This, '$class'})):getAngle(This)), ((erlang:get({This, '$class'})):getWidth(This) - 75), ((erlang:get({This, '$class'})):getHeight(This) - 15)),
                erlang:put({erlang:get({This, grid}), isChanged}, false);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.

repaint(This) ->
        case (erlang:get({This, grid}) =/= undefined) of
            true ->
            erlang:put({erlang:get({This, grid}), isChanged}, true);
            false -> ok
        end,
        'JPanel':repaint(This).

% throws Exception
toDom(This) ->
        (fun(Target_N76459) -> (erlang:get({Target_N76459, '$class'})):toDom(Target_N76459) end)('CanvasDom':new(This)).

changed(This) ->
        erlang:put({erlang:get({This, grid}), isChanged}, true).

mouseClicked(This, MouseEvent) ->
        (fun(Target_N76587) -> (erlang:get({Target_N76587, '$class'})):setStatusNoLog(Target_N76587, (erlang:get({'MouseStrings':getInstance(), 'MOUSE_CLICKED_LABEL'}) + (erlang:get({This, '$class'})):logMouseEvent(This, MouseEvent))) end)('StatusFactory':getInstance()),
        case (((erlang:get({This, '$class'})):getSelectedTool(This) =/= undefined) andalso (fun(Target_N76692) -> (erlang:get({Target_N76692, '$class'})):isActive(Target_N76692) end)((erlang:get({This, '$class'})):getSelectedTool(This))) of
            true ->
            erlang:put({local, ?MODULE, 'N76576', graphicItem}, (erlang:get({This, '$class'})):getSelectedTool(This)),
            (fun(Target_N76906) -> (erlang:get({Target_N76906, '$class'})):mouseClicked(Target_N76906, MouseEvent, (erlang:get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This)) end)(erlang:get({local, ?MODULE, 'N76576', graphicItem}));
            false ->
            (erlang:get({This, '$class'})):setNewTool(This),
            erlang:put({local, ?MODULE, 'N76576', graphicItem}, (erlang:get({This, '$class'})):getSelectedTool(This)),
            case (erlang:get({local, ?MODULE, 'N76576', graphicItem}) =/= undefined) of
                true ->
                (fun(Target_N76801) -> (erlang:get({Target_N76801, '$class'})):mouseClicked(Target_N76801, MouseEvent, (erlang:get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This)) end)(erlang:get({local, ?MODULE, 'N76576', graphicItem}));
                false -> ok
            end
        end,
        erlang:put({erlang:get({This, grid}), isChanged}, true),
        (erlang:get({This, '$class'})):repaint(This),
        (fun(Target_N77013) -> (erlang:get({Target_N77013, '$class'})):updateTree(Target_N77013) end)(erlang:get({This, workAreaJTreeJPanel})),
        (fun(Target_N77036) -> (erlang:get({Target_N77036, '$class'})):expand(Target_N77036) end)(erlang:get({This, workAreaJTreeJPanel})),
        (fun(Target_N77059) -> (erlang:get({Target_N77059, '$class'})):repaint(Target_N77059) end)(erlang:get({This, workAreaJTreeJPanel})).

mouseEntered(This, MouseEvent) ->
        (fun(Target_N77127) -> (erlang:get({Target_N77127, '$class'})):setStatusNoLog(Target_N77127, (erlang:get({This, '$class'})):logMouseEvent(This, MouseEvent)) end)('StatusFactory':getInstance()).

mouseExited(This, MouseEvent) ->
        (fun(Target_N77225) -> (erlang:get({Target_N77225, '$class'})):setStatusNoLog(Target_N77225, (erlang:get({This, '$class'})):logMouseEvent(This, MouseEvent)) end)('StatusFactory':getInstance()).

mousePressed(This, MouseEvent) ->
        (fun(Target_N77323) -> (erlang:get({Target_N77323, '$class'})):setStatusNoLog(Target_N77323, (erlang:get({'MouseStrings':getInstance(), 'MOUSE_PRESSED_LABEL'}) + (erlang:get({This, '$class'})):logMouseEvent(This, MouseEvent))) end)('StatusFactory':getInstance()),
        case ((erlang:get({This, '$class'})):getSelectedTool(This) =/= undefined) of
            true ->
            GraphicItem = (erlang:get({This, '$class'})):getSelectedTool(This),
            (erlang:get({GraphicItem, '$class'})):mousePressed(GraphicItem, MouseEvent, (erlang:get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This));
            false -> ok
        end,
        (erlang:get({This, '$class'})):requestFocus(This),
        erlang:put({erlang:get({This, grid}), isChanged}, true),
        (erlang:get({This, '$class'})):repaint(This).

mouseReleased(This, MouseEvent) ->
        (fun(Target_N77637) -> (erlang:get({Target_N77637, '$class'})):setStatusNoLog(Target_N77637, (erlang:get({'MouseStrings':getInstance(), 'MOUSE_RELEASED_LABEL'}) + (erlang:get({This, '$class'})):logMouseEvent(This, MouseEvent))) end)('StatusFactory':getInstance()),
        GraphicItem = (erlang:get({This, '$class'})):getSelectedTool(This),
        case (GraphicItem =/= undefined) of
            true ->
            (erlang:get({GraphicItem, '$class'})):mouseReleased(GraphicItem, MouseEvent, (erlang:get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This));
            false -> ok
        end,
        (erlang:get({This, '$class'})):requestFocus(This),
        erlang:put({erlang:get({This, grid}), isChanged}, true),
        (erlang:get({This, '$class'})):repaint(This).

mouseDragged(This, MouseEvent) ->
        (fun(Target_N77948) -> (erlang:get({Target_N77948, '$class'})):setStatusNoLog(Target_N77948, (erlang:get({'MouseStrings':getInstance(), 'MOUSE_DRAGGED_LABEL'}) + (erlang:get({This, '$class'})):logMouseEvent(This, MouseEvent))) end)('StatusFactory':getInstance()),
        GraphicItem = (erlang:get({This, '$class'})):getSelectedTool(This),
        case (GraphicItem =/= undefined) of
            true ->
            (erlang:get({GraphicItem, '$class'})):mouseDragged(GraphicItem, MouseEvent, (erlang:get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This));
            false -> ok
        end,
        (erlang:get({This, '$class'})):requestFocus(This),
        erlang:put({erlang:get({This, grid}), isChanged}, true),
        (erlang:get({This, '$class'})):repaint(This).

mouseMoved(This, MouseEvent) ->
        (fun(Target_N78259) -> (erlang:get({Target_N78259, '$class'})):setStatusNoLog(Target_N78259, (erlang:get({'MouseStrings':getInstance(), 'MOUSE_MOVED_LABEL'}) + (erlang:get({This, '$class'})):logMouseEvent(This, MouseEvent))) end)('StatusFactory':getInstance()),
        case (((erlang:get({This, '$class'})):getSelectedTool(This) =/= undefined) andalso (fun(Target_N78364) -> (erlang:get({Target_N78364, '$class'})):isActive(Target_N78364) end)((erlang:get({This, '$class'})):getSelectedTool(This))) of
            true ->
            GraphicItem = (erlang:get({This, '$class'})):getSelectedTool(This),
            (erlang:get({GraphicItem, '$class'})):mouseMoved(GraphicItem, MouseEvent, (erlang:get({This, '$class'})):getXPixelsPerWorkAreaPixel(This), (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This));
            false -> ok
        end,
        (erlang:get({This, '$class'})):requestFocus(This),
        erlang:put({erlang:get({This, grid}), isChanged}, true),
        (erlang:get({This, '$class'})):repaint(This).

logMouseEvent(This, MouseEvent) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PositionStrings':getInstance(), 'X_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(allbinary_java:divide((erlang:get({MouseEvent, '$class'})):getX(MouseEvent), (erlang:get({This, '$class'})):getXPixelsPerWorkAreaPixel(This)))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PositionStrings':getInstance(), 'Y_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(allbinary_java:divide((erlang:get({MouseEvent, '$class'})):getY(MouseEvent), (erlang:get({This, '$class'})):getYPixelsPerWorkAreaPixel(This)))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

keyPressed(This, KeyEvent) ->
        (fun(Target_N78967) -> (erlang:get({Target_N78967, '$class'})):setStatus(Target_N78967, "Key Pressed") end)('StatusFactory':getInstance()),
        try
            GraphicItemArray = (fun(Target_N79025) -> (erlang:get({Target_N79025, '$class'})):toArray(Target_N79025) end)((fun(Target_N79032) -> (erlang:get({Target_N79032, '$class'})):keySet(Target_N79032) end)(erlang:get({This, graphicItemHashMap}))),
            Size = array:size(GraphicItemArray),
            lists:foreach(fun(Index) ->
                GraphicItemInterface = (fun(Target_N79141) -> (erlang:get({Target_N79141, '$class'})):get(Target_N79141, array:get(Index, GraphicItemArray)) end)(erlang:get({This, graphicItemHashMap})),
                KeyCode = (erlang:get({KeyEvent, '$class'})):getKeyCode(KeyEvent),
                case (erlang:get({GraphicItemInterface, '$class'})):isActive(GraphicItemInterface) of
                    true ->
                    case (KeyCode =:= erlang:get({KeyEvent, 'VK_UP'})) of
                        true ->
                        (erlang:get({GraphicItemInterface, '$class'})):translate(GraphicItemInterface, 0, (-1));
                        false ->
                        case (KeyCode =:= erlang:get({KeyEvent, 'VK_DOWN'})) of
                        true ->
                        (erlang:get({GraphicItemInterface, '$class'})):translate(GraphicItemInterface, 0, 1);
                        false ->
                        case (KeyCode =:= erlang:get({KeyEvent, 'VK_LEFT'})) of
                        true ->
                        (erlang:get({GraphicItemInterface, '$class'})):translate(GraphicItemInterface, (-1), 0);
                        false ->
                        case (KeyCode =:= erlang:get({KeyEvent, 'VK_RIGHT'})) of
                        true ->
                        (erlang:get({GraphicItemInterface, '$class'})):translate(GraphicItemInterface, 1, 0);
                        false -> ok
                    end
                    end
                    end
                    end;
                    false -> ok
                end
            end, lists:seq(0, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N79699) -> (erlang:get({Target_N79699, '$class'})):put(Target_N79699, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'KEY_PRESSED'}), E) end)(erlang:get({This, logUtil}))
        end,
        case (((erlang:get({This, '$class'})):getSelectedTool(This) =/= undefined) andalso (fun(Target_N79816) -> (erlang:get({Target_N79816, '$class'})):isActive(Target_N79816) end)((erlang:get({This, '$class'})):getSelectedTool(This))) of
            true ->
            (fun(Target_N79866) -> (erlang:get({Target_N79866, '$class'})):setStatus(Target_N79866, "Key Pressed for Tool") end)('StatusFactory':getInstance()),
            GraphicItem = (erlang:get({This, '$class'})):getSelectedTool(This),
            (erlang:get({GraphicItem, '$class'})):keyPressed(GraphicItem, KeyEvent);
            false ->
            (erlang:get({This, '$class'})):setNewTool(This)
        end,
        erlang:put({erlang:get({This, grid}), isChanged}, true),
        (erlang:get({This, '$class'})):repaint(This).

keyReleased(This, KeyEvent) ->
        ok.

keyTyped(This, KeyEvent) ->
        ok.

delete(This, Evt) ->
        (fun(Target_N80147) -> (erlang:get({Target_N80147, '$class'})):remove(Target_N80147, (erlang:get({Evt, '$class'})):getTreeNode(Evt)) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
        (fun(Target_N80189) -> (erlang:get({Target_N80189, '$class'})):updateTree(Target_N80189) end)(erlang:get({This, workAreaJTreeJPanel})),
        (fun(Target_N80212) -> (erlang:get({Target_N80212, '$class'})):expand(Target_N80212) end)(erlang:get({This, workAreaJTreeJPanel})),
        (fun(Target_N80235) -> (erlang:get({Target_N80235, '$class'})):repaint(Target_N80235) end)(erlang:get({This, workAreaJTreeJPanel})).

deselect(This, Evt) ->
        GraphicItemInterface = (fun(Target_N80314) -> (erlang:get({Target_N80314, '$class'})):get(Target_N80314, (erlang:get({Evt, '$class'})):getTreeNode(Evt)) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
        case (GraphicItemInterface =/= undefined) of
            true ->
            (erlang:get({GraphicItemInterface, '$class'})):setColor(GraphicItemInterface, erlang:get(allbinary_java:static_key('Color', 'WHITE'))),
            (erlang:get({GraphicItemInterface, '$class'})):deactivate(GraphicItemInterface),
            (fun(Target_N80467) -> (erlang:get({Target_N80467, '$class'})):repaint(Target_N80467) end)(erlang:get({This, workAreaJTreeJPanel}));
            false -> ok
        end.

highlight(This, Evt) ->
        GraphicItemInterface = (fun(Target_N80549) -> (erlang:get({Target_N80549, '$class'})):get(Target_N80549, (erlang:get({Evt, '$class'})):getTreeNode(Evt)) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
        case (GraphicItemInterface =/= undefined) of
            true ->
            (erlang:get({GraphicItemInterface, '$class'})):setColor(GraphicItemInterface, erlang:get(allbinary_java:static_key('Color', 'YELLOW'))),
            (erlang:get({GraphicItemInterface, '$class'})):activate(GraphicItemInterface),
            (fun(Target_N80698) -> (erlang:get({Target_N80698, '$class'})):repaint(Target_N80698) end)(erlang:get({This, workAreaJTreeJPanel}));
            false -> ok
        end.

% throws Exception
duplicate(This) ->
        NewCanvasJPanel = 'CanvasJPanel':new(erlang:get({This, workAreaJTreeJPanel}), (erlang:get({This, '$class'})):getSize(This), (fun(Target_N80812) -> (erlang:get({Target_N80812, '$class'})):getWidth(Target_N80812) end)((erlang:get({This, '$class'})):getCanvasDimension(This)), (fun(Target_N80831) -> (erlang:get({Target_N80831, '$class'})):getHeight(Target_N80831) end)((erlang:get({This, '$class'})):getCanvasDimension(This))),
        (erlang:get({NewCanvasJPanel, '$class'})):setGrid(NewCanvasJPanel, (fun(Target_N80888) -> (erlang:get({Target_N80888, '$class'})):getGrid(Target_N80888) end)((erlang:get({This, '$class'})):getGrid(This))),
        (erlang:get({NewCanvasJPanel, '$class'})):setAngle(NewCanvasJPanel, (erlang:get({This, '$class'})):getAngle(This)),
        (erlang:get({NewCanvasJPanel, '$class'})):duplicateGraphicItemHashMap(NewCanvasJPanel, (erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
        (fun(Target_N80981) -> (erlang:get({Target_N80981, '$class'})):updateTree(Target_N80981) end)(erlang:get({This, workAreaJTreeJPanel})),
        (fun(Target_N81004) -> (erlang:get({Target_N81004, '$class'})):expand(Target_N81004) end)(erlang:get({This, workAreaJTreeJPanel})),
        (fun(Target_N81027) -> (erlang:get({Target_N81027, '$class'})):repaint(Target_N81027) end)(erlang:get({This, workAreaJTreeJPanel})),
        NewCanvasJPanel.

% throws Exception
duplicate(This, Event) ->
        TreeNode = (erlang:get({Event, '$class'})):getTreeNode(Event),
        GraphicItem = (fun(Target_N81157) -> (erlang:get({Target_N81157, '$class'})):get(Target_N81157, TreeNode) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
        case (GraphicItem =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):duplicateGraphicItem(This, GraphicItem),
            (fun(Target_N81265) -> (erlang:get({Target_N81265, '$class'})):updateTree(Target_N81265) end)(erlang:get({This, workAreaJTreeJPanel})),
            (fun(Target_N81288) -> (erlang:get({Target_N81288, '$class'})):expand(Target_N81288) end)(erlang:get({This, workAreaJTreeJPanel})),
            (fun(Target_N81311) -> (erlang:get({Target_N81311, '$class'})):repaint(Target_N81311) end)(erlang:get({This, workAreaJTreeJPanel}));
            false -> ok
        end.

rotate(This, Event) ->
        TreeNode = (erlang:get({Event, '$class'})):getTreeNode(Event),
        GraphicItem = (fun(Target_N81447) -> (erlang:get({Target_N81447, '$class'})):get(Target_N81447, TreeNode) end)((erlang:get({This, '$class'})):getGraphicItemHashMap(This)),
        case (GraphicItem =/= undefined) of
            true ->
            (erlang:get({GraphicItem, '$class'})):addAngle(GraphicItem, (erlang:get({Event, '$class'})):getAngle(Event));
            false -> ok
        end.

getCanvasDimension(This) ->
        erlang:get({This, canvasDimension}).

setCanvasDimension(This, CanvasDimension) ->
        erlang:put({This, canvasDimension}, CanvasDimension).

getGrid(This) ->
        erlang:get({This, grid}).

