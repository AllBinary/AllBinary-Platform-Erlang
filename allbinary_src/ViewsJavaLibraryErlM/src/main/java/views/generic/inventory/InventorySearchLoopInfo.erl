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
% package views.generic.inventory
% import org.allbinary.logic.string.StringMaker

-module('InventorySearchLoopInfo').
-allbinary_package('views.generic.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, lastPage}, (-1)),
    erlang:put({This, currentPage}, (-1)),
    erlang:put({This, numberOfResultsOnCurrentPage}, 0),
    erlang:put({This, numberOfResults}, 0),
    erlang:put({This, 'CURRENT'}, "current: "),
    erlang:put({This, 'NUM'}, " num: "),
    erlang:put({This, 'LAST'}, " last: "),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'CURRENT'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, currentPage})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'NUM'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, numberOfResults})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'LAST'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, lastPage})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

