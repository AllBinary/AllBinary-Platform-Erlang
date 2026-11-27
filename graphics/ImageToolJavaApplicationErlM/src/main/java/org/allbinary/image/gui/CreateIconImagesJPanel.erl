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
% package org.allbinary.image.gui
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
% import org.allbinary.image.gui.CreateIconImagesJPanel.CreateIconImagesJPanel_Anon_process_1
% import org.allbinary.image.gui.CreateIconImagesJPanel.CreateIconImagesJPanel_Anon_initComponents_1

-module('CreateIconImagesJPanel').
-allbinary_package('org.allbinary.image.gui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageProcessorInputCompositeInterface
-allbinary_super(['JPanel']).
-allbinary_implements(['ImageProcessorInputCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, imageProcessorInput, undefined),
    allbinary_java:init_field(This, aboveJButton, undefined),
    ok.


new(ImageProcessorInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
        'JPanel':'$init'(This),
        init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, imageProcessorInput}, ImageProcessorInput),
        erlang:put({local, ?MODULE, 'N66288', numberStringArray}, array:new(101, {default, undefined})),
        erlang:put({local, ?MODULE, 'N66288', numberStringArray}, array:set(0, allbinary_java:to_string((-1)), erlang:get({local, ?MODULE, 'N66288', numberStringArray}))),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66288', numberStringArray}, array:set(Index, allbinary_java:to_string(Index), erlang:get({local, ?MODULE, 'N66288', numberStringArray})))
        end, lists:seq(1, 100 - 1)),
        Araster = (fun(Target_N66592) -> (erlang:get({Target_N66592, '$class'})):getAlphaRaster(Target_N66592) end)(array:get(0, (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):getBufferedImageArray(Target_N66606) end)(erlang:get({This, imageProcessorInput})))),
        case (Araster =:= undefined) of
            true ->
            io:format("~ts~n", [allbinary_java:to_string("there is no Alpha channel!!!!!!!!!")]);
            false ->
            io:format("~ts~n", [allbinary_java:to_string("Alpha channel found !")])
        end.

process(This) ->
        (fun(Target_N66810) -> (erlang:get({Target_N66810, '$class'})):start(Target_N66810) end)('CreateIconImagesJPanel_Anon_process_1':new(This)).

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

initComponents(This) ->
        erlang:put({This, aboveJButton}, 'JButton':new()),
        (fun(Target_N67012) -> (erlang:get({Target_N67012, '$class'})):setText(Target_N67012, "Process") end)(erlang:get({This, aboveJButton})),
        (fun(Target_N67042) -> (erlang:get({Target_N67042, '$class'})):addActionListener(Target_N67042, 'CreateIconImagesJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, aboveJButton})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):addGroup(Target_N67171, (fun(Target_N67223) -> (erlang:get({Target_N67223, '$class'})):addGap(Target_N67223, 0, 335, 'Short':'MAX_VALUE'()) end)((fun(Target_N67230) -> (erlang:get({Target_N67230, '$class'})):addComponent(Target_N67230, erlang:get({This, aboveJButton})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N67318) -> (erlang:get({Target_N67318, '$class'})):addGroup(Target_N67318, (fun(Target_N67370) -> (erlang:get({Target_N67370, '$class'})):addContainerGap(Target_N67370, 286, 'Short':'MAX_VALUE'()) end)((fun(Target_N67377) -> (erlang:get({Target_N67377, '$class'})):addComponent(Target_N67377, erlang:get({This, aboveJButton})) end)((fun(Target_N67384) -> (erlang:get({Target_N67384, '$class'})):addContainerGap(Target_N67384) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

aboveJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

