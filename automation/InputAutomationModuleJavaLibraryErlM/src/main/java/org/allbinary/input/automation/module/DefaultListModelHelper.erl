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
% package org.allbinary.input.automation.module
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.swing.DefaultListModel
% import javax.swing.ListModel
% import org.allbinary.logic.StdUtil

-module('DefaultListModelHelper').
-allbinary_package('org.allbinary.input.automation.module').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, defaultListModel, undefined),
    allbinary_java:init_field(This, vector, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, vector}, 'BasicArrayListD':new()),
        erlang:put({This, defaultListModel}, 'DefaultListModel':new()).

initDefaultModelList(This) ->
        erlang:put({This, defaultListModel}, 'DefaultListModel':new()),
        Size = (fun(Target_N65909) -> (erlang:get({Target_N65909, '$class'})):size(Target_N65909) end)(erlang:get({This, vector})),
        lists:foreach(fun(Index) ->
            ModuleName = (fun(Target_N65962) -> (erlang:get({Target_N65962, '$class'})):get(Target_N65962, Index) end)(erlang:get({This, vector})),
            (fun(Target_N66020) -> (erlang:get({Target_N66020, '$class'})):addElement(Target_N66020, ModuleName) end)(erlang:get({This, defaultListModel}))
        end, lists:seq(0, Size - 1)).

getListModel(This) ->
        erlang:get({This, defaultListModel}).

add(This, String) when (is_list(String) orelse String =:= undefined) ->
        (fun(Target_N66202) -> (erlang:get({Target_N66202, '$class'})):add(Target_N66202, String) end)(erlang:get({This, vector})).

remove(This, String) when (is_list(String) orelse String =:= undefined) ->
        (fun(Target_N66281) -> (erlang:get({Target_N66281, '$class'})):remove(Target_N66281, String) end)(erlang:get({This, vector})).

