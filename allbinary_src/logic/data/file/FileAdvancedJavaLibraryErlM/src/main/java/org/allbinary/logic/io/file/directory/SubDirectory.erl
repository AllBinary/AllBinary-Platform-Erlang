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
% package org.allbinary.logic.io.file.directory
% import java.io.FileFilter
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList

-module('SubDirectory').
-allbinary_package('org.allbinary.logic.io.file.directory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SubDirectory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, directory}, 'Directory':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SubDirectory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

search(This, SearchValue, File) when (is_list(SearchValue) orelse SearchValue =:= undefined) ->
        (fun(Target_N66120) -> (erlang:get({Target_N66120, '$class'})):search(Target_N66120, SearchValue, File, true) end)(erlang:get({This, directory}));
search(This, Level, File) when is_integer(Level) ->
        (fun(Target_N66237) -> (erlang:get({Target_N66237, '$class'})):search(Target_N66237, Level, File, true) end)(erlang:get({This, directory}));
search(This, FileFilter, File) ->
        (fun(Target_N65911) -> (erlang:get({Target_N65911, '$class'})):search(Target_N65911, FileFilter, File, true) end)(erlang:get({This, directory})).

search(This, File) ->
        (fun(Target_N66028) -> (erlang:get({Target_N66028, '$class'})):search(Target_N66028, File, true) end)(erlang:get({This, directory})).



toString(Files) ->
        StringBuffer = 'StringMaker':new(),
        NEW_LINE = erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}),
        Size = (erlang:get({Files, '$class'})):size(Files),
        lists:foreach(fun(Index) ->
            File = (erlang:get({Files, '$class'})):get(Files, Index),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({File, '$class'})):getPath(File)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, NEW_LINE)
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

