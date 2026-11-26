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
% package org.allbinary.logic.visual.dhtml.html.name

-module('HtmlNameMathData').
-allbinary_package('org.allbinary.logic.visual.dhtml.html.name').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'HtmlNameMathData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EQUALS'}, "_EQUALS_"),
    erlang:put({This, 'PLUS'}, "_PLUS_"),
    erlang:put({This, 'MINUS'}, "_MINUS_"),
    erlang:put({This, 'DIVIDE'}, "_DIVIDE_"),
    erlang:put({This, 'MULTIPLY'}, "_MULTIPLY_"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('HtmlNameMathData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

