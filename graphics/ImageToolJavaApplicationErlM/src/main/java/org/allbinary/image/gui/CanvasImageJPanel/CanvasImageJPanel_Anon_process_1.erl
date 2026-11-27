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
% package org.allbinary.image.gui.CanvasImageJPanel
% import java.awt.Graphics
% import java.awt.image.BufferedImage
% import java.awt.image.RenderedImage
% import java.io.File
% import java.io.IOException
% import javax.imageio.ImageIO
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.image.CanvasExpandUtil
% import org.allbinary.media.image.CanvasTrimUtil
% import org.allbinary.media.image.ImageProcessedVisitor
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import org.allbinary.image.gui.CanvasImageJPanel

-module('CanvasImageJPanel_Anon_process_1').
-allbinary_package('org.allbinary.image.gui.CanvasImageJPanel').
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
            CanvasTrimUtil = 'CanvasTrimUtil':getInstance(),
            CanvasExpandUtil = 'CanvasExpandUtil':getInstance(),
            LeftReduction = allbinary_java:to_string((fun(Target_N66521) -> (erlang:get({Target_N66521, '$class'})):getText(Target_N66521) end)(erlang:get({erlang:get({This, jouter}), widthReductionTextField1}))),
            TopReduction = allbinary_java:to_string((fun(Target_N66589) -> (erlang:get({Target_N66589, '$class'})):getText(Target_N66589) end)(erlang:get({erlang:get({This, jouter}), heightReductionTextField1}))),
            WidthReduction = allbinary_java:to_string((fun(Target_N66657) -> (erlang:get({Target_N66657, '$class'})):getText(Target_N66657) end)(erlang:get({erlang:get({This, jouter}), widthReductionTextField}))),
            HeightReduction = allbinary_java:to_string((fun(Target_N66725) -> (erlang:get({Target_N66725, '$class'})):getText(Target_N66725) end)(erlang:get({erlang:get({This, jouter}), heightReductionTextField}))),
            case ((((LeftReduction =< 0) orelse (TopReduction =< 0)) orelse (WidthReduction =< 0)) orelse (HeightReduction =< 0)) of
                true ->
                (erlang:get({CanvasTrimUtil, '$class'})):process(CanvasTrimUtil, (fun(Target_N66935) -> (erlang:get({Target_N66935, '$class'})):getImageProcessorInput(Target_N66935) end)(erlang:get({This, jouter})), (-LeftReduction), (-TopReduction), (-WidthReduction), (-HeightReduction), erlang:get({This, jouter}));
                false ->
                (erlang:get({CanvasExpandUtil, '$class'})):process(CanvasExpandUtil, (fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):getImageProcessorInput(Target_N66869) end)(erlang:get({This, jouter})), LeftReduction, TopReduction, erlang:get({This, jouter}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'}), E)
        end.

