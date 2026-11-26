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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('CommandRunnable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, commandFormInputProcessor, undefined),
    allbinary_java:init_field(This, command, undefined),
    ok.


new(CommandFormInputProcessor, Command) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CommandFormInputProcessor, Command),
    This.

'$init'(This, CommandFormInputProcessor, Command) ->
    init_fields(This),
        erlang:put({This, commandFormInputProcessor}, CommandFormInputProcessor),
        erlang:put({This, command}, Command).

run(This) ->
        try
            (fun(Target_N66041) -> (erlang:get({Target_N66041, '$class'})):putF(Target_N66041, erlang:get({erlang:get({This, commonStrings}), 'START_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            Canvas = (fun(Target_N66123) -> (erlang:get({Target_N66123, '$class'})):getCanvas(Target_N66123) end)(erlang:get({This, commandFormInputProcessor})),
            CommandListener = (erlang:get({Canvas, '$class'})):getCustomCommandListener(Canvas),
            (erlang:get({CommandListener, '$class'})):commandAction(CommandListener, erlang:get({This, command}), Canvas),
            (fun(Target_N66253) -> (erlang:get({Target_N66253, '$class'})):putF(Target_N66253, erlang:get({erlang:get({This, commonStrings}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66332) -> (erlang:get({Target_N66332, '$class'})):put(Target_N66332, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

