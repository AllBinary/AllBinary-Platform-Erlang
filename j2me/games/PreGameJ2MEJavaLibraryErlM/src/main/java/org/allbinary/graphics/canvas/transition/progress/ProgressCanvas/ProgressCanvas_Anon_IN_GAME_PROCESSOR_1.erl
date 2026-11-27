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
% package org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.NullCanvas
% import javax.microedition.lcdui.NullCommandListener
% import org.allbinary.canvas.Processor
% import org.allbinary.canvas.RunnableCanvas
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.form.item.ABCustomGaugeItem
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.midlet.AllBinaryMidlet
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.thread.ThreadPool
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas

-module('ProgressCanvas_Anon_IN_GAME_PROCESSOR_1').
-allbinary_package('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Processor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Processor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, pathFindingThreadPool, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'Processor':'$init'(This),
        init_fields(This),
        erlang:put({This, pathFindingThreadPool}, 'PathFindingThreadPool':getInstance()).

% throws Exception
process(This) ->
        (fun(Target_N66381) -> (erlang:get({Target_N66381, '$class'})):runAPriorityTask(Target_N66381) end)(erlang:get({This, pathFindingThreadPool})).

