% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.logic.io.file
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbFileInputStream
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList

-module('FileUtil2').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FileUtil2':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, streamUtil}, 'StreamUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('FileUtil2', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

loadFileAsList(This, File, Max, ByteArray1) when is_integer(Max), (is_tuple(ByteArray1) orelse ByteArray1 =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66013', inputStream}, undefined),
        try
            erlang:put({local, ?MODULE, 'N66013', inputStream}, 'AbFileInputStream':createFromAbFile(File))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66118) -> (erlang:get({Target_N66118, '$class'})):put(Target_N66118, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'ADD'}), E) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):loadFileAsList(Target_N66215, erlang:get({local, ?MODULE, 'N66013', inputStream}), Max, ByteArray1) end)('SimpleFileUtil':getInstance()).

