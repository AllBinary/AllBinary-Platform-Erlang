% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.image.gui.SpriteSplitterImageJPanel
% import java.awt.Graphics
% import java.awt.image.BufferedImage
% import java.awt.image.RenderedImage
% import java.io.File
% import java.io.IOException
% import javax.imageio.ImageIO
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.image.ImageProcessedVisitor
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.SpriteSplitterUtil
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.DefaultComboBoxModel
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JComboBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import org.allbinary.image.gui.SpriteSplitterImageJPanel

-module('SpriteSplitterImageJPanel_Anon_initComponents_1').
-allbinary_package('org.allbinary.image.gui.SpriteSplitterImageJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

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
        'JPanel':'$init'(This),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

paint(This, Graphics) ->
        case (erlang:get({erlang:get({This, jouter}), result}) =/= undefined) of
            true ->
            (erlang:get({Graphics, '$class'})):drawImage(Graphics, erlang:get({erlang:get({This, jouter}), result}), 0, 0, (fun(Target_N66410) -> (erlang:get({Target_N66410, '$class'})):getWidth(Target_N66410, undefined) end)(erlang:get({erlang:get({This, jouter}), result})), (fun(Target_N66438) -> (erlang:get({Target_N66438, '$class'})):getHeight(Target_N66438, undefined) end)(erlang:get({erlang:get({This, jouter}), result})), undefined);
            false -> ok
        end.

