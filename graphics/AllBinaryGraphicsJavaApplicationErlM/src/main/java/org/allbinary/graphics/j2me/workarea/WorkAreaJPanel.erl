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
% package org.allbinary.graphics.j2me.workarea
% import java.awt.Component
% import java.awt.Dimension
% import java.awt.GridBagLayout
% import java.util.EventListener
% import java.util.HashMap
% import java.util.LinkedList
% import javax.swing
% import javax.swing.tree.MutableTreeNode
% import org.allbinary.dom.DomHelper
% import org.allbinary.graphics.j2me.StatusFactory
% import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom
% import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService
% import org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel
% import org.allbinary.log.LOGGING
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import java.awt.GridBagConstraints
% import java.awt.GridLayout
% import java.awt.event.KeyAdapter
% import java.awt.event.KeyEvent
% import javax.swing.JPanel

-module('WorkAreaJPanel').
-allbinary_package('org.allbinary.graphics.j2me.workarea').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements WorkAreaJPanelInterface
% implements MyCanvasEventListener
% implements EventListener
% implements Runnable
-allbinary_super(['JPanel']).
-allbinary_implements(['WorkAreaJPanelInterface', 'MyCanvasEventListener', 'EventListener', 'Runnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, document}, undefined),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, canvasJPanelList, undefined),
    allbinary_java:init_field(This, canvasHolderJPanel, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, selectedFrame, 0),
    allbinary_java:init_field(This, propertiesJPanel, undefined),
    allbinary_java:init_field(This, workAreaJTreeJPanel, undefined),
    erlang:put({This, isPlaying}, false),
    allbinary_java:init_field(This, innerJPanel, undefined),
    ok.


new(Name, Dimension, X, Y) when (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Dimension, X, Y),
    This.

'$init'(This, Name, Dimension, X, Y) when (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
    'JPanel':'$init'(This),
    init_fields(This),
        try
            (erlang:get({This, '$class'})):initComponents(This),
            erlang:put({This, name}, Name),
            (erlang:get({This, '$class'})):initMyComponents(This, Dimension),
            erlang:put({This, workAreaJTreeJPanel}, 'WorkAreaJTreeJPanel':new(erlang:get({This, name}))),
            CanvasJPanel = 'CanvasJPanel':new(erlang:get({This, workAreaJTreeJPanel}), (erlang:get({This, '$class'})):getSize(This), X, Y),
            (fun(Target_N66912) -> (erlang:get({Target_N66912, '$class'})):add(Target_N66912, CanvasJPanel) end)(erlang:get({This, canvasJPanelList})),
            erlang:put({This, selectedFrame}, 0),
            (fun(Target_N66970) -> (erlang:get({Target_N66970, '$class'})):set(Target_N66970, erlang:get({This, workAreaJTreeJPanel})) end)(erlang:get({This, propertiesJPanel})),
            (fun(Target_N67007) -> (erlang:get({Target_N67007, '$class'})):add(Target_N67007, CanvasJPanel) end)(erlang:get({This, canvasHolderJPanel}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

new(WorkAreaDom, Dimension) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, WorkAreaDom, Dimension),
    This.

'$init'(This, WorkAreaDom, Dimension) ->
    'JPanel':'$init'(This),
    init_fields(This),
        try
            (erlang:get({This, '$class'})):initComponents(This),
            erlang:put({This, name}, (erlang:get({WorkAreaDom, '$class'})):getName(WorkAreaDom)),
            (erlang:get({This, '$class'})):initMyComponents(This, Dimension),
            CanvasNodeList = (erlang:get({WorkAreaDom, '$class'})):getCanvasNodes(WorkAreaDom),
            NumberOfFrames = (erlang:get({CanvasNodeList, '$class'})):size(CanvasNodeList),
            lists:foreach(fun(Index) ->
                Node = (erlang:get({CanvasNodeList, '$class'})):get(CanvasNodeList, Index),
                CanvasJPanel = 'CanvasJPanel':new(erlang:get({This, workAreaJTreeJPanel}), (erlang:get({This, '$class'})):getSize(This), 'CanvasDom':new(Node)),
                (fun(Target_N67523) -> (erlang:get({Target_N67523, '$class'})):add(Target_N67523, CanvasJPanel) end)(erlang:get({This, canvasJPanelList}))
            end, lists:seq(0, NumberOfFrames - 1)),
            erlang:put({This, selectedFrame}, 0),
            (fun(Target_N67647) -> (erlang:get({Target_N67647, '$class'})):add(Target_N67647, (erlang:get({This, '$class'})):getCurrentFrame(This)) end)(erlang:get({This, canvasHolderJPanel})),
            (fun(Target_N67696) -> (erlang:get({Target_N67696, '$class'})):set(Target_N67696, erlang:get({This, workAreaJTreeJPanel})) end)(erlang:get({This, propertiesJPanel}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'LOADINGERROR'))) of
                true ->
                (fun(Target_N67788) -> (erlang:get({Target_N67788, '$class'})):put(Target_N67788, "Constructor Error", This, "WorkAreaJPanel", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

initMyComponents(This, Dimension) ->
        erlang:put({This, workAreaJTreeJPanel}, 'WorkAreaJTreeJPanel':new(erlang:get({This, name}))),
        erlang:put({This, canvasHolderJPanel}, 'JPanel':new()),
        (fun(Target_N68018) -> (erlang:get({Target_N68018, '$class'})):setSize(Target_N68018, Dimension) end)(erlang:get({This, canvasHolderJPanel})),
        (fun(Target_N68052) -> (erlang:get({Target_N68052, '$class'})):setLayout(Target_N68052, 'GridLayout':new(1, 1)) end)(erlang:get({This, canvasHolderJPanel})),
        (erlang:get({This, '$class'})):setSize(This, Dimension),
        erlang:put({This, canvasJPanelList}, 'LinkedList':new()),
        GridBagLayout = 'GridBagLayout':new(),
        erlang:put({local, ?MODULE, 'N67929', gridBagConstraints}, 'GridBagConstraints':new()),
        (fun(Target_N68237) -> (erlang:get({Target_N68237, '$class'})):setLayout(Target_N68237, GridBagLayout) end)(erlang:get({This, innerJPanel})),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), gridx}, 0),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), gridy}, 0),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), gridwidth}, 1),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), fill}, erlang:get(allbinary_java:static_key('GridBagConstraints', 'BOTH'))),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), weightx}, 0.05),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), weighty}, 0.05),
        ToolJPanel = 'ToolJPanel':new(),
        (erlang:get({GridBagLayout, '$class'})):setConstraints(GridBagLayout, ToolJPanel, erlang:get({local, ?MODULE, 'N67929', gridBagConstraints})),
        (fun(Target_N68543) -> (erlang:get({Target_N68543, '$class'})):add(Target_N68543, ToolJPanel) end)(erlang:get({This, innerJPanel})),
        erlang:put({local, ?MODULE, 'N67929', gridBagConstraints}, 'GridBagConstraints':new()),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), gridx}, 1),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), gridy}, 0),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), gridwidth}, 6),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), fill}, erlang:get(allbinary_java:static_key('GridBagConstraints', 'BOTH'))),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), weightx}, 1),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), weighty}, 1),
        (erlang:get({GridBagLayout, '$class'})):setConstraints(GridBagLayout, erlang:get({This, canvasHolderJPanel}), erlang:get({local, ?MODULE, 'N67929', gridBagConstraints})),
        (fun(Target_N68838) -> (erlang:get({Target_N68838, '$class'})):add(Target_N68838, erlang:get({This, canvasHolderJPanel})) end)(erlang:get({This, innerJPanel})),
        erlang:put({local, ?MODULE, 'N67929', gridBagConstraints}, 'GridBagConstraints':new()),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), gridx}, 8),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), gridy}, 0),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), gridwidth}, erlang:get(allbinary_java:static_key('GridBagConstraints', 'REMAINDER'))),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), fill}, erlang:get(allbinary_java:static_key('GridBagConstraints', 'BOTH'))),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), weightx}, 0.1),
        erlang:put({erlang:get({local, ?MODULE, 'N67929', gridBagConstraints}), weighty}, 0.1),
        erlang:put({This, propertiesJPanel}, 'PropertiesJPanel':new()),
        (erlang:get({GridBagLayout, '$class'})):setConstraints(GridBagLayout, erlang:get({This, propertiesJPanel}), erlang:get({local, ?MODULE, 'N67929', gridBagConstraints})),
        (fun(Target_N69184) -> (erlang:get({Target_N69184, '$class'})):add(Target_N69184, erlang:get({This, propertiesJPanel})) end)(erlang:get({This, innerJPanel})),
        'MyCanvasEventService':addListener(This).

getCanvasHashMap(This) ->
        CanvasJPanelHashMap = (fun(Target_N69319) -> (erlang:get({Target_N69319, '$class'})):createHashMap(Target_N69319) end)('StdUtil':getInstance()),
        Size = (fun(Target_N69377) -> (erlang:get({Target_N69377, '$class'})):size(Target_N69377) end)(erlang:get({This, canvasJPanelList})),
        lists:foreach(fun(Index) ->
            CanvasJPanel = (fun(Target_N69437) -> (erlang:get({Target_N69437, '$class'})):get(Target_N69437, Index) end)(erlang:get({This, canvasJPanelList})),
            (erlang:get({CanvasJPanelHashMap, '$class'})):put(CanvasJPanelHashMap, (erlang:get({CanvasJPanel, '$class'})):getTreeNode(CanvasJPanel), Index)
        end, lists:seq(0, Size - 1)),
        CanvasJPanelHashMap.

play(This) ->
        erlang:put({This, isPlaying}, true).

stop(This) ->
        erlang:put({This, isPlaying}, false).

isPlaying(This) ->
        erlang:get({This, isPlaying}).

getName(This) ->
        erlang:get({This, name}).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, name}, Value);
setName(This, Argument1) ->
    'JPanel':setName(This, Argument1).

disableCanvas(This) ->
        (fun(Target_N69938) -> (erlang:get({Target_N69938, '$class'})):removeAll(Target_N69938) end)(erlang:get({This, canvasHolderJPanel})).

enableCanvas(This) ->
        (fun(Target_N69986) -> (erlang:get({Target_N69986, '$class'})):add(Target_N69986, (erlang:get({This, '$class'})):getCurrentFrame(This)) end)(erlang:get({This, canvasHolderJPanel})).

deselect(This) ->
        'JPanel':setVisible(This, false).

select(This) ->
        'JPanel':setVisible(This, true),
        case ((fun(Target_N70133) -> (erlang:get({Target_N70133, '$class'})):getComponentCount(Target_N70133) end)(erlang:get({This, canvasHolderJPanel})) =:= 1) of
            true ->
            Component = (fun(Target_N70180) -> (erlang:get({Target_N70180, '$class'})):getComponent(Target_N70180, 0) end)(erlang:get({This, canvasHolderJPanel})),
            case (Component =/= undefined) of
                true ->
                (erlang:get({Component, '$class'})):repaint(Component);
                false -> ok
            end;
            false -> ok
        end.

changeZoom(This, Factor) when is_integer(Factor) ->
        Size = (fun(Target_N70315) -> (erlang:get({Target_N70315, '$class'})):size(Target_N70315) end)(erlang:get({This, canvasJPanelList})),
        lists:foreach(fun(Index) ->
            CanvasJPanel = (fun(Target_N70368) -> (erlang:get({Target_N70368, '$class'})):get(Target_N70368, Index) end)(erlang:get({This, canvasJPanelList})),
            (fun(Target_N70426) -> (erlang:get({Target_N70426, '$class'})):setZoom(Target_N70426, ((fun(Target_N70455) -> (erlang:get({Target_N70455, '$class'})):getZoom(Target_N70455) end)((erlang:get({CanvasJPanel, '$class'})):getGrid(CanvasJPanel)) + Factor)) end)((erlang:get({CanvasJPanel, '$class'})):getGrid(CanvasJPanel))
        end, lists:seq(0, Size - 1));
changeZoom(This, Argument1) ->
    'JPanel':changeZoom(This, Argument1).

getCurrentFrame(This) ->
        (fun(Target_N70608) -> (erlang:get({Target_N70608, '$class'})):get(Target_N70608, erlang:get({This, selectedFrame})) end)(erlang:get({This, canvasJPanelList})).

initDuplicate(This, NewCanvasJPanel) ->
        case (NewCanvasJPanel =/= undefined) of
            true ->
            (fun(Target_N70708) -> (erlang:get({Target_N70708, '$class'})):add(Target_N70708, NewCanvasJPanel) end)(erlang:get({This, canvasJPanelList})),
            (erlang:get({This, '$class'})):select(This, ((fun(Target_N70758) -> (erlang:get({Target_N70758, '$class'})):size(Target_N70758) end)(erlang:get({This, canvasJPanelList})) - 1));
            false -> ok
        end.

% throws Exception
duplicate(This, TreeNode) ->
        CanvasJPanelHashMap = (erlang:get({This, '$class'})):getCanvasHashMap(This),
        case (erlang:get({CanvasJPanelHashMap, '$class'})):containsKey(CanvasJPanelHashMap, TreeNode) of
            true ->
            FrameInteger = (erlang:get({CanvasJPanelHashMap, '$class'})):get(CanvasJPanelHashMap, TreeNode),
            CanvasJPanel = (fun(Target_N70986) -> (erlang:get({Target_N70986, '$class'})):get(Target_N70986, (erlang:get({FrameInteger, '$class'})):intValue(FrameInteger)) end)(erlang:get({This, canvasJPanelList})),
            (erlang:get({This, '$class'})):initDuplicate(This, (erlang:get({CanvasJPanel, '$class'})):duplicate(CanvasJPanel));
            false -> ok
        end
% unreachable Java overload duplicate(MyCanvasEvent evt) has the same guards as an earlier clause
.

% throws Exception
duplicate__LMutableTreeNode_2(This, TreeNode) ->
        CanvasJPanelHashMap = (erlang:get({This, '$class'})):getCanvasHashMap(This),
        case (erlang:get({CanvasJPanelHashMap, '$class'})):containsKey(CanvasJPanelHashMap, TreeNode) of
            true ->
            FrameInteger = (erlang:get({CanvasJPanelHashMap, '$class'})):get(CanvasJPanelHashMap, TreeNode),
            CanvasJPanel = (fun(Target_N70986) -> (erlang:get({Target_N70986, '$class'})):get(Target_N70986, (erlang:get({FrameInteger, '$class'})):intValue(FrameInteger)) end)(erlang:get({This, canvasJPanelList})),
            (erlang:get({This, '$class'})):initDuplicate(This, (erlang:get({CanvasJPanel, '$class'})):duplicate(CanvasJPanel));
            false -> ok
        end.

% throws Exception
duplicate__LMyCanvasEvent_2(This, Evt) ->
        (erlang:get({This, '$class'})):duplicate(This, (erlang:get({Evt, '$class'})):getTreeNode(Evt)).

% throws Exception
autoRotate(This, Increments, TotalAngle) when is_integer(Increments), is_integer(TotalAngle) ->
        IncrementAngle = ((TotalAngle div Increments)),
        lists:foreach(fun(Index) ->
            CanvasJPanel = (erlang:get({This, '$class'})):getCurrentFrame(This),
            NewCanvasJPanel = (erlang:get({CanvasJPanel, '$class'})):duplicate(CanvasJPanel),
            (erlang:get({NewCanvasJPanel, '$class'})):setAngle(NewCanvasJPanel, (IncrementAngle * Index)),
            (erlang:get({This, '$class'})):initDuplicate(This, NewCanvasJPanel)
        end, lists:seq(1, Increments - 1));
autoRotate(This, Argument1, Argument2) ->
    'JPanel':autoRotate(This, Argument1, Argument2).

explodeAll(This) ->
        CanvasJPanel = (erlang:get({This, '$class'})):getCurrentFrame(This),
        (erlang:get({CanvasJPanel, '$class'})):explodeAll(CanvasJPanel).

% throws Exception
autoExplode(This, NumberOfFrames, ExplodeType) when is_integer(NumberOfFrames), is_integer(ExplodeType) ->
        lists:foreach(fun(Index) ->
            CanvasJPanel = (erlang:get({This, '$class'})):getCurrentFrame(This),
            NewCanvasJPanel = (erlang:get({CanvasJPanel, '$class'})):duplicate(CanvasJPanel),
            (erlang:get({NewCanvasJPanel, '$class'})):explode(NewCanvasJPanel, (Index + 1), ExplodeType),
            (erlang:get({This, '$class'})):initDuplicate(This, NewCanvasJPanel)
        end, lists:seq(1, NumberOfFrames - 1));
autoExplode(This, Argument1, Argument2) ->
    'JPanel':autoExplode(This, Argument1, Argument2).

% throws Exception
autoMirror(This) ->
        CanvasJPanel = (erlang:get({This, '$class'})):getCurrentFrame(This),
        NewCanvasJPanel = (erlang:get({CanvasJPanel, '$class'})):duplicate(CanvasJPanel),
        (erlang:get({NewCanvasJPanel, '$class'})):mirror(NewCanvasJPanel),
        (erlang:get({This, '$class'})):initDuplicate(This, NewCanvasJPanel).

select(This, Index) when is_integer(Index) ->
        case (Index < (fun(Target_N72095) -> (erlang:get({Target_N72095, '$class'})):size(Target_N72095) end)(erlang:get({This, canvasJPanelList}))) of
            true ->
            CanvasJPanel = (fun(Target_N72134) -> (erlang:get({Target_N72134, '$class'})):get(Target_N72134, Index) end)(erlang:get({This, canvasJPanelList})),
            case (CanvasJPanel =/= undefined) of
                true ->
                (fun(Target_N72216) -> (erlang:get({Target_N72216, '$class'})):removeAll(Target_N72216) end)(erlang:get({This, canvasHolderJPanel})),
                (fun(Target_N72239) -> (erlang:get({Target_N72239, '$class'})):add(Target_N72239, CanvasJPanel) end)(erlang:get({This, canvasHolderJPanel})),
                erlang:put({This, selectedFrame}, Index),
                (erlang:get({CanvasJPanel, '$class'})):changed(CanvasJPanel),
                (fun(Target_N72321) -> (erlang:get({Target_N72321, '$class'})):repaint(Target_N72321) end)(erlang:get({This, canvasHolderJPanel})),
                (erlang:get({CanvasJPanel, '$class'})):repaint(CanvasJPanel);
                false -> ok
            end;
            false -> ok
        end;
select(This, TreeNode) ->
        CanvasJPanelHashMap = (erlang:get({This, '$class'})):getCanvasHashMap(This),
        FrameInteger = (erlang:get({CanvasJPanelHashMap, '$class'})):get(CanvasJPanelHashMap, TreeNode),
        case (FrameInteger =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):select(This, (erlang:get({FrameInteger, '$class'})):intValue(FrameInteger));
            false -> ok
        end
% unreachable Java overload select(MyCanvasEvent evt) has the same guards as an earlier clause
.

select__I(This, Index) when is_integer(Index) ->
        case (Index < (fun(Target_N72095) -> (erlang:get({Target_N72095, '$class'})):size(Target_N72095) end)(erlang:get({This, canvasJPanelList}))) of
            true ->
            CanvasJPanel = (fun(Target_N72134) -> (erlang:get({Target_N72134, '$class'})):get(Target_N72134, Index) end)(erlang:get({This, canvasJPanelList})),
            case (CanvasJPanel =/= undefined) of
                true ->
                (fun(Target_N72216) -> (erlang:get({Target_N72216, '$class'})):removeAll(Target_N72216) end)(erlang:get({This, canvasHolderJPanel})),
                (fun(Target_N72239) -> (erlang:get({Target_N72239, '$class'})):add(Target_N72239, CanvasJPanel) end)(erlang:get({This, canvasHolderJPanel})),
                erlang:put({This, selectedFrame}, Index),
                (erlang:get({CanvasJPanel, '$class'})):changed(CanvasJPanel),
                (fun(Target_N72321) -> (erlang:get({Target_N72321, '$class'})):repaint(Target_N72321) end)(erlang:get({This, canvasHolderJPanel})),
                (erlang:get({CanvasJPanel, '$class'})):repaint(CanvasJPanel);
                false -> ok
            end;
            false -> ok
        end.

select__LMutableTreeNode_2(This, TreeNode) ->
        CanvasJPanelHashMap = (erlang:get({This, '$class'})):getCanvasHashMap(This),
        FrameInteger = (erlang:get({CanvasJPanelHashMap, '$class'})):get(CanvasJPanelHashMap, TreeNode),
        case (FrameInteger =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):select(This, (erlang:get({FrameInteger, '$class'})):intValue(FrameInteger));
            false -> ok
        end.

select__LMyCanvasEvent_2(This, Evt) ->
        (erlang:get({This, '$class'})):select(This, (erlang:get({Evt, '$class'})):getTreeNode(Evt)),
        (fun(Target_N74696) -> (erlang:get({Target_N74696, '$class'})):setStatus(Target_N74696, "Frame Selected") end)('StatusFactory':getInstance()).


getDocument() ->
        erlang:get(allbinary_java:static_key('WorkAreaJPanel', document)).

% throws Exception
toDocument(This) ->
        erlang:put(allbinary_java:static_key('WorkAreaJPanel', document), (fun(Target_N72703) -> (erlang:get({Target_N72703, '$class'})):createDocument(Target_N72703) end)('DomHelper':getInstance())),
        WorkAreaNode = (fun(Target_N72740) -> (erlang:get({Target_N72740, '$class'})):createElement(Target_N72740, erlang:get(allbinary_java:static_key('WorkAreaDom', 'WORKAREA'))) end)(erlang:get(allbinary_java:static_key('WorkAreaJPanel', document))),
        NameNode = (fun(Target_N72810) -> (erlang:get({Target_N72810, '$class'})):createElement(Target_N72810, erlang:get(allbinary_java:static_key('WorkAreaDom', 'NAME'))) end)(erlang:get(allbinary_java:static_key('WorkAreaJPanel', document))),
        NameTextNode = (fun(Target_N72880) -> (erlang:get({Target_N72880, '$class'})):createTextNode(Target_N72880, erlang:get({This, name})) end)(erlang:get(allbinary_java:static_key('WorkAreaJPanel', document))),
        (erlang:get({NameNode, '$class'})):appendChild(NameNode, NameTextNode),
        FramesNode = (fun(Target_N72976) -> (erlang:get({Target_N72976, '$class'})):createElement(Target_N72976, erlang:get(allbinary_java:static_key('WorkAreaDom', 'FRAMES'))) end)(erlang:get(allbinary_java:static_key('WorkAreaJPanel', document))),
        Size = (fun(Target_N73053) -> (erlang:get({Target_N73053, '$class'})):size(Target_N73053) end)(erlang:get({This, canvasJPanelList})),
        lists:foreach(fun(Index) ->
            CanvasJPanel = (fun(Target_N73106) -> (erlang:get({Target_N73106, '$class'})):get(Target_N73106, Index) end)(erlang:get({This, canvasJPanelList})),
            (erlang:get({FramesNode, '$class'})):appendChild(FramesNode, (erlang:get({CanvasJPanel, '$class'})):toDom(CanvasJPanel))
        end, lists:seq(0, Size - 1)),
        (erlang:get({WorkAreaNode, '$class'})):appendChild(WorkAreaNode, NameNode),
        (erlang:get({WorkAreaNode, '$class'})):appendChild(WorkAreaNode, FramesNode),
        (fun(Target_N73331) -> (erlang:get({Target_N73331, '$class'})):appendChild(Target_N73331, WorkAreaNode) end)(erlang:get(allbinary_java:static_key('WorkAreaJPanel', document))),
        erlang:get(allbinary_java:static_key('WorkAreaJPanel', document)).

initComponents(This) ->
        erlang:put({This, innerJPanel}, 'JPanel':new()),
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new(1, 1)),
        (fun(Target_N73493) -> (erlang:get({Target_N73493, '$class'})):addKeyListener(Target_N73493, 'KeyAdapter':new() % Java anonymous class body: implement it as a module
%             ok % keyTyped
%             ok % keyPressed
%             ok % keyReleased
) end)(erlang:get({This, innerJPanel})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, innerJPanel})).

innerJPanelKeyReleased(This, Evt) ->
        (fun(Target_N73799) -> (erlang:get({Target_N73799, '$class'})):setStatus(Target_N73799, "Key Pressed1") end)('StatusFactory':getInstance()).

innerJPanelKeyPressed(This, Evt) ->
        (fun(Target_N73901) -> (erlang:get({Target_N73901, '$class'})):setStatus(Target_N73901, "Key Pressed2") end)('StatusFactory':getInstance()).

innerJPanelKeyTyped(This, Evt) ->
        (fun(Target_N74003) -> (erlang:get({Target_N74003, '$class'})):setStatus(Target_N74003, "Key Pressed3") end)('StatusFactory':getInstance()).

keyPressed(This, KeyEvent) ->
        (fun(Target_N74105) -> (erlang:get({Target_N74105, '$class'})):keyPressed(Target_N74105, KeyEvent) end)((erlang:get({This, '$class'})):getCurrentFrame(This)).

keyReleased(This, KeyEvent) ->
        ok.

keyTyped(This, KeyEvent) ->
        ok.

delete(This, Evt) ->
        CanvasJPanelHashMap = (erlang:get({This, '$class'})):getCanvasHashMap(This),
        case (erlang:get({CanvasJPanelHashMap, '$class'})):containsKey(CanvasJPanelHashMap, (erlang:get({Evt, '$class'})):getTreeNode(Evt)) of
            true ->
            (fun(Target_N74351) -> (erlang:get({Target_N74351, '$class'})):removeAll(Target_N74351) end)(erlang:get({This, canvasHolderJPanel})),
            FrameInt = (erlang:get({CanvasJPanelHashMap, '$class'})):get(CanvasJPanelHashMap, (erlang:get({Evt, '$class'})):getTreeNode(Evt)),
            (fun(Target_N74448) -> (erlang:get({Target_N74448, '$class'})):remove(Target_N74448, (erlang:get({FrameInt, '$class'})):intValue(FrameInt)) end)(erlang:get({This, canvasJPanelList})),
            (erlang:get({This, '$class'})):select(This, (erlang:get({FrameInt, '$class'})):intValue(FrameInt));
            false -> ok
        end.



rotate(This, Evt) ->
        CanvasJPanelHashMap = (erlang:get({This, '$class'})):getCanvasHashMap(This),
        TreeNode = (erlang:get({Evt, '$class'})):getTreeNode(Evt),
        FrameInt = (erlang:get({CanvasJPanelHashMap, '$class'})):get(CanvasJPanelHashMap, (erlang:get({Evt, '$class'})):getTreeNode(Evt)),
        CanvasJPanel = (fun(Target_N74942) -> (erlang:get({Target_N74942, '$class'})):get(Target_N74942, (erlang:get({FrameInt, '$class'})):intValue(FrameInt)) end)(erlang:get({This, canvasJPanelList})),
        case (CanvasJPanel =/= undefined) of
            true ->
            (erlang:get({CanvasJPanel, '$class'})):addAngle(CanvasJPanel, (erlang:get({Evt, '$class'})):getAngle(Evt)),
            (erlang:get({This, '$class'})):select(This, (erlang:get({FrameInt, '$class'})):intValue(FrameInt));
            false -> ok
        end,
        (fun(Target_N75108) -> (erlang:get({Target_N75108, '$class'})):setStatus(Target_N75108, "Canvas Rotated") end)('StatusFactory':getInstance()).

explode(This, Evt) ->
        (erlang:get({This, '$class'})):explodeAll(This).

% throws Exception
autoExplode(This, Evt) ->
        (erlang:get({This, '$class'})):autoExplode(This, 10, 0).

% throws Exception
center(This) ->
        CanvasJPanel = (erlang:get({This, '$class'})):getCurrentFrame(This),
        (erlang:get({CanvasJPanel, '$class'})):center(CanvasJPanel).

% throws Exception
center(This, Evt) ->
        (erlang:get({This, '$class'})):center(This).

run(This) ->
        try
            (fun Loop() -> case true of true ->
                case (erlang:get({This, '$class'})):isPlaying(This) of
                    true ->
                    Size = (fun(Target_N75591) -> (erlang:get({Target_N75591, '$class'})):size(Target_N75591) end)(erlang:get({This, canvasJPanelList})),
                    try lists:foreach(fun(Index) ->
                        case (not (erlang:get({This, '$class'})):isPlaying(This)) of
                            true ->
                            throw('$break');
                            false -> ok
                        end,
                        (erlang:get({This, '$class'})):select(This, Index),
                        timer:sleep(100)
                    end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end;
                    false ->
                    timer:sleep(500)
                end,
                timer:sleep(250),
                Loop();
            false -> ok end end)()
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.

