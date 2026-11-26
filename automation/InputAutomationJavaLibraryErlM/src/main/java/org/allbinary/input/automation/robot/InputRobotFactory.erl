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
% package org.allbinary.input.automation.robot
% import java.awt.GraphicsDevice
% import java.awt.GraphicsEnvironment
% import java.util.Collection
% import java.util.Iterator
% import java.util.Set
% import javax.help.HelpSet
% import javax.help.event.HelpSetEvent
% import javax.help.event.HelpSetListener
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.help.JavaHelpSetNotifier
% import org.allbinary.logic.java.anyType.InterfaceUtil
% import org.allbinary.logic.system.loader.SecuredNativeLibraryInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable

-module('InputRobotFactory').
-allbinary_package('org.allbinary.input.automation.robot').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, inputRobotFactory}, 'InputRobotFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, hashtable}, (fun(Target_N66207) -> (erlang:get({Target_N66207, '$class'})):createHashtable(Target_N66207) end)('StdUtil':getInstance())),
    allbinary_java:init_field(This, helpSetListenerInterface, undefined),
    ok.


% throws Exception
getInstance() ->
        erlang:get(allbinary_java:static_key('InputRobotFactory', inputRobotFactory)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        try
            Graphenv = 'GraphicsEnvironment':getLocalGraphicsEnvironment(),
            Screens = (erlang:get({Graphenv, '$class'})):getScreenDevices(Graphenv),
            erlang:put({local, ?MODULE, 'N66295', inputRobotInterface}, undefined),
            lists:foreach(fun(I) ->
                erlang:put({local, ?MODULE, 'N66295', inputRobotInterface}, 'InputRobot':new(array:get(I, Screens))),
                (fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):putF(Target_N66518, allbinary_java:string_concat(["Adding Robot: ", (fun(Target_N66546) -> (erlang:get({Target_N66546, '$class'})):getName(Target_N66546) end)(erlang:get({local, ?MODULE, 'N66295', inputRobotInterface}))]), This, "getRobots") end)(erlang:get({This, logUtil})),
                (fun(Target_N66576) -> (erlang:get({Target_N66576, '$class'})):put(Target_N66576, (fun(Target_N66596) -> (erlang:get({Target_N66596, '$class'})):getName(Target_N66596) end)(erlang:get({local, ?MODULE, 'N66295', inputRobotInterface})), erlang:get({local, ?MODULE, 'N66295', inputRobotInterface})) end)((erlang:get({This, '$class'})):get(This))
            end, lists:seq(0, array:size(Screens) - 1)),
            (fun(Target_N66700) -> (erlang:get({Target_N66700, '$class'})):putF(Target_N66700, allbinary_java:string_concat(["Number Of Robots: ", (fun(Target_N66728) -> (erlang:get({Target_N66728, '$class'})):size(Target_N66728) end)(erlang:get({This, hashtable}))]), This, "getRobots") end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66773) -> (erlang:get({Target_N66773, '$class'})):putF(Target_N66773, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        end.

addListener(This, HelpSetListenerInterface) ->
        erlang:put({This, helpSetListenerInterface}, HelpSetListenerInterface).

% throws Exception
add(This, InputRobotInterface) ->
        (fun(Target_N66964) -> (erlang:get({Target_N66964, '$class'})):putF(Target_N66964, allbinary_java:string_concat(["Adding InputRobotInterface: ", (erlang:get({InputRobotInterface, '$class'})):getName(InputRobotInterface)]), This, "add") end)(erlang:get({This, logUtil})),
        (fun(Target_N67022) -> (erlang:get({Target_N67022, '$class'})):put(Target_N67022, (erlang:get({InputRobotInterface, '$class'})):getName(InputRobotInterface), InputRobotInterface) end)((erlang:get({This, '$class'})):get(This)),
        HelpSet = (erlang:get({InputRobotInterface, '$class'})):getHelpSet(InputRobotInterface),
        case (erlang:get({This, helpSetListenerInterface}) =/= undefined) of
            true ->
            case (HelpSet =/= undefined) of
                true ->
                case (not 'JavaHelpSetNotifier':isNotified(HelpSet)) of
                    true ->
                    HelpSetEvent = 'HelpSetEvent':new(This, HelpSet, erlang:get(allbinary_java:static_key('HelpSetEvent', 'HELPSET_ADDED'))),
                    (fun(Target_N67398) -> (erlang:get({Target_N67398, '$class'})):helpSetAdded(Target_N67398, HelpSetEvent) end)(erlang:get({This, helpSetListenerInterface}));
                    false -> ok
                end;
                false ->
                (fun(Target_N67217) -> (erlang:get({Target_N67217, '$class'})):putF(Target_N67217, allbinary_java:string_concat(["Null HelpSet For: ", (erlang:get({InputRobotInterface, '$class'})):getName(InputRobotInterface)]), This, "add") end)(erlang:get({This, logUtil}))
            end;
            false ->
            (fun(Target_N67149) -> (erlang:get({Target_N67149, '$class'})):putF(Target_N67149, "No HelpSet Listener", This, "add") end)(erlang:get({This, logUtil}))
        end.

% throws Exception
loadLibraries(This) ->
        Set = (fun(Target_N67519) -> (erlang:get({Target_N67519, '$class'})):keySet(Target_N67519) end)((erlang:get({This, '$class'})):get(This)),
        (fun(Target_N67557) -> (erlang:get({Target_N67557, '$class'})):putF(Target_N67557, "Loading Libraries", This, "loadLibraries") end)(erlang:get({This, logUtil})),
        NameArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(NameArray),
        lists:foreach(fun(Index) ->
            InputRobotInterface = (fun(Target_N67711) -> (erlang:get({Target_N67711, '$class'})):get(Target_N67711, array:get(Index, NameArray)) end)('InputRobotFactory':getInstance()),
            'InputRobotFactory':loadLibrary(InputRobotInterface)
        end, lists:seq(0, Size - 1));
% throws Exception
loadLibraries(Collection) ->
        LogUtil = 'LogUtil':getInstance(),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, "Loading Libraries", "InputRobotFactory", "loadLibraries"),
        Iterator = (erlang:get({Collection, '$class'})):iterator(Collection),
        (fun Loop() -> case (erlang:get({Iterator, '$class'})):hasNext(Iterator) of true ->
            'InputRobotFactory':loadLibrary((erlang:get({Iterator, '$class'})):next(Iterator)),
            Loop();
        false -> ok end end)().


% throws Exception
loadLibrary(InputRobotInterface) ->
        LogUtil = 'LogUtil':getInstance(),
        case 'InterfaceUtil':isImplemented('SecuredNativeLibraryInterface', InputRobotInterface) of
            true ->
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat(["Loading Library: ", (erlang:get({InputRobotInterface, '$class'})):getName(InputRobotInterface)]), "InputRobotFactory", "loadLibraries"),
            SecuredNativeLibraryInterface = InputRobotInterface,
            (erlang:get({SecuredNativeLibraryInterface, '$class'})):load(SecuredNativeLibraryInterface);
            false -> ok
        end.

% throws Exception
unloadLibraries(This) ->
        (fun(Target_N68492) -> (erlang:get({Target_N68492, '$class'})):putF(Target_N68492, "Unloading Libraries", This, "unloadLibraries") end)(erlang:get({This, logUtil})),
        Set = (fun(Target_N68544) -> (erlang:get({Target_N68544, '$class'})):keySet(Target_N68544) end)((erlang:get({This, '$class'})):get(This)),
        erlang:put({local, ?MODULE, 'N68481', inputRobotInterface}, undefined),
        InputRobotArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(InputRobotArray),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68481', inputRobotInterface}, (erlang:get({This, '$class'})):get(This, array:get(Index, InputRobotArray))),
            case 'InterfaceUtil':isImplemented('SecuredNativeLibraryInterface', erlang:get({local, ?MODULE, 'N68481', inputRobotInterface})) of
                true ->
                (fun(Target_N68828) -> (erlang:get({Target_N68828, '$class'})):putF(Target_N68828, allbinary_java:string_concat(["Unloading Library: ", (fun(Target_N68856) -> (erlang:get({Target_N68856, '$class'})):getName(Target_N68856) end)(erlang:get({local, ?MODULE, 'N68481', inputRobotInterface}))]), This, "unloadLibraries") end)(erlang:get({This, logUtil})),
                SecuredNativeLibraryInterface = erlang:get({local, ?MODULE, 'N68481', inputRobotInterface}),
                (erlang:get({SecuredNativeLibraryInterface, '$class'})):unload(SecuredNativeLibraryInterface);
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

% throws Exception
get(This) ->
        erlang:get({This, hashtable}).

get(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N69133) -> (erlang:get({Target_N69133, '$class'})):putF(Target_N69133, allbinary_java:string_concat(["Getting Robot: ", Name]), This, "getRobots") end)(erlang:get({This, logUtil})),
        (fun(Target_N69186) -> (erlang:get({Target_N69186, '$class'})):get(Target_N69186, Name) end)(erlang:get({This, hashtable})).

