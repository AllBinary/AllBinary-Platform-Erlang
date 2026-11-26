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
% package org.allbinary.logic.io
% import java.io.DataOutputStream
% import java.io.FileOutputStream
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFileSystem
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('SmallInsert').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, fileName, undefined),
    allbinary_java:init_field(This, string, undefined),
    ok.


new(FileName) when (is_list(FileName) orelse FileName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FileName),
    This.

'$init'(This, FileName) when (is_list(FileName) orelse FileName =:= undefined) ->
    init_fields(This),
        erlang:put({This, fileName}, FileName),
        erlang:put({This, string}, (fun(Target_N66022) -> (erlang:get({Target_N66022, '$class'})):readAsString(Target_N66022, FileName) end)('AbFileSystem':getInstance())).

atBeginning(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        try
        try
            IdFile = 'FileOutputStream':new(erlang:get({This, fileName})),
            IdOutData = 'DataOutputStream':new(IdFile),
            (erlang:get({IdOutData, '$class'})):writeBytes(IdOutData, allbinary_java:string_concat([Text, erlang:get({This, string})])),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66286) -> (erlang:get({Target_N66286, '$class'})):contains(Target_N66286, erlang:get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66345) -> (erlang:get({Target_N66345, '$class'})):put(Target_N66345, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "insertAtBeginning", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

'after'(This, Text, After) when (is_list(Text) orelse Text =:= undefined), (is_list(After) orelse After =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66473', index}, allbinary_java:index_of(erlang:get({This, string}), After)),
            case (erlang:get({local, ?MODULE, 'N66473', index}) < 0) of
                true ->
                io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["No such start: ", After]), " in: "]), erlang:get({This, string})]))]),
                throw({'$return', false});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66473', index}, (erlang:get({local, ?MODULE, 'N66473', index}) + string:length(After))),
            Start = string:slice(erlang:get({This, string}), 0, (erlang:get({local, ?MODULE, 'N66473', index})) - (0)),
            End = string:slice(erlang:get({This, string}), (erlang:get({local, ?MODULE, 'N66473', index}) + 1), (string:length(erlang:get({This, string}))) - ((erlang:get({local, ?MODULE, 'N66473', index}) + 1))),
            IdFile = 'FileOutputStream':new(erlang:get({This, fileName})),
            IdOutData = 'DataOutputStream':new(IdFile),
            (erlang:get({IdOutData, '$class'})):writeBytes(IdOutData, allbinary_java:string_concat([allbinary_java:string_concat([Start, Text]), End])),
            (erlang:get({IdOutData, '$class'})):close(IdOutData),
            (erlang:get({IdFile, '$class'})):close(IdFile),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67070) -> (erlang:get({Target_N67070, '$class'})):contains(Target_N67070, erlang:get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67129) -> (erlang:get({Target_N67129, '$class'})):put(Target_N67129, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "after", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

atEnd(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        try
        try
            IdFile = 'FileOutputStream':new(erlang:get({This, fileName})),
            IdOutData = 'DataOutputStream':new(IdFile),
            (erlang:get({IdOutData, '$class'})):writeBytes(IdOutData, allbinary_java:string_concat([erlang:get({This, string}), Text])),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67463) -> (erlang:get({Target_N67463, '$class'})):contains(Target_N67463, erlang:get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67522) -> (erlang:get({Target_N67522, '$class'})):put(Target_N67522, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "insertAtEnd", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

