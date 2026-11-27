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
% package org.allbinary.image.gui.ImageToolJFrame
% import java.awt.image.BufferedImage
% import java.io.File
% import java.util.Arrays
% import java.util.Comparator
% import javax.imageio.ImageIO
% import org.allbinary.gui.dialog.FileJDialog
% import org.allbinary.gui.dialog.FileJDialogListenerInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.analysis.ColorRange
% import org.allbinary.media.image.analysis.ColorRangeInterface
% import org.allbinary.media.image.analysis.ImageAnalysis
% import org.allbinary.media.image.analysis.ImageAnalysisResults
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.GridLayout
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.JButton
% import javax.swing.JDialog
% import javax.swing.JFrame
% import javax.swing.JLabel
% import javax.swing.JMenu
% import javax.swing.JMenuBar
% import javax.swing.JMenuItem
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.WindowConstants
% import org.allbinary.image.gui.ImageToolJFrame

-module('ImageToolJFrame_Anon_onFiles_1').
-allbinary_package('org.allbinary.image.gui.ImageToolJFrame').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Comparator
-allbinary_implements(['Comparator']).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

compare(This, File1, File2) ->
        FileNameIndexValue1 = (erlang:get({This, '$class'})):extractIndexNumberIfAnyFromFileName(This, (erlang:get({File1, '$class'})):getName(File1)),
        FileNameIndexValue2 = (erlang:get({This, '$class'})):extractIndexNumberIfAnyFromFileName(This, (erlang:get({File2, '$class'})):getName(File2)),
        (FileNameIndexValue1 - FileNameIndexValue2).

extractIndexNumberIfAnyFromFileName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66576', i}, 0),
        try
            Start = (allbinary_java:last_index_of(Name, $_) + 1),
            End = allbinary_java:last_index_of(Name, $.),
            Number = string:slice(Name, Start, (End) - (Start)),
            erlang:put({local, ?MODULE, 'N66576', i}, list_to_integer(Number))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N66576', i}, 0)
        end,
        erlang:get({local, ?MODULE, 'N66576', i}).

