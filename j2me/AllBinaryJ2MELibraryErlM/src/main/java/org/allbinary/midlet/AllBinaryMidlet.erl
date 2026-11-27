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
% import javax.microedition.lcdui.MidpDisplay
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
    erlang:put({This, hashtable}, (fun(Target_N66614) -> (erlang:get({Target_N66614, '$class'})):createHashtable(Target_N66614) end)('StdUtil':getInstance())),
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
        (fun(Target_N66709) -> (erlang:get({Target_N66709, '$class'})):putF(Target_N66709, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, "AllBinaryMidlet::AllBinaryMidlet") end)(erlang:get({This, logUtil})).

setDisplay(This, NewDisplay) ->
        erlang:put({local, ?MODULE, 'N66772', title}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        case (NewDisplay =/= erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))) of
            true ->
            erlang:put({local, ?MODULE, 'N66772', title}, (erlang:get({NewDisplay, '$class'})):getTitle(NewDisplay)),
            (fun(Target_N66904) -> (erlang:get({Target_N66904, '$class'})):putF(Target_N66904, (fun(Target_N66924) -> (erlang:get({Target_N66924, '$class'})):toString(Target_N66924) end)((fun(Target_N66931) -> (erlang:get({Target_N66931, '$class'})):append(Target_N66931, (fun(Target_N67015) -> (erlang:get({Target_N67015, '$class'})):toString(Target_N67015, NewDisplay) end)('StringUtil':getInstance())) end)((fun(Target_N66938) -> (erlang:get({Target_N66938, '$class'})):append(Target_N66938, erlang:get({This, '_DISPLAY_'})) end)((fun(Target_N66945) -> (erlang:get({Target_N66945, '$class'})):append(Target_N66945, erlang:get({local, ?MODULE, 'N66772', title})) end)((fun(Target_N66952) -> (erlang:get({Target_N66952, '$class'})):append(Target_N66952, erlang:get({This, 'SETTING_'})) end)('StringMaker':new()))))), This, erlang:get({This, 'SET_DISPLAY'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Display = (erlang:get({This, '$class'})):getDisplay(This),
        (erlang:get({Display, '$class'})):setCurrent(Display, NewDisplay).

getDisplay(This) ->
        'MidpDisplay':getDisplay(This).

getCurrentDisplayable(This) ->
        (fun(Target_N67267) -> (erlang:get({Target_N67267, '$class'})):getCurrent(Target_N67267) end)('MidpDisplay':getDisplay(This)).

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
            (fun(Target_N67735) -> (erlang:get({Target_N67735, '$class'})):putF(Target_N67735, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            'PreLogUtil':put('Memory':getInfo(), This, METHOD_NAME),
            (erlang:get({This, '$class'})):setDestroyed(This, true)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67875) -> (erlang:get({Target_N67875, '$class'})):put(Target_N67875, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, METHOD_NAME, E) end)(erlang:get({This, logUtil}))
        end;
destroyApp(This, Argument1) ->
    'MIDlet':destroyApp(This, Argument1).

% throws Exception
setStartStateHashtable(This, Hashtable) ->
        (fun(Target_N68020) -> (erlang:get({Target_N68020, '$class'})):putF(Target_N68020, (fun(Target_N68040) -> (erlang:get({Target_N68040, '$class'})):toString(Target_N68040) end)((fun(Target_N68047) -> (erlang:get({Target_N68047, '$class'})):append(Target_N68047, (fun(Target_N68103) -> (erlang:get({Target_N68103, '$class'})):toString(Target_N68103, Hashtable) end)('StringUtil':getInstance())) end)((fun(Target_N68054) -> (erlang:get({Target_N68054, '$class'})):append(Target_N68054, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, "setStartStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:put({This, hashtable}, Hashtable).

% throws Exception
getStartStateHashtable(This) ->
        (fun(Target_N68264) -> (erlang:get({Target_N68264, '$class'})):putF(Target_N68264, (fun(Target_N68284) -> (erlang:get({Target_N68284, '$class'})):toString(Target_N68284) end)((fun(Target_N68291) -> (erlang:get({Target_N68291, '$class'})):append(Target_N68291, (fun(Target_N68347) -> (erlang:get({Target_N68347, '$class'})):toString(Target_N68347, erlang:get({This, hashtable})) end)('StringUtil':getInstance())) end)((fun(Target_N68298) -> (erlang:get({Target_N68298, '$class'})):append(Target_N68298, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, "getStartStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:get({This, hashtable}).

% throws Exception
getCurrentStateHashtable(This) ->
        (fun(Target_N68476) -> (erlang:get({Target_N68476, '$class'})):putF(Target_N68476, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getStateHashtable") end)(erlang:get({This, logUtil})),
        erlang:get({'StdUtil':getInstance(), 'NULL_TABLE'}).

commandAction(This, Command, Displayable) ->
        ok.

