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
% package org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel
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
% import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel

-module('WorkAreaJTreeJPanel_Anon_initComponents_1').
-allbinary_package('org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PopupMenuListener
-allbinary_implements(['PopupMenuListener']).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

popupMenuCanceled(This, Evt) ->
        ok.

popupMenuWillBecomeInvisible(This, Evt) ->
        (fun(Target_N66448) -> (erlang:get({Target_N66448, '$class'})):itemJPopupMenuPopupMenuWillBecomeInvisible(Target_N66448, Evt) end)(erlang:get({This, jouter})).

popupMenuWillBecomeVisible(This, Evt) ->
        (fun(Target_N66520) -> (erlang:get({Target_N66520, '$class'})):itemJPopupMenuPopupMenuWillBecomeVisible(Target_N66520, Evt) end)(erlang:get({This, jouter})).

