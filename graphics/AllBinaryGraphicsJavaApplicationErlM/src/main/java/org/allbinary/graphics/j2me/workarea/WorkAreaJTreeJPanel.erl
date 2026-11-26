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
% import javax.swing.JTree
% import javax.swing.tree.DefaultMutableTreeNode
% import javax.swing.tree.MutableTreeNode
% import javax.swing.tree.TreePath
% import org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource
% import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent
% import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService
% import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import java.awt.GridLayout
% import java.awt.event.MouseAdapter
% import java.awt.event.MouseEvent
% import javax.swing.JMenuItem
% import javax.swing.JPanel
% import javax.swing.JPopupMenu
% import javax.swing.JScrollPane
% import javax.swing.event.PopupMenuEvent
% import javax.swing.event.PopupMenuListener

-module('WorkAreaJTreeJPanel').
-allbinary_package('org.allbinary.graphics.j2me.workarea').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, rootTreeNode, undefined),
    allbinary_java:init_field(This, workAreaJTree, undefined),
    allbinary_java:init_field(This, highlightedBasicArrayList, undefined),
    allbinary_java:init_field(This, copyJMenuItem, undefined),
    allbinary_java:init_field(This, deleteJMenuItem, undefined),
    allbinary_java:init_field(This, itemJPopupMenu, undefined),
    allbinary_java:init_field(This, itemJScrollPane1, undefined),
    allbinary_java:init_field(This, rotateJMenuItem, undefined),
    allbinary_java:init_field(This, workAreaPropertiesJPanel, undefined),
    ok.


new(WorkAreaName) when (is_list(WorkAreaName) orelse WorkAreaName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, WorkAreaName),
    This.

'$init'(This, WorkAreaName) when (is_list(WorkAreaName) orelse WorkAreaName =:= undefined) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, rootTreeNode}, 'DefaultMutableTreeNode':new(WorkAreaName)),
        (fun(Target_N66569) -> (erlang:get({Target_N66569, '$class'})):removeAll(Target_N66569) end)(erlang:get({This, workAreaPropertiesJPanel})),
        (erlang:get({This, '$class'})):updateTree(This),
        erlang:put({This, highlightedBasicArrayList}, 'BasicArrayListD':new()).

add(This, TreeNode) ->
        (fun(Target_N66681) -> (erlang:get({Target_N66681, '$class'})):add(Target_N66681, TreeNode) end)(erlang:get({This, rootTreeNode})).

updateTree(This) ->
        erlang:put({This, workAreaJTree}, 'JTree':new(erlang:get({This, rootTreeNode}))),
        (fun(Target_N66806) -> (erlang:get({Target_N66806, '$class'})):addMouseListener(Target_N66806, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, workAreaJTree})),
        (fun(Target_N66915) -> (erlang:get({Target_N66915, '$class'})):removeAll(Target_N66915) end)(erlang:get({This, workAreaPropertiesJPanel})),
        (fun(Target_N66938) -> (erlang:get({Target_N66938, '$class'})):add(Target_N66938, erlang:get({This, workAreaJTree})) end)(erlang:get({This, workAreaPropertiesJPanel})).

getNode(This, TreePathArray) when (is_tuple(TreePathArray) orelse TreePathArray =:= undefined) ->
        BasicArrayList = 'BasicArrayListD':new(),
        case (TreePathArray =/= undefined) of
            true ->
            lists:foreach(fun(Index) ->
                (erlang:get({BasicArrayList, '$class'})):add(BasicArrayList, (erlang:get({This, '$class'})):getNode(This, array:get(Index, TreePathArray)))
            end, lists:seq(0, array:size(TreePathArray) - 1));
            false -> ok
        end,
        BasicArrayList;
getNode(This, TreePath) ->
        try
        case (TreePath =/= undefined) of
            true ->
            Obj = (erlang:get({TreePath, '$class'})):getPath(TreePath),
            case (Obj =/= undefined) of
                true ->
                Node = array:get((array:size(Obj) - 1), Obj),
                throw({'$return', Node});
                false -> ok
            end;
            false -> ok
        end,
        undefined
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


% throws Exception
deselectAll(This) ->
        Size = (fun(Target_N67527) -> (erlang:get({Target_N67527, '$class'})):size(Target_N67527) end)(erlang:get({This, highlightedBasicArrayList})),
        (fun(Target_N67561) -> (erlang:get({Target_N67561, '$class'})):putF(Target_N67561, allbinary_java:string_concat(["size: ", Size]), This, "deselectAll") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            Node = (fun(Target_N67630) -> (erlang:get({Target_N67630, '$class'})):get(Target_N67630, Index) end)(erlang:get({This, highlightedBasicArrayList})),
            'MyGraphicItemEventService':fire('MyGraphicItemEvent':new('MyGraphicItemEventSource':new(erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'DESELECT')), Node)))
        end, lists:seq(0, Size - 1)),
        (fun(Target_N67843) -> (erlang:get({Target_N67843, '$class'})):clear(Target_N67843) end)(erlang:get({This, highlightedBasicArrayList})).

% throws Exception
selectGraphicItem(This, Node) ->
        (fun(Target_N67902) -> (erlang:get({Target_N67902, '$class'})):add(Target_N67902, Node) end)(erlang:get({This, highlightedBasicArrayList})),
        'MyGraphicItemEventService':fire('MyGraphicItemEvent':new('MyGraphicItemEventSource':new(erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'SELECT')), Node))).

% throws Exception
removeGraphicItem(This, Node) ->
        'MyGraphicItemEventService':fire('MyGraphicItemEvent':new('MyGraphicItemEventSource':new(erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'DELETE')), Node))).

% throws Exception
removeCanvas(This, Node) ->
        'MyCanvasEventService':fire('MyCanvasEvent':new('MyCanvasEventSource':new(erlang:get(allbinary_java:static_key('MyCanvasEventService', 'DELETE')), Node))).

% throws Exception
remove(This, TreePath) ->
        Node = (erlang:get({This, '$class'})):getNode(This, TreePath),
        case (Node =/= undefined) of
            true ->
            case allbinary_java:instance_of((erlang:get({Node, '$class'})):getUserObject(Node), 'CanvasTreeLabel') of
                true ->
                (erlang:get({This, '$class'})):removeCanvas(This, Node);
                false ->
                (erlang:get({This, '$class'})):removeGraphicItem(This, Node)
            end;
            false -> ok
        end,
        Parent = (erlang:get({Node, '$class'})):getParent(Node),
        (erlang:get({Parent, '$class'})):remove(Parent, Node).

% throws Exception
copy(This) ->
        TreePath = (fun(Target_N68695) -> (erlang:get({Target_N68695, '$class'})):getSelectionPath(Target_N68695) end)(erlang:get({This, workAreaJTree})),
        (erlang:get({This, '$class'})):copy(This, TreePath),
        (erlang:get({This, '$class'})):updateTree(This),
        (erlang:get({This, '$class'})):expand(This),
        (erlang:get({This, '$class'})):repaint(This).

% throws Exception
copy(This, TreePath) ->
        Node = (erlang:get({This, '$class'})):getNode(This, TreePath),
        case (Node =/= undefined) of
            true ->
            case allbinary_java:instance_of((erlang:get({Node, '$class'})):getUserObject(Node), 'CanvasTreeLabel') of
                true ->
                'MyCanvasEventService':fire('MyCanvasEvent':new('MyCanvasEventSource':new(erlang:get(allbinary_java:static_key('MyCanvasEventService', 'DUPLICATE')), Node)));
                false ->
                'MyGraphicItemEventService':fire('MyGraphicItemEvent':new('MyGraphicItemEventSource':new(erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'DUPLICATE')), Node)))
            end;
            false -> ok
        end.

% throws Exception
rotate(This, TreePath, Angle) when is_number(Angle) ->
        Node = (erlang:get({This, '$class'})):getNode(This, TreePath),
        case (Node =/= undefined) of
            true ->
            case allbinary_java:instance_of((erlang:get({Node, '$class'})):getUserObject(Node), 'CanvasTreeLabel') of
                true ->
                'MyCanvasEventService':fire('MyCanvasEvent':new('MyCanvasEventSource':new(erlang:get(allbinary_java:static_key('MyCanvasEventService', 'ROTATE')), Angle, Node)));
                false ->
                'MyGraphicItemEventService':fire('MyGraphicItemEvent':new('MyGraphicItemEventSource':new(erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'ROTATE')), Angle, Node)))
            end;
            false -> ok
        end;
rotate(This, Argument1, Argument2) ->
    'JPanel':rotate(This, Argument1, Argument2).

getRootTreeNode(This) ->
        erlang:get({This, rootTreeNode}).

expand(This) ->
        (fun(Target_N69626) -> (erlang:get({Target_N69626, '$class'})):expandRow(Target_N69626, 0) end)(erlang:get({This, workAreaJTree})),
        (fun(Target_N69656) -> (erlang:get({Target_N69656, '$class'})):expandRow(Target_N69656, 1) end)(erlang:get({This, workAreaJTree})).

expand(This, TreePath) ->
        (fun(Target_N69711) -> (erlang:get({Target_N69711, '$class'})):expandPath(Target_N69711, TreePath) end)(erlang:get({This, workAreaJTree})).

initComponents(This) ->
        erlang:put({This, itemJPopupMenu}, 'JPopupMenu':new()),
        erlang:put({This, deleteJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, copyJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, rotateJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, itemJScrollPane1}, 'JScrollPane':new()),
        erlang:put({This, workAreaPropertiesJPanel}, 'JPanel':new()),
        (fun(Target_N69979) -> (erlang:get({Target_N69979, '$class'})):addPopupMenuListener(Target_N69979, 'PopupMenuListener':new() % Java anonymous class body: implement it as a module
%             ok % popupMenuCanceled
%             ok % popupMenuWillBecomeInvisible
%             ok % popupMenuWillBecomeVisible
) end)(erlang:get({This, itemJPopupMenu})),
        (fun(Target_N70194) -> (erlang:get({Target_N70194, '$class'})):setText(Target_N70194, "Delete") end)(erlang:get({This, deleteJMenuItem})),
        (fun(Target_N70224) -> (erlang:get({Target_N70224, '$class'})):addMouseListener(Target_N70224, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, deleteJMenuItem})),
        (fun(Target_N70333) -> (erlang:get({Target_N70333, '$class'})):add(Target_N70333, erlang:get({This, deleteJMenuItem})) end)(erlang:get({This, itemJPopupMenu})),
        (fun(Target_N70370) -> (erlang:get({Target_N70370, '$class'})):setText(Target_N70370, "Copy") end)(erlang:get({This, copyJMenuItem})),
        (fun(Target_N70400) -> (erlang:get({Target_N70400, '$class'})):addMouseListener(Target_N70400, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, copyJMenuItem})),
        (fun(Target_N70509) -> (erlang:get({Target_N70509, '$class'})):add(Target_N70509, erlang:get({This, copyJMenuItem})) end)(erlang:get({This, itemJPopupMenu})),
        (fun(Target_N70546) -> (erlang:get({Target_N70546, '$class'})):setText(Target_N70546, "Rotate 45*") end)(erlang:get({This, rotateJMenuItem})),
        (fun(Target_N70576) -> (erlang:get({Target_N70576, '$class'})):addMouseListener(Target_N70576, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, rotateJMenuItem})),
        (fun(Target_N70685) -> (erlang:get({Target_N70685, '$class'})):add(Target_N70685, erlang:get({This, rotateJMenuItem})) end)(erlang:get({This, itemJPopupMenu})),
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new(1, 1)),
        (fun(Target_N70760) -> (erlang:get({Target_N70760, '$class'})):addMouseListener(Target_N70760, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, workAreaPropertiesJPanel})),
        (fun(Target_N70869) -> (erlang:get({Target_N70869, '$class'})):setLayout(Target_N70869, 'GridLayout':new(1, 0)) end)(erlang:get({This, workAreaPropertiesJPanel})),
        (fun(Target_N70918) -> (erlang:get({Target_N70918, '$class'})):setViewportView(Target_N70918, erlang:get({This, workAreaPropertiesJPanel})) end)(erlang:get({This, itemJScrollPane1})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, itemJScrollPane1})).

rotateJMenuItemMousePressed(This, Evt) ->
        try
            TreePath = (fun(Target_N71026) -> (erlang:get({Target_N71026, '$class'})):getSelectionPath(Target_N71026) end)(erlang:get({This, workAreaJTree})),
            (erlang:get({This, '$class'})):rotate(This, TreePath, 45),
            (erlang:get({This, '$class'})):updateTree(This),
            (erlang:get({This, '$class'})):expand(This),
            (erlang:get({This, '$class'})):repaint(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71155) -> (erlang:get({Target_N71155, '$class'})):put(Target_N71155, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "rotateJMenuItemMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

workAreaJTreeMousePressed(This, Evt) ->
        try
            SelectedTreePathArray = (fun(Target_N71316) -> (erlang:get({Target_N71316, '$class'})):getSelectionPaths(Target_N71316) end)(erlang:get({This, workAreaJTree})),
            List = (erlang:get({This, '$class'})):getNode(This, SelectedTreePathArray),
            case ((erlang:get({List, '$class'})):size(List) > 0) of
                true ->
                case ((((erlang:get({Evt, '$class'})):getModifiers(Evt) band erlang:get({Evt, 'BUTTON3_MASK'}))) =:= erlang:get({Evt, 'BUTTON3_MASK'})) of
                    true ->
                    lists:foreach(fun(Index) ->
                        erlang:put({local, ?MODULE, 'N71289', defaultMutableTreeNode}, (erlang:get({List, '$class'})):get(List, Index)),
                        case allbinary_java:instance_of((fun(Target_N71588) -> (erlang:get({Target_N71588, '$class'})):getUserObject(Target_N71588) end)(erlang:get({local, ?MODULE, 'N71289', defaultMutableTreeNode})), 'CanvasTreeLabel') of
                            true ->
                            (fun(Target_N71689) -> (erlang:get({Target_N71689, '$class'})):show(Target_N71689, This, (erlang:get({Evt, '$class'})):getX(Evt), (erlang:get({Evt, '$class'})):getY(Evt)) end)(erlang:get({This, itemJPopupMenu}));
                            false ->
                            (fun(Target_N71621) -> (erlang:get({Target_N71621, '$class'})):show(Target_N71621, This, (erlang:get({Evt, '$class'})):getX(Evt), (erlang:get({Evt, '$class'})):getY(Evt)) end)(erlang:get({This, itemJPopupMenu}))
                        end
                    end, lists:seq(0, array:size(SelectedTreePathArray) - 1));
                    false -> ok
                end,
                case ((((erlang:get({Evt, '$class'})):getModifiers(Evt) band erlang:get({Evt, 'BUTTON1_MASK'}))) =:= erlang:get({Evt, 'BUTTON1_MASK'})) of
                    true ->
                    (erlang:get({This, '$class'})):deselectAll(This),
                    lists:foreach(fun(Index) ->
                        erlang:put({local, ?MODULE, 'N71289', defaultMutableTreeNode}, (erlang:get({List, '$class'})):get(List, Index)),
                        case allbinary_java:instance_of((fun(Target_N71992) -> (erlang:get({Target_N71992, '$class'})):getUserObject(Target_N71992) end)(erlang:get({local, ?MODULE, 'N71289', defaultMutableTreeNode})), 'CanvasTreeLabel') of
                            true ->
                            'MyCanvasEventService':fire('MyCanvasEvent':new('MyCanvasEventSource':new(erlang:get(allbinary_java:static_key('MyCanvasEventService', 'SELECT')), erlang:get({local, ?MODULE, 'N71289', defaultMutableTreeNode}))));
                            false ->
                            (erlang:get({This, '$class'})):selectGraphicItem(This, erlang:get({local, ?MODULE, 'N71289', defaultMutableTreeNode}))
                        end
                    end, lists:seq(0, array:size(SelectedTreePathArray) - 1));
                    false -> ok
                end;
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72246) -> (erlang:get({Target_N72246, '$class'})):put(Target_N72246, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "workAreaJTreeMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

itemJPopupMenuPopupMenuWillBecomeInvisible(This, Evt) ->
        ok.

itemJPopupMenuPopupMenuWillBecomeVisible(This, Evt) ->
        ok.

copyJMenuItemMousePressed(This, Evt) ->
        try
            (erlang:get({This, '$class'})):copy(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72548) -> (erlang:get({Target_N72548, '$class'})):put(Target_N72548, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "copyJMenuItemMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

deleteJMenuItemMousePressed(This, Evt) ->
        try
            SelectedTreePathArray = (fun(Target_N72709) -> (erlang:get({Target_N72709, '$class'})):getSelectionPaths(Target_N72709) end)(erlang:get({This, workAreaJTree})),
            lists:foreach(fun(Index) ->
                TreePath = array:get(Index, SelectedTreePathArray),
                (erlang:get({This, '$class'})):remove(This, TreePath),
                (erlang:get({This, '$class'})):updateTree(This),
                (erlang:get({This, '$class'})):expand(This),
                (erlang:get({This, '$class'})):repaint(This)
            end, lists:seq(0, array:size(SelectedTreePathArray) - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72968) -> (erlang:get({Target_N72968, '$class'})):put(Target_N72968, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "deleteJMenuItemMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

workAreaPropertiesJPanelMousePressed(This, Evt) ->
        ok.

