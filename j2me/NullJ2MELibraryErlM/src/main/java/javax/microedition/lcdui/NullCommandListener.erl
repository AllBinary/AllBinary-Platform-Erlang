% Generated Code Do Not Modify
% package javax.microedition.lcdui

-module('NullCommandListener').
-allbinary_package('javax.microedition.lcdui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CommandListener
-allbinary_implements(['CommandListener']).

static_init() ->
    erlang:put({?MODULE, 'NULL_COMMAND_LISTENER'}, 'NullCommandListener':new()),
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
    init_fields(This).


commandAction(This, C, D) ->
        ok.

