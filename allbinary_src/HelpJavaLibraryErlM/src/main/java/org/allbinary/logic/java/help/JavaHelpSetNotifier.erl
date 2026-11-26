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
% package org.allbinary.logic.java.help
% import java.net.URL
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.help.HelpSet

-module('JavaHelpSetNotifier').
-allbinary_package('org.allbinary.logic.java.help').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, vector}, 'BasicArrayListD':new()),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

get() ->
        erlang:get(allbinary_java:static_key('JavaHelpSetNotifier', vector)).

isNotified(HelpSet) ->
        erlang:put({local, ?MODULE, 'N65796', isNotified}, false),
        Url = (erlang:get({HelpSet, '$class'})):getHelpSetURL(HelpSet),
        Size = (fun(Target_N65885) -> (erlang:get({Target_N65885, '$class'})):size(Target_N65885) end)(erlang:get(allbinary_java:static_key('JavaHelpSetNotifier', vector))),
        UrlArray = (fun(Target_N65932) -> (erlang:get({Target_N65932, '$class'})):toArray(Target_N65932) end)(erlang:get(allbinary_java:static_key('JavaHelpSetNotifier', vector))),
        lists:foreach(fun(I) ->
            NextURL = array:get(I, UrlArray),
            case ((fun(Target_N66051) -> (erlang:get({Target_N66051, '$class'})):compareTo(Target_N66051, (erlang:get({NextURL, '$class'})):toString(NextURL)) end)((erlang:get({Url, '$class'})):toString(Url)) =:= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N65796', isNotified}, true);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (fun(Target_N66197) -> (erlang:get({Target_N66197, '$class'})):add(Target_N66197, Url) end)(erlang:get(allbinary_java:static_key('JavaHelpSetNotifier', vector))),
        erlang:get({local, ?MODULE, 'N65796', isNotified}).

