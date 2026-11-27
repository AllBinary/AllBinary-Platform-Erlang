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
% import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface
% import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel
% import org.allbinary.graphics.j2me.workarea.WorkAreaDom
% import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel.WorkAreaJPanel_Anon_initComponents_1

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
            (fun(Target_N67003) -> (erlang:get({Target_N67003, '$class'})):add(Target_N67003, CanvasJPanel) end)(erlang:get({This, canvasJPanelList})),
            erlang:put({This, selectedFrame}, 0),
            (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):set(Target_N67061, erlang:get({This, workAreaJTreeJPanel})) end)(erlang:get({This, propertiesJPanel})),
            (fun(Target_N67098) -> (erlang:get({Target_N67098, '$class'})):add(Target_N67098, CanvasJPanel) end)(erlang:get({This, canvasHolderJPanel}))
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
                (fun(Target_N67614) -> (erlang:get({Target_N67614, '$class'})):add(Target_N67614, CanvasJPanel) end)(erlang:get({This, canvasJPanelList}))
            end, lists:seq(0, NumberOfFrames - 1)),
            erlang:put({This, selectedFrame}, 0),
            (fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):add(Target_N67738, (erlang:get({This, '$class'})):getCurrentFrame(This)) end)(erlang:get({This, canvasHolderJPanel})),
            (fun(Target_N67787) -> (erlang:get({Target_N67787, '$class'})):set(Target_N67787, erlang:get({This, workAreaJTreeJPanel})) end)(erlang:get({This, propertiesJPanel}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'LOADINGERROR'))) of
                true ->
                (fun(Target_N67879) -> (erlang:get({Target_N67879, '$class'})):put(Target_N67879, "Constructor Error", This, "WorkAreaJPanel", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

initMyComponents(This, Dimension) ->
        erlang:put({This, workAreaJTreeJPanel}, 'WorkAreaJTreeJPanel':new(erlang:get({This, name}))),
        erlang:put({This, canvasHolderJPanel}, 'JPanel':new()),
        (fun(Target_N68109) -> (erlang:get({Target_N68109, '$class'})):setSize(Target_N68109, Dimension) end)(erlang:get({This, canvasHolderJPanel})),
        (fun(Target_N68143) -> (erlang:get({Target_N68143, '$class'})):setLayout(Target_N68143, 'GridLayout':new(1, 1)) end)(erlang:get({This, canvasHolderJPanel})),
        (erlang:get({This, '$class'})):setSize(This, Dimension),
        erlang:put({This, canvasJPanelList}, 'LinkedList':new()),
        GridBagLayout = 'GridBagLayout':new(),
        erlang:put({local, ?MODULE, 'N68020', gridBagConstraints}, 'GridBagConstraints':new()),
        (fun(Target_N68328) -> (erlang:get({Target_N68328, '$class'})):setLayout(Target_N68328, GridBagLayout) end)(erlang:get({This, innerJPanel})),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), gridx}, 0),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), gridy}, 0),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), gridwidth}, 1),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), fill}, erlang:get(allbinary_java:static_key('GridBagConstraints', 'BOTH'))),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), weightx}, 0.05),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), weighty}, 0.05),
        ToolJPanel = 'ToolJPanel':new(),
        (erlang:get({GridBagLayout, '$class'})):setConstraints(GridBagLayout, ToolJPanel, erlang:get({local, ?MODULE, 'N68020', gridBagConstraints})),
        (fun(Target_N68634) -> (erlang:get({Target_N68634, '$class'})):add(Target_N68634, ToolJPanel) end)(erlang:get({This, innerJPanel})),
        erlang:put({local, ?MODULE, 'N68020', gridBagConstraints}, 'GridBagConstraints':new()),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), gridx}, 1),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), gridy}, 0),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), gridwidth}, 6),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), fill}, erlang:get(allbinary_java:static_key('GridBagConstraints', 'BOTH'))),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), weightx}, 1),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), weighty}, 1),
        (erlang:get({GridBagLayout, '$class'})):setConstraints(GridBagLayout, erlang:get({This, canvasHolderJPanel}), erlang:get({local, ?MODULE, 'N68020', gridBagConstraints})),
        (fun(Target_N68929) -> (erlang:get({Target_N68929, '$class'})):add(Target_N68929, erlang:get({This, canvasHolderJPanel})) end)(erlang:get({This, innerJPanel})),
        erlang:put({local, ?MODULE, 'N68020', gridBagConstraints}, 'GridBagConstraints':new()),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), gridx}, 8),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), gridy}, 0),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), gridwidth}, erlang:get(allbinary_java:static_key('GridBagConstraints', 'REMAINDER'))),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), fill}, erlang:get(allbinary_java:static_key('GridBagConstraints', 'BOTH'))),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), weightx}, 0.1),
        erlang:put({erlang:get({local, ?MODULE, 'N68020', gridBagConstraints}), weighty}, 0.1),
        erlang:put({This, propertiesJPanel}, 'PropertiesJPanel':new()),
        (erlang:get({GridBagLayout, '$class'})):setConstraints(GridBagLayout, erlang:get({This, propertiesJPanel}), erlang:get({local, ?MODULE, 'N68020', gridBagConstraints})),
        (fun(Target_N69275) -> (erlang:get({Target_N69275, '$class'})):add(Target_N69275, erlang:get({This, propertiesJPanel})) end)(erlang:get({This, innerJPanel})),
        'MyCanvasEventService':addListener(This).

getCanvasHashMap(This) ->
        CanvasJPanelHashMap = (fun(Target_N69410) -> (erlang:get({Target_N69410, '$class'})):createHashMap(Target_N69410) end)('StdUtil':getInstance()),
        Size = (fun(Target_N69468) -> (erlang:get({Target_N69468, '$class'})):size(Target_N69468) end)(erlang:get({This, canvasJPanelList})),
        lists:foreach(fun(Index) ->
            CanvasJPanel = (fun(Target_N69528) -> (erlang:get({Target_N69528, '$class'})):get(Target_N69528, Index) end)(erlang:get({This, canvasJPanelList})),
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
        (fun(Target_N70029) -> (erlang:get({Target_N70029, '$class'})):removeAll(Target_N70029) end)(erlang:get({This, canvasHolderJPanel})).

enableCanvas(This) ->
        (fun(Target_N70077) -> (erlang:get({Target_N70077, '$class'})):add(Target_N70077, (erlang:get({This, '$class'})):getCurrentFrame(This)) end)(erlang:get({This, canvasHolderJPanel})).

deselect(This) ->
        'JPanel':setVisible(This, false).

select(This) ->
        'JPanel':setVisible(This, true),
        case ((fun(Target_N70224) -> (erlang:get({Target_N70224, '$class'})):getComponentCount(Target_N70224) end)(erlang:get({This, canvasHolderJPanel})) =:= 1) of
            true ->
            Component = (fun(Target_N70271) -> (erlang:get({Target_N70271, '$class'})):getComponent(Target_N70271, 0) end)(erlang:get({This, canvasHolderJPanel})),
            case (Component =/= undefined) of
                true ->
                (erlang:get({Component, '$class'})):repaint(Component);
                false -> ok
            end;
            false -> ok
        end.

changeZoom(This, Factor) when is_integer(Factor) ->
        Size = (fun(Target_N70406) -> (erlang:get({Target_N70406, '$class'})):size(Target_N70406) end)(erlang:get({This, canvasJPanelList})),
        lists:foreach(fun(Index) ->
            CanvasJPanel = (fun(Target_N70459) -> (erlang:get({Target_N70459, '$class'})):get(Target_N70459, Index) end)(erlang:get({This, canvasJPanelList})),
            (fun(Target_N70517) -> (erlang:get({Target_N70517, '$class'})):setZoom(Target_N70517, ((fun(Target_N70546) -> (erlang:get({Target_N70546, '$class'})):getZoom(Target_N70546) end)((erlang:get({CanvasJPanel, '$class'})):getGrid(CanvasJPanel)) + Factor)) end)((erlang:get({CanvasJPanel, '$class'})):getGrid(CanvasJPanel))
        end, lists:seq(0, Size - 1));
changeZoom(This, Argument1) ->
    'JPanel':changeZoom(This, Argument1).

getCurrentFrame(This) ->
        (fun(Target_N70699) -> (erlang:get({Target_N70699, '$class'})):get(Target_N70699, erlang:get({This, selectedFrame})) end)(erlang:get({This, canvasJPanelList})).

initDuplicate(This, NewCanvasJPanel) ->
        case (NewCanvasJPanel =/= undefined) of
            true ->
            (fun(Target_N70799) -> (erlang:get({Target_N70799, '$class'})):add(Target_N70799, NewCanvasJPanel) end)(erlang:get({This, canvasJPanelList})),
            (erlang:get({This, '$class'})):select(This, ((fun(Target_N70849) -> (erlang:get({Target_N70849, '$class'})):size(Target_N70849) end)(erlang:get({This, canvasJPanelList})) - 1));
            false -> ok
        end.

% throws Exception
duplicate(This, TreeNode) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(TreeNode, 'MyCanvasEvent')), duplicate__LMyCanvasEvent_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N70916} -> apply(?MODULE, AllBinaryOverload_N70916, [This, TreeNode]);
        false -> duplicate__LMutableTreeNode_2(This, TreeNode)
    end
% unreachable Java overload duplicate(MyCanvasEvent evt) has the same guards as an earlier clause
.

% throws Exception
duplicate__LMutableTreeNode_2(This, TreeNode) ->
        CanvasJPanelHashMap = (erlang:get({This, '$class'})):getCanvasHashMap(This),
        case (erlang:get({CanvasJPanelHashMap, '$class'})):containsKey(CanvasJPanelHashMap, TreeNode) of
            true ->
            FrameInteger = (erlang:get({CanvasJPanelHashMap, '$class'})):get(CanvasJPanelHashMap, TreeNode),
            CanvasJPanel = (fun(Target_N71077) -> (erlang:get({Target_N71077, '$class'})):get(Target_N71077, (erlang:get({FrameInteger, '$class'})):intValue(FrameInteger)) end)(erlang:get({This, canvasJPanelList})),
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
        case (Index < (fun(Target_N72186) -> (erlang:get({Target_N72186, '$class'})):size(Target_N72186) end)(erlang:get({This, canvasJPanelList}))) of
            true ->
            CanvasJPanel = (fun(Target_N72225) -> (erlang:get({Target_N72225, '$class'})):get(Target_N72225, Index) end)(erlang:get({This, canvasJPanelList})),
            case (CanvasJPanel =/= undefined) of
                true ->
                (fun(Target_N72307) -> (erlang:get({Target_N72307, '$class'})):removeAll(Target_N72307) end)(erlang:get({This, canvasHolderJPanel})),
                (fun(Target_N72330) -> (erlang:get({Target_N72330, '$class'})):add(Target_N72330, CanvasJPanel) end)(erlang:get({This, canvasHolderJPanel})),
                erlang:put({This, selectedFrame}, Index),
                (erlang:get({CanvasJPanel, '$class'})):changed(CanvasJPanel),
                (fun(Target_N72412) -> (erlang:get({Target_N72412, '$class'})):repaint(Target_N72412) end)(erlang:get({This, canvasHolderJPanel})),
                (erlang:get({CanvasJPanel, '$class'})):repaint(CanvasJPanel);
                false -> ok
            end;
            false -> ok
        end;
select(This, TreeNode) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(TreeNode, 'MyCanvasEvent')), select__LMyCanvasEvent_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N72495} -> apply(?MODULE, AllBinaryOverload_N72495, [This, TreeNode]);
        false -> select__LMutableTreeNode_2(This, TreeNode)
    end
% unreachable Java overload select(MyCanvasEvent evt) has the same guards as an earlier clause
.

select__I(This, Index) when is_integer(Index) ->
        case (Index < (fun(Target_N72186) -> (erlang:get({Target_N72186, '$class'})):size(Target_N72186) end)(erlang:get({This, canvasJPanelList}))) of
            true ->
            CanvasJPanel = (fun(Target_N72225) -> (erlang:get({Target_N72225, '$class'})):get(Target_N72225, Index) end)(erlang:get({This, canvasJPanelList})),
            case (CanvasJPanel =/= undefined) of
                true ->
                (fun(Target_N72307) -> (erlang:get({Target_N72307, '$class'})):removeAll(Target_N72307) end)(erlang:get({This, canvasHolderJPanel})),
                (fun(Target_N72330) -> (erlang:get({Target_N72330, '$class'})):add(Target_N72330, CanvasJPanel) end)(erlang:get({This, canvasHolderJPanel})),
                erlang:put({This, selectedFrame}, Index),
                (erlang:get({CanvasJPanel, '$class'})):changed(CanvasJPanel),
                (fun(Target_N72412) -> (erlang:get({Target_N72412, '$class'})):repaint(Target_N72412) end)(erlang:get({This, canvasHolderJPanel})),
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
        (fun(Target_N74583) -> (erlang:get({Target_N74583, '$class'})):setStatus(Target_N74583, "Frame Selected") end)('StatusFactory':getInstance()).


getDocument() ->
        erlang:get(allbinary_java:static_key('WorkAreaJPanel', document)).

% throws Exception
toDocument(This) ->
        erlang:put(allbinary_java:static_key('WorkAreaJPanel', document), (fun(Target_N72794) -> (erlang:get({Target_N72794, '$class'})):createDocument(Target_N72794) end)('DomHelper':getInstance())),
        WorkAreaNode = (fun(Target_N72831) -> (erlang:get({Target_N72831, '$class'})):createElement(Target_N72831, erlang:get(allbinary_java:static_key('WorkAreaDom', 'WORKAREA'))) end)(erlang:get(allbinary_java:static_key('WorkAreaJPanel', document))),
        NameNode = (fun(Target_N72901) -> (erlang:get({Target_N72901, '$class'})):createElement(Target_N72901, erlang:get(allbinary_java:static_key('WorkAreaDom', 'NAME'))) end)(erlang:get(allbinary_java:static_key('WorkAreaJPanel', document))),
        NameTextNode = (fun(Target_N72971) -> (erlang:get({Target_N72971, '$class'})):createTextNode(Target_N72971, erlang:get({This, name})) end)(erlang:get(allbinary_java:static_key('WorkAreaJPanel', document))),
        (erlang:get({NameNode, '$class'})):appendChild(NameNode, NameTextNode),
        FramesNode = (fun(Target_N73067) -> (erlang:get({Target_N73067, '$class'})):createElement(Target_N73067, erlang:get(allbinary_java:static_key('WorkAreaDom', 'FRAMES'))) end)(erlang:get(allbinary_java:static_key('WorkAreaJPanel', document))),
        Size = (fun(Target_N73144) -> (erlang:get({Target_N73144, '$class'})):size(Target_N73144) end)(erlang:get({This, canvasJPanelList})),
        lists:foreach(fun(Index) ->
            CanvasJPanel = (fun(Target_N73197) -> (erlang:get({Target_N73197, '$class'})):get(Target_N73197, Index) end)(erlang:get({This, canvasJPanelList})),
            (erlang:get({FramesNode, '$class'})):appendChild(FramesNode, (erlang:get({CanvasJPanel, '$class'})):toDom(CanvasJPanel))
        end, lists:seq(0, Size - 1)),
        (erlang:get({WorkAreaNode, '$class'})):appendChild(WorkAreaNode, NameNode),
        (erlang:get({WorkAreaNode, '$class'})):appendChild(WorkAreaNode, FramesNode),
        (fun(Target_N73422) -> (erlang:get({Target_N73422, '$class'})):appendChild(Target_N73422, WorkAreaNode) end)(erlang:get(allbinary_java:static_key('WorkAreaJPanel', document))),
        erlang:get(allbinary_java:static_key('WorkAreaJPanel', document)).

initComponents(This) ->
        erlang:put({This, innerJPanel}, 'JPanel':new()),
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new(1, 1)),
        (fun(Target_N73584) -> (erlang:get({Target_N73584, '$class'})):addKeyListener(Target_N73584, 'WorkAreaJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, innerJPanel})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, innerJPanel})).

innerJPanelKeyReleased(This, Evt) ->
        (fun(Target_N73686) -> (erlang:get({Target_N73686, '$class'})):setStatus(Target_N73686, "Key Pressed1") end)('StatusFactory':getInstance()).

innerJPanelKeyPressed(This, Evt) ->
        (fun(Target_N73788) -> (erlang:get({Target_N73788, '$class'})):setStatus(Target_N73788, "Key Pressed2") end)('StatusFactory':getInstance()).

innerJPanelKeyTyped(This, Evt) ->
        (fun(Target_N73890) -> (erlang:get({Target_N73890, '$class'})):setStatus(Target_N73890, "Key Pressed3") end)('StatusFactory':getInstance()).

keyPressed(This, KeyEvent) ->
        (fun(Target_N73992) -> (erlang:get({Target_N73992, '$class'})):keyPressed(Target_N73992, KeyEvent) end)((erlang:get({This, '$class'})):getCurrentFrame(This)).

keyReleased(This, KeyEvent) ->
        ok.

keyTyped(This, KeyEvent) ->
        ok.

delete(This, Evt) ->
        CanvasJPanelHashMap = (erlang:get({This, '$class'})):getCanvasHashMap(This),
        case (erlang:get({CanvasJPanelHashMap, '$class'})):containsKey(CanvasJPanelHashMap, (erlang:get({Evt, '$class'})):getTreeNode(Evt)) of
            true ->
            (fun(Target_N74238) -> (erlang:get({Target_N74238, '$class'})):removeAll(Target_N74238) end)(erlang:get({This, canvasHolderJPanel})),
            FrameInt = (erlang:get({CanvasJPanelHashMap, '$class'})):get(CanvasJPanelHashMap, (erlang:get({Evt, '$class'})):getTreeNode(Evt)),
            (fun(Target_N74335) -> (erlang:get({Target_N74335, '$class'})):remove(Target_N74335, (erlang:get({FrameInt, '$class'})):intValue(FrameInt)) end)(erlang:get({This, canvasJPanelList})),
            (erlang:get({This, '$class'})):select(This, (erlang:get({FrameInt, '$class'})):intValue(FrameInt));
            false -> ok
        end.



rotate(This, Evt) ->
        CanvasJPanelHashMap = (erlang:get({This, '$class'})):getCanvasHashMap(This),
        TreeNode = (erlang:get({Evt, '$class'})):getTreeNode(Evt),
        FrameInt = (erlang:get({CanvasJPanelHashMap, '$class'})):get(CanvasJPanelHashMap, (erlang:get({Evt, '$class'})):getTreeNode(Evt)),
        CanvasJPanel = (fun(Target_N74829) -> (erlang:get({Target_N74829, '$class'})):get(Target_N74829, (erlang:get({FrameInt, '$class'})):intValue(FrameInt)) end)(erlang:get({This, canvasJPanelList})),
        case (CanvasJPanel =/= undefined) of
            true ->
            (erlang:get({CanvasJPanel, '$class'})):addAngle(CanvasJPanel, (erlang:get({Evt, '$class'})):getAngle(Evt)),
            (erlang:get({This, '$class'})):select(This, (erlang:get({FrameInt, '$class'})):intValue(FrameInt));
            false -> ok
        end,
        (fun(Target_N74995) -> (erlang:get({Target_N74995, '$class'})):setStatus(Target_N74995, "Canvas Rotated") end)('StatusFactory':getInstance()).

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
                    Size = (fun(Target_N75478) -> (erlang:get({Target_N75478, '$class'})):size(Target_N75478) end)(erlang:get({This, canvasJPanelList})),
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

