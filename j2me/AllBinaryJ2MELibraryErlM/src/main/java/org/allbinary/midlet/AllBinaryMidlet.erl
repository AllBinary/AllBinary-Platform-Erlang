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
% package org.allbinary.midlet
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Display
% import javax.microedition.lcdui.Displayable
% import javax.microedition.lcdui.NullCanvas
% import javax.microedition.midlet.MIDlet
% import javax.microedition.midlet.MIDletStateChangeException
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.system.Memory
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ABHashtable

-module('AllBinaryMidlet').
-allbinary_package('org.allbinary.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CommandListener
-allbinary_super(['MIDlet']).
-allbinary_implements(['CommandListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MIDlet', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_ALLBINARY_MIDLET'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'SET_DISPLAY'}, "setDisplay"),
    erlang:put({This, 'SETTING_'}, "Setting: "),
    erlang:put({This, '_DISPLAY_'}, " Display: "),
    erlang:put({This, 'SETTING_NO_TITLE'}, "Setting: No Title, Display: "),
    erlang:put({This, hashtable}, (fun(Target_N66613) -> (erlang:get({Target_N66613, '$class'})):createHashtable(Target_N66613) end)('StdUtil':getInstance())),
    allbinary_java:init_field(This, midletDestroyed, false),
    ok.


getNullInstance() ->
        case (erlang:get(allbinary_java:static_key('AllBinaryMidlet', 'NULL_ALLBINARY_MIDLET')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('AllBinaryMidlet', 'NULL_ALLBINARY_MIDLET'), 'AllBinaryMidlet':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('AllBinaryMidlet', 'NULL_ALLBINARY_MIDLET')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'MIDlet':'$init'(This),
    init_fields(This),
        (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):putF(Target_N66708, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, "AllBinaryMidlet::AllBinaryMidlet") end)(erlang:get({This, logUtil})).

setDisplay(This, NewDisplay) ->
        erlang:put({local, ?MODULE, 'N66771', title}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        case (NewDisplay =/= erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))) of
            true ->
            erlang:put({local, ?MODULE, 'N66771', title}, (erlang:get({NewDisplay, '$class'})):getTitle(NewDisplay)),
            (fun(Target_N66903) -> (erlang:get({Target_N66903, '$class'})):putF(Target_N66903, (fun(Target_N66923) -> (erlang:get({Target_N66923, '$class'})):toString(Target_N66923) end)((fun(Target_N66930) -> (erlang:get({Target_N66930, '$class'})):append(Target_N66930, (fun(Target_N67014) -> (erlang:get({Target_N67014, '$class'})):toString(Target_N67014, NewDisplay) end)('StringUtil':getInstance())) end)((fun(Target_N66937) -> (erlang:get({Target_N66937, '$class'})):append(Target_N66937, erlang:get({This, '_DISPLAY_'})) end)((fun(Target_N66944) -> (erlang:get({Target_N66944, '$class'})):append(Target_N66944, erlang:get({local, ?MODULE, 'N66771', title})) end)((fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):append(Target_N66951, erlang:get({This, 'SETTING_'})) end)('StringMaker':new()))))), This, erlang:get({This, 'SET_DISPLAY'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Display = (erlang:get({This, '$class'})):getDisplay(This),
        (erlang:get({Display, '$class'})):setCurrent(Display, NewDisplay).

getDisplay(This) ->
        'Display':getDisplay(This).

getCurrentDisplayable(This) ->
        (fun(Target_N67263) -> (erlang:get({Target_N67263, '$class'})):getCurrent(Target_N67263) end)('Display':getDisplay(This)).

setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        erlang:put({This, midletDestroyed}, Destroyed);
setDestroyed(This, Argument1) ->
    'MIDlet':setDestroyed(This, Argument1).

isDestroyed(This) ->
        erlang:get({This, midletDestroyed}).

% throws MIDletStateChangeException
startApp(This) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

pauseApp(This) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

destroyAppInRunnable(This, Unconditional, IsProgress) when is_boolean(Unconditional), is_boolean(IsProgress) ->
        ok;
destroyAppInRunnable(This, Argument1, Argument2) ->
    'MIDlet':destroyAppInRunnable(This, Argument1, Argument2).

destroyApp(This, Unconditional) when is_boolean(Unconditional) ->
        METHOD_NAME = "AllBinaryMidlet::destroyApp",
        try
            (fun(Target_N67730) -> (erlang:get({Target_N67730, '$class'})):putF(Target_N67730, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            'PreLogUtil':put('Memory':getInfo(), This, METHOD_NAME),
            (erlang:get({This, '$class'})):setDestroyed(This, true)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67870) -> (erlang:get({Target_N67870, '$class'})):put(Target_N67870, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, METHOD_NAME, E) end)(erlang:get({This, logUtil}))
        end;
destroyApp(This, Argument1) ->
    'MIDlet':destroyApp(This, Argument1).

% throws Exception
setStartStateHashtable(This, Hashtable) ->
        (fun(Target_N68015) -> (erlang:get({Target_N68015, '$class'})):putF(Target_N68015, (fun(Target_N68035) -> (erlang:get({Target_N68035, '$class'})):toString(Target_N68035) end)((fun(Target_N68042) -> (erlang:get({Target_N68042, '$class'})):append(Target_N68042, (fun(Target_N68098) -> (erlang:get({Target_N68098, '$class'})):toString(Target_N68098, Hashtable) end)('StringUtil':getInstance())) end)((fun(Target_N68049) -> (erlang:get({Target_N68049, '$class'})):append(Target_N68049, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, "setStartStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:put({This, hashtable}, Hashtable).

% throws Exception
getStartStateHashtable(This) ->
        (fun(Target_N68259) -> (erlang:get({Target_N68259, '$class'})):putF(Target_N68259, (fun(Target_N68279) -> (erlang:get({Target_N68279, '$class'})):toString(Target_N68279) end)((fun(Target_N68286) -> (erlang:get({Target_N68286, '$class'})):append(Target_N68286, (fun(Target_N68342) -> (erlang:get({Target_N68342, '$class'})):toString(Target_N68342, erlang:get({This, hashtable})) end)('StringUtil':getInstance())) end)((fun(Target_N68293) -> (erlang:get({Target_N68293, '$class'})):append(Target_N68293, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, "getStartStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:get({This, hashtable}).

% throws Exception
getCurrentStateHashtable(This) ->
        (fun(Target_N68471) -> (erlang:get({Target_N68471, '$class'})):putF(Target_N68471, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:get({'StdUtil':getInstance(), 'NULL_TABLE'}).

commandAction(This, Command, Displayable) ->
        ok.

