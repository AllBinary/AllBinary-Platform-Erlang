% Generated Code Do Not Modify
% package javax.microedition.lcdui
% import java.util.Stack

-module('NullCanvas').
-allbinary_package('javax.microedition.lcdui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Canvas']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Canvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_CANVAS'}, 'NullCanvas':new()),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Canvas':'$init'(This),
    init_fields(This),
        ok.

setFullScreenMode(This, Mode) when is_boolean(Mode) ->
        ok;
setFullScreenMode(This, Argument1) ->
    'Canvas':setFullScreenMode(This, Argument1).

sizeChanged(This, W, H) when is_integer(W), is_integer(H) ->
        ok;
sizeChanged(This, Argument1, Argument2) ->
    'Canvas':sizeChanged(This, Argument1, Argument2).

getCommandStack(This) ->
        erlang:error({'RuntimeException'}).

isCommand(This, Command) ->
        erlang:error({'RuntimeException'}).

addCommand(This, Command) ->
        ok.

removeCommand(This, Command) ->
        ok.

removeAllCommands(This) ->
        ok.

setCommandListener(This, L) ->
        ok.

getCustomCommandListener(This) ->
        erlang:error({'RuntimeException'}).

isPaused(This) ->
        erlang:error({'RuntimeException'}).

removePauseCommand(This) ->
        ok.

pause(This) ->
        ok.

unPause(This) ->
        ok.

% throws Exception
process(This) ->
        ok.

paint(This, Graphics) ->
        ok.

destroy(This) ->
        ok.

setPaused(This, IsPaused) when is_boolean(IsPaused) ->
        erlang:error({'RuntimeException'});
setPaused(This, Argument1) ->
    'Canvas':setPaused(This, Argument1).

pointerDragged(This, X, Y) when is_integer(X), is_integer(Y) ->
        ok;
pointerDragged(This, Argument1, Argument2) ->
    'Canvas':pointerDragged(This, Argument1, Argument2).

pointerPressed(This, X, Y) when is_integer(X), is_integer(Y) ->
        ok;
pointerPressed(This, Argument1, Argument2) ->
    'Canvas':pointerPressed(This, Argument1, Argument2).

pointerReleased(This, X, Y) when is_integer(X), is_integer(Y) ->
        ok;
pointerReleased(This, Argument1, Argument2) ->
    'Canvas':pointerReleased(This, Argument1, Argument2).

