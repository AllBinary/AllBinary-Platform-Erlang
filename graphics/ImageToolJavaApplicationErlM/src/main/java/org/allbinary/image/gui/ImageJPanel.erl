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
% package org.allbinary.image.gui
% import java.awt.Graphics
% import java.awt.image.BufferedImage
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import javax.swing.GroupLayout
% import javax.swing.JPanel

-module('ImageJPanel').
-allbinary_package('org.allbinary.image.gui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, canvasStrings}, 'CanvasStrings':getInstance()),
    erlang:put({This, isDrawn}, false),
    allbinary_java:init_field(This, bufferedImage, undefined),
    ok.


new(BufferedImage) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BufferedImage),
    This.

'$init'(This, BufferedImage) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, bufferedImage}, BufferedImage),
        (erlang:get({This, '$class'})):setSize(This, (fun(Target_N66041) -> (erlang:get({Target_N66041, '$class'})):getWidth(Target_N66041, undefined) end)(erlang:get({This, bufferedImage})), (fun(Target_N66066) -> (erlang:get({Target_N66066, '$class'})):getHeight(Target_N66066, undefined) end)(erlang:get({This, bufferedImage}))).

paint(This, Graphics) ->
        case (not erlang:get({This, isDrawn})) of
            true ->
            (fun(Target_N66163) -> (erlang:get({Target_N66163, '$class'})):putF(Target_N66163, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, canvasStrings}), 'PAINT'})) end)(erlang:get({This, logUtil})),
            (erlang:get({Graphics, '$class'})):drawImage(Graphics, erlang:get({This, bufferedImage}), 0, 0, (fun(Target_N66263) -> (erlang:get({Target_N66263, '$class'})):getWidth(Target_N66263, undefined) end)(erlang:get({This, bufferedImage})), (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):getHeight(Target_N66288, undefined) end)(erlang:get({This, bufferedImage})), undefined),
            erlang:put({This, isDrawn}, true);
            false -> ok
        end.

initComponents(This) ->
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66482) -> (erlang:get({Target_N66482, '$class'})):addGap(Target_N66482, 0, 400, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66583) -> (erlang:get({Target_N66583, '$class'})):addGap(Target_N66583, 0, 300, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

