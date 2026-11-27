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
% package org.allbinary.image.gui.ResizeImageJPanel
% import java.awt.image.BufferedImage
% import java.awt.image.Raster
% import java.io.File
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileWrapperUtil
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.DefaultComboBoxModel
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JComboBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import org.allbinary.image.gui.ResizeImageJPanel

-module('ResizeImageJPanel_Anon_process_1').
-allbinary_package('org.allbinary.image.gui.ResizeImageJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Thread']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Thread', Function, Arguments).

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
        'Thread':'$init'(This),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        try
            ImageUtil = 'ImageUtil':getInstance(),
            Percent = allbinary_java:to_string((fun(Target_N66353) -> (erlang:get({Target_N66353, '$class'})):getSelectedItem(Target_N66353) end)(erlang:get({erlang:get({This, jouter}), jComboBox1}))),
            PercentAsFloat = list_to_float((fun(Target_N66437) -> (erlang:get({Target_N66437, '$class'})):getText(Target_N66437) end)(erlang:get({erlang:get({This, jouter}), floatPercentJTextField}))),
            ImageProcessorInput = (fun(Target_N66495) -> (erlang:get({Target_N66495, '$class'})):getImageProcessorInput(Target_N66495) end)(erlang:get({This, jouter})),
            Files = (erlang:get({ImageProcessorInput, '$class'})):getFiles(ImageProcessorInput),
            erlang:put({local, ?MODULE, 'N66199', generatedBufferedImageArray}, undefined),
            case ((erlang:get({PercentAsFloat, '$class'})):intValue(PercentAsFloat) =/= (-1)) of
                true ->
                erlang:put({local, ?MODULE, 'N66199', generatedBufferedImageArray}, (erlang:get({ImageUtil, '$class'})):createBufferedImage2(ImageUtil, (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput), PercentAsFloat, true));
                false ->
                case ((erlang:get({Percent, '$class'})):intValue(Percent) =/= (-1)) of
                true ->
                erlang:put({local, ?MODULE, 'N66199', generatedBufferedImageArray}, (erlang:get({ImageUtil, '$class'})):createBufferedImageForResize(ImageUtil, (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput), Percent, true));
                false ->
                Width = allbinary_java:to_string((fun(Target_N66724) -> (erlang:get({Target_N66724, '$class'})):getText(Target_N66724) end)(erlang:get({erlang:get({This, jouter}), jTextField1}))),
                Height = allbinary_java:to_string((fun(Target_N66811) -> (erlang:get({Target_N66811, '$class'})):getText(Target_N66811) end)(erlang:get({erlang:get({This, jouter}), jTextField2}))),
                erlang:put({local, ?MODULE, 'N66199', generatedBufferedImageArray}, (erlang:get({ImageUtil, '$class'})):createBufferedImage3(ImageUtil, (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput), Width, Height, true))
            end
            end,
            Araster = (fun(Target_N67096) -> (erlang:get({Target_N67096, '$class'})):getAlphaRaster(Target_N67096) end)(array:get(0, erlang:get({local, ?MODULE, 'N66199', generatedBufferedImageArray}))),
            case (Araster =:= undefined) of
                true ->
                io:format("~ts~n", [allbinary_java:to_string("No Alpha Channel In Result")]);
                false ->
                io:format("~ts~n", [allbinary_java:to_string("Found Alpha Channel In Result")])
            end,
            ImagePersistanceUtil = 'ImagePersistanceUtil':getInstance(),
            lists:foreach(fun(Index) ->
                (erlang:get({ImagePersistanceUtil, '$class'})):saveWithBatik(ImagePersistanceUtil, 'FileWrapperUtil':wrapFile(array:get(Index, Files)), array:get(Index, erlang:get({local, ?MODULE, 'N66199', generatedBufferedImageArray})))
            end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N66199', generatedBufferedImageArray})) - 1)),
            (fun(Target_N67457) -> (erlang:get({Target_N67457, '$class'})):repaint(Target_N67457) end)((fun(Target_N67464) -> (erlang:get({Target_N67464, '$class'})):getParent(Target_N67464) end)(erlang:get({This, jouter})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'}), E)
        end.

