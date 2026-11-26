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
% package org.allbinary.logic.visual.dhtml.html
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil

-module('HtmlTags').
-allbinary_package('org.allbinary.logic.visual.dhtml.html').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, htmlTagVector, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, htmlTagVector}, 'BasicArrayListD':new()).

get(This, Index) when is_integer(Index) ->
        (fun(Target_N65766) -> (erlang:get({Target_N65766, '$class'})):get(Target_N65766, Index) end)(erlang:get({This, htmlTagVector})).

add(This, HtmlTag) ->
        (fun(Target_N65855) -> (erlang:get({Target_N65855, '$class'})):add(Target_N65855, HtmlTag) end)(erlang:get({This, htmlTagVector})).

size(This) ->
        (fun(Target_N65934) -> (erlang:get({Target_N65934, '$class'})):size(Target_N65934) end)(erlang:get({This, htmlTagVector})).

