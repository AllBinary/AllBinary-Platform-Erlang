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

-module('InputOutputTypeData').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'InputOutputTypeData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NAME'}, "INPUT_OUTPUT_TYPE_NAME"),
    erlang:put({This, 'FILE'}, "INPUT_OUTPUT_TYPE_FILE"),
    erlang:put({This, 'RESPONSE'}, "INPUT_OUTPUT_TYPE_RESPONSE"),
    erlang:put({This, 'DB'}, "INPUT_OUTPUT_TYPE_DB"),
    erlang:put({This, 'JSP'}, "jsp"),
    erlang:put({This, 'JSP_FRAGMENT'}, "jspf"),
    erlang:put({This, 'PHP'}, "php"),
    erlang:put({This, 'ASP'}, "asp"),
    erlang:put({This, 'PL'}, "pl"),
    erlang:put({This, 'DEFAULT'}, erlang:get({This, 'JSP'})),
    erlang:put({This, 'DEFAULT_FRAGMENT'}, erlang:get({This, 'JSP_FRAGMENT'})),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('InputOutputTypeData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

