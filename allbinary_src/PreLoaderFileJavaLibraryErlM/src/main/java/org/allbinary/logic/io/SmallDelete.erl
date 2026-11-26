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

-module('SmallDelete').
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

deleteAtStart(This, Start, End) when (is_list(Start) orelse Start =:= undefined), (is_list(End) orelse End =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66093', beginIndex}, 0),
            erlang:put({local, ?MODULE, 'N66093', endIndex}, 0),
            erlang:put({local, ?MODULE, 'N66093', beginIndex}, allbinary_java:index_of(erlang:get({This, string}), Start)),
            erlang:put({local, ?MODULE, 'N66093', endIndex}, allbinary_java:index_of(erlang:get({This, string}), End)),
            case (((((erlang:get({local, ?MODULE, 'N66093', endIndex}) > erlang:get({local, ?MODULE, 'N66093', beginIndex})) andalso (erlang:get({local, ?MODULE, 'N66093', beginIndex}) >= 0)) andalso (erlang:get({local, ?MODULE, 'N66093', endIndex}) >= 0)) andalso (erlang:get({local, ?MODULE, 'N66093', beginIndex}) < 10)) andalso (erlang:get({local, ?MODULE, 'N66093', endIndex}) < 525)) of
                true ->
                Text = string:slice(erlang:get({This, string}), erlang:get({local, ?MODULE, 'N66093', endIndex}), (string:length(erlang:get({This, string}))) - (erlang:get({local, ?MODULE, 'N66093', endIndex}))),
                IdFile = 'FileOutputStream':new(erlang:get({This, fileName})),
                IdOutData = 'DataOutputStream':new(IdFile),
                (erlang:get({IdOutData, '$class'})):writeBytes(IdOutData, Text),
                throw({'$return', true});
                false -> ok
            end,
            throw({'$return', false})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):contains(Target_N66610, erlang:get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66669) -> (erlang:get({Target_N66669, '$class'})):put(Target_N66669, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "deleteAtStart", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

deleteBetween(This, Start, End, NewText) when (is_list(Start) orelse Start =:= undefined), (is_list(End) orelse End =:= undefined), (is_list(NewText) orelse NewText =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66818', beginIndex}, 0),
            erlang:put({local, ?MODULE, 'N66818', endIndex}, 0),
            erlang:put({local, ?MODULE, 'N66818', beginIndex}, allbinary_java:index_of(erlang:get({This, string}), Start)),
            erlang:put({local, ?MODULE, 'N66818', endIndex}, allbinary_java:index_of(erlang:get({This, string}), End)),
            case (((((erlang:get({local, ?MODULE, 'N66818', endIndex}) > erlang:get({local, ?MODULE, 'N66818', beginIndex})) andalso (erlang:get({local, ?MODULE, 'N66818', beginIndex}) >= 0)) andalso (erlang:get({local, ?MODULE, 'N66818', endIndex}) >= 0)) andalso (erlang:get({local, ?MODULE, 'N66818', beginIndex}) < 50)) andalso (erlang:get({local, ?MODULE, 'N66818', endIndex}) < 425)) of
                true ->
                NewStart = string:slice(erlang:get({This, string}), 0, (erlang:get({local, ?MODULE, 'N66818', beginIndex})) - (0)),
                Text = string:slice(erlang:get({This, string}), (erlang:get({local, ?MODULE, 'N66818', endIndex}) + string:length(End)), (string:length(erlang:get({This, string}))) - ((erlang:get({local, ?MODULE, 'N66818', endIndex}) + string:length(End)))),
                IdFile = 'FileOutputStream':new(erlang:get({This, fileName})),
                IdOutData = 'DataOutputStream':new(IdFile),
                (erlang:get({IdOutData, '$class'})):writeBytes(IdOutData, allbinary_java:string_concat([allbinary_java:string_concat([NewStart, NewText]), Text])),
                throw({'$return', true});
                false -> ok
            end,
            throw({'$return', false})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67450) -> (erlang:get({Target_N67450, '$class'})):contains(Target_N67450, erlang:get({'LogConfigTypeFactory':getInstance(), 'IDLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67509) -> (erlang:get({Target_N67509, '$class'})):put(Target_N67509, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "deleteAtStart", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

