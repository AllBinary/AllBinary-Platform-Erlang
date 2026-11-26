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
% package org.allbinary.logic.system.security.licensing.registration
% import java.io.DataInputStream
% import java.io.InputStream
% import java.io.OutputStream
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.FileStreamFactory
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.FileFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil

-module('RegistrationConfiguration').
-allbinary_package('org.allbinary.logic.system.security.licensing.registration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'RegistrationConfiguration':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, registrationCode}, "No Registration Code"),
    erlang:put({This, 'NAME'}, "registrationid"),
    erlang:put({This, 'FILE'}, "Registration.dat"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        try
            case (fun(Target_N66167) -> (erlang:get({Target_N66167, '$class'})):isFile(Target_N66167, erlang:get({This, 'FILE'})) end)('FileFactory':getInstance()) of
                true ->
                (erlang:get({This, '$class'})):read(This);
                false ->
                (erlang:get({This, '$class'})):write(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66315) -> (erlang:get({Target_N66315, '$class'})):put(Target_N66315, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

getInstance() ->
        erlang:get(allbinary_java:static_key('RegistrationConfiguration', 'SINGLETON')).

% throws Exception
read(This) ->
        FileInputStreamFactory = 'FileStreamFactory':getInstance(),
        FileInputStream = (erlang:get({FileInputStreamFactory, '$class'})):getFileInputStreamInstance(FileInputStreamFactory, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({This, 'FILE'})),
        DataInputStream = 'DataInputStream':new(FileInputStream),
        (erlang:get({This, '$class'})):setRegistrationCode(This, (erlang:get({DataInputStream, '$class'})):readUTF(DataInputStream)),
        'PreLogUtil':put((fun(Target_N66707) -> (erlang:get({Target_N66707, '$class'})):toString(Target_N66707) end)((fun(Target_N66714) -> (erlang:get({Target_N66714, '$class'})):append(Target_N66714, (erlang:get({This, '$class'})):toString(This)) end)((fun(Target_N66721) -> (erlang:get({Target_N66721, '$class'})):append(Target_N66721, "Read Configuration: ") end)('StringMaker':new()))), This, "read").

% throws Exception
write(This) ->
        erlang:put({local, ?MODULE, 'N66802', dataOutputStream}, undefined),
        try
            (fun(Target_N66897) -> (erlang:get({Target_N66897, '$class'})):putF(Target_N66897, (fun(Target_N66917) -> (erlang:get({Target_N66917, '$class'})):toString(Target_N66917) end)((fun(Target_N66924) -> (erlang:get({Target_N66924, '$class'})):append(Target_N66924, (erlang:get({This, '$class'})):toString(This)) end)((fun(Target_N66931) -> (erlang:get({Target_N66931, '$class'})):append(Target_N66931, "Write Configuration: ") end)('StringMaker':new()))), This, "write") end)(erlang:get({This, logUtil})),
            FileInputStreamFactory = 'FileStreamFactory':getInstance(),
            FileOutputStream = (erlang:get({FileInputStreamFactory, '$class'})):getFileOutputStreamInstance(FileInputStreamFactory, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({This, 'FILE'})),
            erlang:put({local, ?MODULE, 'N66802', dataOutputStream}, 'AbDataOutputStream':new(FileOutputStream)),
            (fun(Target_N67155) -> (erlang:get({Target_N67155, '$class'})):writeUTF(Target_N67155, (erlang:get({This, '$class'})):getRegistrationCode(This)) end)(erlang:get({local, ?MODULE, 'N66802', dataOutputStream})),
            (fun(Target_N67189) -> (erlang:get({Target_N67189, '$class'})):flush(Target_N67189) end)(erlang:get({local, ?MODULE, 'N66802', dataOutputStream}))
        after
            (fun(Target_N66851) -> (erlang:get({Target_N66851, '$class'})):close(Target_N66851, erlang:get({local, ?MODULE, 'N66802', dataOutputStream})) end)('StreamUtil':getInstance())
        end.

toString(This) ->
        (fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):toString(Target_N67248) end)((fun(Target_N67255) -> (erlang:get({Target_N67255, '$class'})):append(Target_N67255, (erlang:get({This, '$class'})):getRegistrationCode(This)) end)((fun(Target_N67262) -> (erlang:get({Target_N67262, '$class'})):append(Target_N67262, "Registration Code: ") end)('StringMaker':new()))).

setRegistrationCode(This, RegistrationCode) when (is_list(RegistrationCode) orelse RegistrationCode =:= undefined) ->
        erlang:put({This, registrationCode}, RegistrationCode).

getRegistrationCode(This) ->
        erlang:get({This, registrationCode}).

