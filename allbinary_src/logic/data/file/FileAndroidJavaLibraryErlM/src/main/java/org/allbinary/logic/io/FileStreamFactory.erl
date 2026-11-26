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
% import android.content.Context
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.logic.NullUtil

-module('FileStreamFactory').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, context, undefined),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('FileStreamFactory', 'SINGLETON')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('FileStreamFactory', 'SINGLETON'), 'FileStreamFactory':new((fun(Target_N65813) -> (erlang:get({Target_N65813, '$class'})):getContext(Target_N65813) end)('ResourceUtil':getInstance())));
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('FileStreamFactory', 'SINGLETON')).

new(Context) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Context),
    This.

'$init'(This, Context) ->
    init_fields(This),
        erlang:put({This, context}, Context).

% throws Exception
getFileInputStreamInstance(This, Path, FileName) when (is_list(Path) orelse Path =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        'AbFileInputStream':new((fun(Target_N66033) -> (erlang:get({Target_N66033, '$class'})):openFileInput(Target_N66033, FileName) end)((erlang:get({This, '$class'})):getContext(This))).

% throws Exception
getFileOutputStreamInstance(This, Path, FileName) when (is_list(Path) orelse Path =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        Context = (erlang:get({This, '$class'})):getContext(This),
        (erlang:get({Context, '$class'})):deleteFile(Context, FileName),
        'AbFileOutputStream':new((erlang:get({Context, '$class'})):openFileOutput(Context, FileName, 0)).

% throws Exception
delete(This, Path, FileName) when (is_list(Path) orelse Path =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        (fun(Target_N66379) -> (erlang:get({Target_N66379, '$class'})):deleteFile(Target_N66379, FileName) end)((erlang:get({This, '$class'})):getContext(This)).

getContext(This) ->
        erlang:get({This, context}).

