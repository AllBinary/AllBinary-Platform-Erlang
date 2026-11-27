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
% package org.allbinary.image.gui.RotationImageJPanel
% import java.awt.Graphics
% import java.awt.image.BufferedImage
% import java.awt.image.RenderedImage
% import java.io.File
% import java.io.IOException
% import javax.imageio.ImageIO
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.image.ImageArrayRotationUtil
% import org.allbinary.media.image.ImageProcessedVisitor
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageStrings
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
% import org.allbinary.image.gui.RotationImageJPanel

-module('RotationImageJPanel_Anon_process_1').
-allbinary_package('org.allbinary.image.gui.RotationImageJPanel').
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
            AngleAsString = (fun(Target_N66302) -> (erlang:get({Target_N66302, '$class'})):getSelectedItem(Target_N66302) end)(erlang:get({erlang:get({This, jouter}), totalAngleJComboBox})),
            (fun(Target_N66352) -> (erlang:get({Target_N66352, '$class'})):process(Target_N66352, (fun(Target_N66377) -> (erlang:get({Target_N66377, '$class'})):getImageProcessorInput(Target_N66377) end)(erlang:get({This, jouter})), AngleAsString, erlang:get({This, jouter})) end)('ImageArrayRotationUtil':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'}), E)
        end.

