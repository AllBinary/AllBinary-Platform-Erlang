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
% package org.allbinary.image.gui.MirrorSpriteImageJPanel
% import java.awt.Graphics
% import java.awt.image.BufferedImage
% import java.awt.image.RenderedImage
% import java.io.File
% import javax.imageio.ImageIO
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.image.BufferedImageUtil2
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.MirrorImageUtil
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JLabel
% import javax.swing.JLayeredPane
% import javax.swing.JPanel
% import org.allbinary.image.gui.MirrorSpriteImageJPanel

-module('MirrorSpriteImageJPanel_Anon_process_1').
-allbinary_package('org.allbinary.image.gui.MirrorSpriteImageJPanel').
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
            erlang:put({local, ?MODULE, 'N66150', generatedBufferedImageArray}, undefined),
            ImageProcessorInput = (fun(Target_N66266) -> (erlang:get({Target_N66266, '$class'})):getImageProcessorInput(Target_N66266) end)(erlang:get({This, jouter})),
            BufferedImageArray = (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66150', generatedBufferedImageArray}, (fun(Target_N66374) -> (erlang:get({Target_N66374, '$class'})):getImages(Target_N66374, array:get(Index, BufferedImageArray), (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):isSelected(Target_N66419) end)(erlang:get({erlang:get({This, jouter}), verticleJCheckBox})), (fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):isSelected(Target_N66441) end)(erlang:get({erlang:get({This, jouter}), horizontalJCheckBox}))) end)('MirrorImageUtil':getInstance())),
                erlang:put({erlang:get({This, jouter}), result}, (fun(Target_N66488) -> (erlang:get({Target_N66488, '$class'})):createSpriteImage(Target_N66488, erlang:get({local, ?MODULE, 'N66150', generatedBufferedImageArray})) end)('BufferedImageUtil2':getInstance())),
                (fun(Target_N66528) -> (erlang:get({Target_N66528, '$class'})):repaint(Target_N66528) end)((fun(Target_N66535) -> (erlang:get({Target_N66535, '$class'})):getParent(Target_N66535) end)(erlang:get({This, jouter}))),
                erlang:put({local, ?MODULE, 'N66150', file}, array:get(Index, (erlang:get({ImageProcessorInput, '$class'})):getFiles(ImageProcessorInput))),
                case (not (fun(Target_N66613) -> (erlang:get({Target_N66613, '$class'})):isSelected(Target_N66613) end)(erlang:get({erlang:get({This, jouter}), writeOverOriginalJCheckBox}))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66150', filePath}, (fun(Target_N66652) -> (erlang:get({Target_N66652, '$class'})):getAbsolutePath(Target_N66652) end)(erlang:get({local, ?MODULE, 'N66150', file}))),
                    ExtensionIndex = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66150', filePath}), erlang:get({erlang:get({erlang:get({This, jouter}), imageStrings}), 'PNG_EXTENSION'})),
                    erlang:put({local, ?MODULE, 'N66150', filePath}, allbinary_java:string_concat([allbinary_java:string_concat([string:slice(erlang:get({local, ?MODULE, 'N66150', filePath}), 0, (ExtensionIndex) - (0)), "_mirror"]), erlang:get({erlang:get({erlang:get({This, jouter}), imageStrings}), 'PNG_EXTENSION'})])),
                    (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat(["Renamed File: ", erlang:get({local, ?MODULE, 'N66150', filePath})]), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'})),
                    erlang:put({local, ?MODULE, 'N66150', file}, 'JavaFile':new(erlang:get({local, ?MODULE, 'N66150', filePath})));
                    false -> ok
                end,
                IsWritten = 'ImageIO':write(erlang:get({erlang:get({This, jouter}), result}), erlang:get({erlang:get({erlang:get({This, jouter}), imageStrings}), 'PNG'}), erlang:get({local, ?MODULE, 'N66150', file})),
                (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["File: ", erlang:get({local, ?MODULE, 'N66150', file})]), " Wrote: "]), IsWritten]), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'}))
            end, lists:seq(0, array:size(BufferedImageArray) - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'}), E)
        end.

