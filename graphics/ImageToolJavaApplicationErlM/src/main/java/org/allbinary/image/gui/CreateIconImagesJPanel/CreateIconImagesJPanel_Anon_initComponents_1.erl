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
% package org.allbinary.image.gui.CreateIconImagesJPanel
% import java.awt.image.BufferedImage
% import java.awt.image.Raster
% import java.io.File
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JPanel
% import org.allbinary.image.gui.CreateIconImagesJPanel

-module('CreateIconImagesJPanel_Anon_initComponents_1').
-allbinary_package('org.allbinary.image.gui.CreateIconImagesJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ActionListener
-allbinary_implements(['ActionListener']).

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

actionPerformed(This, Evt) ->
        (fun(Target_N66196) -> (erlang:get({Target_N66196, '$class'})):aboveJButtonActionPerformed(Target_N66196, Evt) end)(erlang:get({This, jouter})).

