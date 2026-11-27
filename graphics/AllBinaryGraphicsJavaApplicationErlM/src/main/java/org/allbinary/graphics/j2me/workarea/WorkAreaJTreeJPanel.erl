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
% import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel.WorkAreaJTreeJPanel_Anon_updateTree_1
% import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel.WorkAreaJTreeJPanel_Anon_initComponents_1
% import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel.WorkAreaJTreeJPanel_Anon_initComponents_2
% import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel.WorkAreaJTreeJPanel_Anon_initComponents_3
% import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel.WorkAreaJTreeJPanel_Anon_initComponents_4
% import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel.WorkAreaJTreeJPanel_Anon_initComponents_5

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
        (fun(Target_N66719) -> (erlang:get({Target_N66719, '$class'})):removeAll(Target_N66719) end)(erlang:get({This, workAreaPropertiesJPanel})),
        (erlang:get({This, '$class'})):updateTree(This),
        erlang:put({This, highlightedBasicArrayList}, 'BasicArrayListD':new()).

add(This, TreeNode) ->
        (fun(Target_N66831) -> (erlang:get({Target_N66831, '$class'})):add(Target_N66831, TreeNode) end)(erlang:get({This, rootTreeNode})).

updateTree(This) ->
        erlang:put({This, workAreaJTree}, 'JTree':new(erlang:get({This, rootTreeNode}))),
        (fun(Target_N66956) -> (erlang:get({Target_N66956, '$class'})):addMouseListener(Target_N66956, 'WorkAreaJTreeJPanel_Anon_updateTree_1':new(This)) end)(erlang:get({This, workAreaJTree})),
        (fun(Target_N66997) -> (erlang:get({Target_N66997, '$class'})):removeAll(Target_N66997) end)(erlang:get({This, workAreaPropertiesJPanel})),
        (fun(Target_N67020) -> (erlang:get({Target_N67020, '$class'})):add(Target_N67020, erlang:get({This, workAreaJTree})) end)(erlang:get({This, workAreaPropertiesJPanel})).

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
        Size = (fun(Target_N67609) -> (erlang:get({Target_N67609, '$class'})):size(Target_N67609) end)(erlang:get({This, highlightedBasicArrayList})),
        (fun(Target_N67643) -> (erlang:get({Target_N67643, '$class'})):putF(Target_N67643, allbinary_java:string_concat(["size: ", Size]), This, "deselectAll") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            Node = (fun(Target_N67712) -> (erlang:get({Target_N67712, '$class'})):get(Target_N67712, Index) end)(erlang:get({This, highlightedBasicArrayList})),
            'MyGraphicItemEventService':fire('MyGraphicItemEvent':new('MyGraphicItemEventSource':new(erlang:get(allbinary_java:static_key('MyGraphicItemEventService', 'DESELECT')), Node)))
        end, lists:seq(0, Size - 1)),
        (fun(Target_N67925) -> (erlang:get({Target_N67925, '$class'})):clear(Target_N67925) end)(erlang:get({This, highlightedBasicArrayList})).

% throws Exception
selectGraphicItem(This, Node) ->
        (fun(Target_N67984) -> (erlang:get({Target_N67984, '$class'})):add(Target_N67984, Node) end)(erlang:get({This, highlightedBasicArrayList})),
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
        TreePath = (fun(Target_N68777) -> (erlang:get({Target_N68777, '$class'})):getSelectionPath(Target_N68777) end)(erlang:get({This, workAreaJTree})),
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
        (fun(Target_N69708) -> (erlang:get({Target_N69708, '$class'})):expandRow(Target_N69708, 0) end)(erlang:get({This, workAreaJTree})),
        (fun(Target_N69738) -> (erlang:get({Target_N69738, '$class'})):expandRow(Target_N69738, 1) end)(erlang:get({This, workAreaJTree})).

expand(This, TreePath) ->
        (fun(Target_N69793) -> (erlang:get({Target_N69793, '$class'})):expandPath(Target_N69793, TreePath) end)(erlang:get({This, workAreaJTree})).

initComponents(This) ->
        erlang:put({This, itemJPopupMenu}, 'JPopupMenu':new()),
        erlang:put({This, deleteJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, copyJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, rotateJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, itemJScrollPane1}, 'JScrollPane':new()),
        erlang:put({This, workAreaPropertiesJPanel}, 'JPanel':new()),
        (fun(Target_N70061) -> (erlang:get({Target_N70061, '$class'})):addPopupMenuListener(Target_N70061, 'WorkAreaJTreeJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, itemJPopupMenu})),
        (fun(Target_N70099) -> (erlang:get({Target_N70099, '$class'})):setText(Target_N70099, "Delete") end)(erlang:get({This, deleteJMenuItem})),
        (fun(Target_N70129) -> (erlang:get({Target_N70129, '$class'})):addMouseListener(Target_N70129, 'WorkAreaJTreeJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, deleteJMenuItem})),
        (fun(Target_N70170) -> (erlang:get({Target_N70170, '$class'})):add(Target_N70170, erlang:get({This, deleteJMenuItem})) end)(erlang:get({This, itemJPopupMenu})),
        (fun(Target_N70207) -> (erlang:get({Target_N70207, '$class'})):setText(Target_N70207, "Copy") end)(erlang:get({This, copyJMenuItem})),
        (fun(Target_N70237) -> (erlang:get({Target_N70237, '$class'})):addMouseListener(Target_N70237, 'WorkAreaJTreeJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, copyJMenuItem})),
        (fun(Target_N70278) -> (erlang:get({Target_N70278, '$class'})):add(Target_N70278, erlang:get({This, copyJMenuItem})) end)(erlang:get({This, itemJPopupMenu})),
        (fun(Target_N70315) -> (erlang:get({Target_N70315, '$class'})):setText(Target_N70315, "Rotate 45*") end)(erlang:get({This, rotateJMenuItem})),
        (fun(Target_N70345) -> (erlang:get({Target_N70345, '$class'})):addMouseListener(Target_N70345, 'WorkAreaJTreeJPanel_Anon_initComponents_4':new(This)) end)(erlang:get({This, rotateJMenuItem})),
        (fun(Target_N70386) -> (erlang:get({Target_N70386, '$class'})):add(Target_N70386, erlang:get({This, rotateJMenuItem})) end)(erlang:get({This, itemJPopupMenu})),
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new(1, 1)),
        (fun(Target_N70461) -> (erlang:get({Target_N70461, '$class'})):addMouseListener(Target_N70461, 'WorkAreaJTreeJPanel_Anon_initComponents_5':new(This)) end)(erlang:get({This, workAreaPropertiesJPanel})),
        (fun(Target_N70502) -> (erlang:get({Target_N70502, '$class'})):setLayout(Target_N70502, 'GridLayout':new(1, 0)) end)(erlang:get({This, workAreaPropertiesJPanel})),
        (fun(Target_N70551) -> (erlang:get({Target_N70551, '$class'})):setViewportView(Target_N70551, erlang:get({This, workAreaPropertiesJPanel})) end)(erlang:get({This, itemJScrollPane1})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, itemJScrollPane1})).

rotateJMenuItemMousePressed(This, Evt) ->
        try
            TreePath = (fun(Target_N70659) -> (erlang:get({Target_N70659, '$class'})):getSelectionPath(Target_N70659) end)(erlang:get({This, workAreaJTree})),
            (erlang:get({This, '$class'})):rotate(This, TreePath, 45),
            (erlang:get({This, '$class'})):updateTree(This),
            (erlang:get({This, '$class'})):expand(This),
            (erlang:get({This, '$class'})):repaint(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70788) -> (erlang:get({Target_N70788, '$class'})):put(Target_N70788, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "rotateJMenuItemMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

workAreaJTreeMousePressed(This, Evt) ->
        try
            SelectedTreePathArray = (fun(Target_N70949) -> (erlang:get({Target_N70949, '$class'})):getSelectionPaths(Target_N70949) end)(erlang:get({This, workAreaJTree})),
            List = (erlang:get({This, '$class'})):getNode(This, SelectedTreePathArray),
            case ((erlang:get({List, '$class'})):size(List) > 0) of
                true ->
                case ((((erlang:get({Evt, '$class'})):getModifiers(Evt) band erlang:get({Evt, 'BUTTON3_MASK'}))) =:= erlang:get({Evt, 'BUTTON3_MASK'})) of
                    true ->
                    lists:foreach(fun(Index) ->
                        erlang:put({local, ?MODULE, 'N70922', defaultMutableTreeNode}, (erlang:get({List, '$class'})):get(List, Index)),
                        case allbinary_java:instance_of((fun(Target_N71221) -> (erlang:get({Target_N71221, '$class'})):getUserObject(Target_N71221) end)(erlang:get({local, ?MODULE, 'N70922', defaultMutableTreeNode})), 'CanvasTreeLabel') of
                            true ->
                            (fun(Target_N71322) -> (erlang:get({Target_N71322, '$class'})):show(Target_N71322, This, (erlang:get({Evt, '$class'})):getX(Evt), (erlang:get({Evt, '$class'})):getY(Evt)) end)(erlang:get({This, itemJPopupMenu}));
                            false ->
                            (fun(Target_N71254) -> (erlang:get({Target_N71254, '$class'})):show(Target_N71254, This, (erlang:get({Evt, '$class'})):getX(Evt), (erlang:get({Evt, '$class'})):getY(Evt)) end)(erlang:get({This, itemJPopupMenu}))
                        end
                    end, lists:seq(0, array:size(SelectedTreePathArray) - 1));
                    false -> ok
                end,
                case ((((erlang:get({Evt, '$class'})):getModifiers(Evt) band erlang:get({Evt, 'BUTTON1_MASK'}))) =:= erlang:get({Evt, 'BUTTON1_MASK'})) of
                    true ->
                    (erlang:get({This, '$class'})):deselectAll(This),
                    lists:foreach(fun(Index) ->
                        erlang:put({local, ?MODULE, 'N70922', defaultMutableTreeNode}, (erlang:get({List, '$class'})):get(List, Index)),
                        case allbinary_java:instance_of((fun(Target_N71625) -> (erlang:get({Target_N71625, '$class'})):getUserObject(Target_N71625) end)(erlang:get({local, ?MODULE, 'N70922', defaultMutableTreeNode})), 'CanvasTreeLabel') of
                            true ->
                            'MyCanvasEventService':fire('MyCanvasEvent':new('MyCanvasEventSource':new(erlang:get(allbinary_java:static_key('MyCanvasEventService', 'SELECT')), erlang:get({local, ?MODULE, 'N70922', defaultMutableTreeNode}))));
                            false ->
                            (erlang:get({This, '$class'})):selectGraphicItem(This, erlang:get({local, ?MODULE, 'N70922', defaultMutableTreeNode}))
                        end
                    end, lists:seq(0, array:size(SelectedTreePathArray) - 1));
                    false -> ok
                end;
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71879) -> (erlang:get({Target_N71879, '$class'})):put(Target_N71879, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "workAreaJTreeMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

itemJPopupMenuPopupMenuWillBecomeInvisible(This, Evt) ->
        ok.

itemJPopupMenuPopupMenuWillBecomeVisible(This, Evt) ->
        ok.

copyJMenuItemMousePressed(This, Evt) ->
        try
            (erlang:get({This, '$class'})):copy(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72181) -> (erlang:get({Target_N72181, '$class'})):put(Target_N72181, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "copyJMenuItemMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

deleteJMenuItemMousePressed(This, Evt) ->
        try
            SelectedTreePathArray = (fun(Target_N72342) -> (erlang:get({Target_N72342, '$class'})):getSelectionPaths(Target_N72342) end)(erlang:get({This, workAreaJTree})),
            lists:foreach(fun(Index) ->
                TreePath = array:get(Index, SelectedTreePathArray),
                (erlang:get({This, '$class'})):remove(This, TreePath),
                (erlang:get({This, '$class'})):updateTree(This),
                (erlang:get({This, '$class'})):expand(This),
                (erlang:get({This, '$class'})):repaint(This)
            end, lists:seq(0, array:size(SelectedTreePathArray) - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72601) -> (erlang:get({Target_N72601, '$class'})):put(Target_N72601, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "deleteJMenuItemMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

workAreaPropertiesJPanelMousePressed(This, Evt) ->
        ok.

