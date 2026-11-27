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
% package org.allbinary.image.gui.ImageUnifierJPanel
% import java.awt.image.BufferedImage
% import java.io.File
% import javax.swing.DefaultListModel
% import javax.swing.ImageIcon
% import javax.swing.Icon
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileWrapperUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.ImageUnifierCell
% import org.allbinary.media.image.ImageUnifierProperties
% import org.allbinary.media.image.ImageUnifierUtil
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.media.image.ImagesRatioUtil
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import java.awt.event.KeyAdapter
% import java.awt.event.KeyEvent
% import java.beans.PropertyChangeEvent
% import java.beans.PropertyChangeListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JLabel
% import javax.swing.JList
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import org.allbinary.image.gui.ImageUnifierJPanel

-module('ImageUnifierJPanel_Anon_initComponents_7').
-allbinary_package('org.allbinary.image.gui.ImageUnifierJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['KeyAdapter']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('KeyAdapter', Function, Arguments).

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
        'KeyAdapter':'$init'(This),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

keyPressed(This, Evt) ->
        (fun(Target_N66581) -> (erlang:get({Target_N66581, '$class'})):columnsJTextFieldKeyPressed(Target_N66581, Evt) end)(erlang:get({This, jouter})).

keyTyped(This, Evt) ->
        (fun(Target_N66653) -> (erlang:get({Target_N66653, '$class'})):columnsJTextFieldKeyTyped(Target_N66653, Evt) end)(erlang:get({This, jouter})).

