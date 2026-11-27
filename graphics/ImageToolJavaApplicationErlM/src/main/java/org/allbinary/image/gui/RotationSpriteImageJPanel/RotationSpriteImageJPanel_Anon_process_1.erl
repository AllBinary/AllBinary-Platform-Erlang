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
% package org.allbinary.image.gui.RotationSpriteImageJPanel
% import java.awt.Graphics
% import java.awt.image.BufferedImage
% import java.awt.image.RenderedImage
% import java.io.File
% import javax.imageio.ImageIO
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.image.ImageJ2SERotationUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.DefaultComboBoxModel
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JComboBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import org.allbinary.image.gui.RotationSpriteImageJPanel

-module('RotationSpriteImageJPanel_Anon_process_1').
-allbinary_package('org.allbinary.image.gui.RotationSpriteImageJPanel').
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
            erlang:put({local, ?MODULE, 'N66220', generatedBufferedImageArray}, undefined),
            ImageProcessorInput = (fun(Target_N66329) -> (erlang:get({Target_N66329, '$class'})):getImageProcessorInput(Target_N66329) end)(erlang:get({This, jouter})),
            BufferedImageArray = (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput),
            lists:foreach(fun(Index) ->
                TotalFrames = allbinary_java:to_string((fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):getSelectedItem(Target_N66446) end)(erlang:get({erlang:get({This, jouter}), totalFramesJComboBox}))),
                TotalAngle = allbinary_java:to_string((fun(Target_N66526) -> (erlang:get({Target_N66526, '$class'})):getSelectedItem(Target_N66526) end)(erlang:get({erlang:get({This, jouter}), totalAngleJComboBox}))),
                erlang:put({local, ?MODULE, 'N66220', generatedBufferedImageArray}, (fun(Target_N66590) -> (erlang:get({Target_N66590, '$class'})):getRotatedImages(Target_N66590, array:get(Index, BufferedImageArray), TotalFrames, TotalAngle) end)('ImageJ2SERotationUtil':getInstance())),
                erlang:put({erlang:get({This, jouter}), result}, (fun(Target_N66676) -> (erlang:get({Target_N66676, '$class'})):createSpriteImage(Target_N66676, erlang:get({local, ?MODULE, 'N66220', generatedBufferedImageArray})) end)('ImageJ2SERotationUtil':getInstance())),
                (fun(Target_N66716) -> (erlang:get({Target_N66716, '$class'})):repaint(Target_N66716) end)((fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):getParent(Target_N66723) end)(erlang:get({This, jouter}))),
                erlang:put({local, ?MODULE, 'N66220', file}, array:get(Index, (erlang:get({ImageProcessorInput, '$class'})):getFiles(ImageProcessorInput))),
                case (not (fun(Target_N66801) -> (erlang:get({Target_N66801, '$class'})):isSelected(Target_N66801) end)(erlang:get({erlang:get({This, jouter}), writeOverOriginalJCheckBox}))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66220', filePath}, (fun(Target_N66840) -> (erlang:get({Target_N66840, '$class'})):getAbsolutePath(Target_N66840) end)(erlang:get({local, ?MODULE, 'N66220', file}))),
                    ExtensionIndex = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66220', filePath}), erlang:get({erlang:get({erlang:get({This, jouter}), imageStrings}), 'PNG_EXTENSION'})),
                    erlang:put({local, ?MODULE, 'N66220', filePath}, (fun(Target_N66955) -> (erlang:get({Target_N66955, '$class'})):toString(Target_N66955) end)((fun(Target_N66962) -> (erlang:get({Target_N66962, '$class'})):append(Target_N66962, erlang:get({erlang:get({erlang:get({This, jouter}), imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N66969) -> (erlang:get({Target_N66969, '$class'})):append(Target_N66969, "sprite") end)((fun(Target_N66976) -> (erlang:get({Target_N66976, '$class'})):append(Target_N66976, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((fun(Target_N66983) -> (erlang:get({Target_N66983, '$class'})):append(Target_N66983, string:slice(erlang:get({local, ?MODULE, 'N66220', filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new())))))),
                    (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat(["New File Path: ", erlang:get({local, ?MODULE, 'N66220', filePath})]), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'})),
                    erlang:put({local, ?MODULE, 'N66220', file}, 'JavaFile':new(erlang:get({local, ?MODULE, 'N66220', filePath})));
                    false -> ok
                end,
                IsWritten = 'ImageIO':write(erlang:get({erlang:get({This, jouter}), result}), erlang:get({erlang:get({erlang:get({This, jouter}), imageStrings}), 'PNG'}), erlang:get({local, ?MODULE, 'N66220', file})),
                (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["File: ", erlang:get({local, ?MODULE, 'N66220', file})]), " Wrote: "]), IsWritten]), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'}))
            end, lists:seq(0, array:size(BufferedImageArray) - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'}), E)
        end.

