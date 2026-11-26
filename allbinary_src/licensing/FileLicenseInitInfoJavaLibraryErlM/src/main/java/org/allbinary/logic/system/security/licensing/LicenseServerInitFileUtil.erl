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
% package org.allbinary.logic.system.security.licensing
% import java.io.InputStream
% import java.io.OutputStream
% import org.allbinary.business.init.LicenseInitInfoUtil
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.FileStreamFactory
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.FileFactory
% import org.allbinary.logic.io.file.SimpleFileUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('LicenseServerInitFileUtil').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'NULL_OUTPUT_STREAM'}, 'SimpleFileUtil':nullOutputStream()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


init(This) ->
        try
            FilePath = erlang:get({'LicenseInitInfoUtil':getInstance(), 'INITFILENAME'}),
            (fun(Target_N66144) -> (erlang:get({Target_N66144, '$class'})):setFilePath(Target_N66144, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)('LicenseInitInfoUtil':getInstance()),
            case (fun(Target_N66199) -> (erlang:get({Target_N66199, '$class'})):isFile(Target_N66199, FilePath) end)('FileFactory':getInstance()) of
                true ->
                (fun(Target_N66264) -> (erlang:get({Target_N66264, '$class'})):putF(Target_N66264, "Using Existing License File", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}));
                false ->
                (erlang:get({This, '$class'})):write(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66335) -> (erlang:get({Target_N66335, '$class'})):put(Target_N66335, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil}))
        end.

write(This) ->
        erlang:put({local, ?MODULE, 'N66450', fileOutputStream}, erlang:get({This, 'NULL_OUTPUT_STREAM'})),
        try
            ResourceUtil = 'ResourceUtil':getInstance(),
            FilePath = erlang:get({'LicenseInitInfoUtil':getInstance(), 'INITFILENAME'}),
            InputStream = (erlang:get({ResourceUtil, '$class'})):getResourceAsStream(ResourceUtil, FilePath),
            (fun(Target_N66722) -> (erlang:get({Target_N66722, '$class'})):putF(Target_N66722, "Writing Default License File", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
            FileStreamFactory = 'FileStreamFactory':getInstance(),
            erlang:put({local, ?MODULE, 'N66450', fileOutputStream}, (erlang:get({FileStreamFactory, '$class'})):getFileOutputStreamInstance(FileStreamFactory, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), FilePath)),
            erlang:put({local, ?MODULE, 'N66450', b}, 0),
            erlang:put({local, ?MODULE, 'N66450', index}, 0),
            try (fun Loop() -> case true of true ->
                erlang:put({local, ?MODULE, 'N66450', b}, (erlang:get({InputStream, '$class'})):read(InputStream)),
                case (erlang:get({local, ?MODULE, 'N66450', b}) =:= (-1)) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                (fun(Target_N67019) -> (erlang:get({Target_N67019, '$class'})):write(Target_N67019, erlang:get({local, ?MODULE, 'N66450', b})) end)(erlang:get({local, ?MODULE, 'N66450', fileOutputStream})),
                erlang:put({local, ?MODULE, 'N66450', index}, erlang:get({local, ?MODULE, 'N66450', index}) + 1),
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end,
            (fun(Target_N67074) -> (erlang:get({Target_N67074, '$class'})):putF(Target_N67074, allbinary_java:string_concat(["Wrote Bytes: ", erlang:get({local, ?MODULE, 'N66450', index})]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N67139) -> (erlang:get({Target_N67139, '$class'})):flush(Target_N67139) end)(erlang:get({local, ?MODULE, 'N66450', fileOutputStream}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):put(Target_N67171, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil}))
        after
            (fun(Target_N66507) -> (erlang:get({Target_N66507, '$class'})):close(Target_N66507, erlang:get({local, ?MODULE, 'N66450', fileOutputStream})) end)('StreamUtil':getInstance())
        end.

