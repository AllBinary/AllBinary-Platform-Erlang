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
        erlang:put({local, ?MODULE, 'N66244', numberStringArray}, array:new(101, {default, undefined})),
        erlang:put({local, ?MODULE, 'N66244', numberStringArray}, array:set(0, allbinary_java:to_string((-1)), erlang:get({local, ?MODULE, 'N66244', numberStringArray}))),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66244', numberStringArray}, array:set(Index, allbinary_java:to_string(Index), erlang:get({local, ?MODULE, 'N66244', numberStringArray})))
        end, lists:seq(1, 100 - 1)),
        Araster = (fun(Target_N66548) -> (erlang:get({Target_N66548, '$class'})):getAlphaRaster(Target_N66548) end)(array:get(0, (fun(Target_N66562) -> (erlang:get({Target_N66562, '$class'})):getBufferedImageArray(Target_N66562) end)(erlang:get({This, imageProcessorInput})))),
        case (Araster =:= undefined) of
            true ->
            io:format("~ts~n", [allbinary_java:to_string("there is no Alpha channel!!!!!!!!!")]);
            false ->
            io:format("~ts~n", [allbinary_java:to_string("Alpha channel found !")])
        end.

process(This) ->
        (fun(Target_N66766) -> (erlang:get({Target_N66766, '$class'})):start(Target_N66766) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

initComponents(This) ->
        erlang:put({This, aboveJButton}, 'JButton':new()),
        (fun(Target_N68849) -> (erlang:get({Target_N68849, '$class'})):setText(Target_N68849, "Process") end)(erlang:get({This, aboveJButton})),
        (fun(Target_N68879) -> (erlang:get({Target_N68879, '$class'})):addActionListener(Target_N68879, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, aboveJButton})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N69076) -> (erlang:get({Target_N69076, '$class'})):addGroup(Target_N69076, (fun(Target_N69128) -> (erlang:get({Target_N69128, '$class'})):addGap(Target_N69128, 0, 335, 'Short':'MAX_VALUE'()) end)((fun(Target_N69135) -> (erlang:get({Target_N69135, '$class'})):addComponent(Target_N69135, erlang:get({This, aboveJButton})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N69223) -> (erlang:get({Target_N69223, '$class'})):addGroup(Target_N69223, (fun(Target_N69275) -> (erlang:get({Target_N69275, '$class'})):addContainerGap(Target_N69275, 286, 'Short':'MAX_VALUE'()) end)((fun(Target_N69282) -> (erlang:get({Target_N69282, '$class'})):addComponent(Target_N69282, erlang:get({This, aboveJButton})) end)((fun(Target_N69289) -> (erlang:get({Target_N69289, '$class'})):addContainerGap(Target_N69289) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

aboveJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

