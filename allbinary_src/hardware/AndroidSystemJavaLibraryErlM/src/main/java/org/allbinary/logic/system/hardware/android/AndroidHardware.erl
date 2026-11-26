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
% package org.allbinary.logic.system.hardware.android
% import java.io.Closeable
% import java.io.FileReader
% import java.io.LineNumberReader
% import org.allbinary.logic.io.NullCloseable
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.hardware.HardwareInterface
% import org.allbinary.logic.system.hardware.components.android.UnknownHardware
% import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('AndroidHardware').
-allbinary_package('org.allbinary.logic.system.hardware.android').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HardwareInterface
-allbinary_implements(['HardwareInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, componentInterfaceVector}, 'BasicArrayListD':new()),
    erlang:put({This, 'PROC_BUS_INPUT_DIRECTORY'}, "/proc/bus/input/"),
    erlang:put({This, 'DEVICES'}, allbinary_java:string_concat([erlang:get({This, 'PROC_BUS_INPUT_DIRECTORY'}), "devices/"])),
    erlang:put({This, 'MINHARDWARE'}, 3),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This, erlang:get({This, 'DEVICES'})),
        Size = (fun(Target_N66365) -> (erlang:get({Target_N66365, '$class'})):size(Target_N66365) end)(erlang:get({This, componentInterfaceVector})),
        case (Size < erlang:get({This, 'MINHARDWARE'})) of
            true ->
            erlang:error({'Exception', "Not Enough Data For A Valid License On Linux"});
            false -> ok
        end.

% throws Exception
init(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66479', lineNumberReader}, erlang:get(allbinary_java:static_key('NullCloseable', 'NULL_CLOSEABLE'))),
        try
            erlang:put({local, ?MODULE, 'N66479', lineNumberReader}, (erlang:get({This, '$class'})):get(This, FilePath))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66650) -> (erlang:get({Target_N66650, '$class'})):put(Target_N66650, allbinary_java:string_concat(["Hardware Data: ", (erlang:get({This, '$class'})):toString(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil})),
            erlang:error(E)
        after
            case (erlang:get({local, ?MODULE, 'N66479', lineNumberReader}) =/= undefined) of
                true ->
                (fun(Target_N66565) -> (erlang:get({Target_N66565, '$class'})):close(Target_N66565) end)(erlang:get({local, ?MODULE, 'N66479', lineNumberReader}));
                false -> ok
            end
        end.

% throws Exception
get(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        erlang:put({This, componentInterfaceVector}, 'BasicArrayListD':new()),
        PciFile = 'FileReader':new(FilePath),
        LineNumberReader = 'LineNumberReader':new(PciFile),
        (fun(Target_N66969) -> (erlang:get({Target_N66969, '$class'})):putF(Target_N66969, "File Found", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N66812', nextLine}, (erlang:get({LineNumberReader, '$class'})):readLine(LineNumberReader)),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66812', nextLine}) =/= undefined) of true ->
            erlang:put({local, ?MODULE, 'N66812', nextLine}, (erlang:get({LineNumberReader, '$class'})):readLine(LineNumberReader)),
            (fun(Target_N67113) -> (erlang:get({Target_N67113, '$class'})):add(Target_N67113, 'UnknownHardware':new(erlang:get({local, ?MODULE, 'N66812', nextLine}))) end)(erlang:get({This, componentInterfaceVector})),
            Loop();
        false -> ok end end)(),
        LineNumberReader.

getComponent(This, Index) when is_integer(Index) ->
        (fun(Target_N67272) -> (erlang:get({Target_N67272, '$class'})):get(Target_N67272, Index) end)(erlang:get({This, componentInterfaceVector})).

toString(This) ->
        StringBuilder = 'StringMaker':new(),
        Size = (fun(Target_N67433) -> (erlang:get({Target_N67433, '$class'})):size(Target_N67433) end)(erlang:get({This, componentInterfaceVector})),
        lists:foreach(fun(Index) ->
            ComponentInterface = (fun(Target_N67486) -> (erlang:get({Target_N67486, '$class'})):get(Target_N67486, Index) end)(erlang:get({This, componentInterfaceVector})),
            (erlang:get({StringBuilder, '$class'})):append(StringBuilder, (erlang:get({ComponentInterface, '$class'})):toString(ComponentInterface)),
            (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}))
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuilder, '$class'})):toString(StringBuilder).

compareTo(This, HardwareInterface) ->
        true.

difference(This, HardwareInterface) ->
        erlang:get({'StdUtil':getInstance(), 'NULL_TABLE'}).

