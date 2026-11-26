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
% package org.allbinary.logic.visual.dhtml.html.table
% import org.allbinary.string.CommonStrings

-module('HtmlTableData').
-allbinary_package('org.allbinary.logic.visual.dhtml.html.table').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'HtmlTableData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'LEFT'}, erlang:get({'CommonStrings':getInstance(), 'LEFT'})),
    erlang:put({This, 'RIGHT'}, erlang:get({'CommonStrings':getInstance(), 'RIGHT'})),
    erlang:put({This, 'NONE'}, "none"),
    erlang:put({This, 'TOP'}, "top"),
    erlang:put({This, 'BOTTOM'}, "bottom"),
    erlang:put({This, 'TOPBOT'}, "topbot"),
    erlang:put({This, 'SIDES'}, "sides"),
    erlang:put({This, 'ALL'}, "all"),
    erlang:put({This, 'BORDERED'}, "border"),
    erlang:put({This, 'BASIC'}, "basic"),
    erlang:put({This, 'ROWS'}, "rows"),
    erlang:put({This, 'FRAMES'}, array:from_list([erlang:get({This, 'NONE'}), erlang:get({This, 'TOP'}), erlang:get({This, 'BOTTOM'}), erlang:get({This, 'TOPBOT'}), erlang:get({This, 'SIDES'}), erlang:get({This, 'ALL'}), erlang:get({This, 'BORDERED'})])),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('HtmlTableData', instance)).

