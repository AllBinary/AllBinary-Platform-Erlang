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

-module('ResizeImageJPanel_Anon_updateFor16Below_1').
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
            ImageProcessorInput = (fun(Target_N66283) -> (erlang:get({Target_N66283, '$class'})):getImageProcessorInput(Target_N66283) end)(erlang:get({This, jouter})),
            Size = array:size((erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput)),
            BufferedImageArray = (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput),
            erlang:put({local, ?MODULE, 'N66199', bufferedImage}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66199', bufferedImage}, array:get(0, BufferedImageArray)),
                (fun(Target_N66493) -> (erlang:get({Target_N66493, '$class'})):setText(Target_N66493, allbinary_java:to_string(((((allbinary_java:divide((fun(Target_N66551) -> (erlang:get({Target_N66551, '$class'})):getWidth(Target_N66551) end)(erlang:get({local, ?MODULE, 'N66199', bufferedImage})), 16)) + 1)) * 16))) end)(erlang:get({erlang:get({This, jouter}), jTextField1})),
                (fun(Target_N66592) -> (erlang:get({Target_N66592, '$class'})):setText(Target_N66592, allbinary_java:to_string(((((allbinary_java:divide((fun(Target_N66650) -> (erlang:get({Target_N66650, '$class'})):getHeight(Target_N66650) end)(erlang:get({local, ?MODULE, 'N66199', bufferedImage})), 16)) + 1)) * 16))) end)(erlang:get({erlang:get({This, jouter}), jTextField2}))
            end, lists:seq(0, Size - 1)),
            (fun(Target_N66757) -> (erlang:get({Target_N66757, '$class'})):repaint(Target_N66757) end)((fun(Target_N66764) -> (erlang:get({Target_N66764, '$class'})):getParent(Target_N66764) end)(erlang:get({This, jouter})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'}), E)
        end.

