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

-module('SpriteSplitterImageJPanel_Anon_process_1').
-allbinary_package('org.allbinary.image.gui.SpriteSplitterImageJPanel').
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
            SpriteSplitterUtil = 'SpriteSplitterUtil':getInstance(),
            SpriteType = (fun(Target_N66467) -> (erlang:get({Target_N66467, '$class'})):getSelectedItem(Target_N66467) end)(erlang:get({erlang:get({This, jouter}), spriteTypeJComboBox})),
            TotalFrames = allbinary_java:to_string((fun(Target_N66549) -> (erlang:get({Target_N66549, '$class'})):getSelectedItem(Target_N66549) end)(erlang:get({erlang:get({This, jouter}), totalFramesJComboBox}))),
            TotalAnimations = allbinary_java:to_string((fun(Target_N66633) -> (erlang:get({Target_N66633, '$class'})):getSelectedItem(Target_N66633) end)(erlang:get({erlang:get({This, jouter}), totalAnimationsJComboBox}))),
            WidthReduction = allbinary_java:to_string((fun(Target_N66714) -> (erlang:get({Target_N66714, '$class'})):getText(Target_N66714) end)(erlang:get({erlang:get({This, jouter}), widthReductionTextField}))),
            HeightReduction = allbinary_java:to_string((fun(Target_N66782) -> (erlang:get({Target_N66782, '$class'})):getText(Target_N66782) end)(erlang:get({erlang:get({This, jouter}), heightReductionTextField}))),
            IncreaseWidth = allbinary_java:to_string((fun(Target_N66850) -> (erlang:get({Target_N66850, '$class'})):getText(Target_N66850) end)(erlang:get({erlang:get({This, jouter}), increaseWidthTextField}))),
            IncreaseHeight = allbinary_java:to_string((fun(Target_N66918) -> (erlang:get({Target_N66918, '$class'})):getText(Target_N66918) end)(erlang:get({erlang:get({This, jouter}), increaseHeightTextField}))),
            (erlang:get({SpriteSplitterUtil, '$class'})):process(SpriteSplitterUtil, (fun(Target_N66971) -> (erlang:get({Target_N66971, '$class'})):getImageProcessorInput(Target_N66971) end)(erlang:get({This, jouter})), TotalFrames, TotalAnimations, WidthReduction, HeightReduction, IncreaseWidth, IncreaseHeight, SpriteType, erlang:get({This, jouter}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'}), E)
        end.

