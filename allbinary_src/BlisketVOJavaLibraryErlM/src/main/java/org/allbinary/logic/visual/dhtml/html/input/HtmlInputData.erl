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
% package org.allbinary.logic.visual.dhtml.html.input

-module('HtmlInputData').
-allbinary_package('org.allbinary.logic.visual.dhtml.html.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'HtmlInputData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'TEXT'}, "text"),
    erlang:put({This, 'RADIO'}, "radio"),
    erlang:put({This, 'CHECKBOX'}, "checkbox"),
    erlang:put({This, 'HIDDEN'}, "hidden"),
    erlang:put({This, 'IMAGE'}, "image"),
    erlang:put({This, 'PASSWORD'}, "password"),
    erlang:put({This, 'RESET'}, "reset"),
    erlang:put({This, 'SUBMIT'}, "submit"),
    erlang:put({This, 'TYPES'}, array:from_list([erlang:get({This, 'TEXT'}), erlang:get({This, 'RADIO'}), erlang:get({This, 'CHECKBOX'}), erlang:get({This, 'HIDDEN'}), erlang:get({This, 'IMAGE'}), erlang:get({This, 'PASSWORD'}), erlang:get({This, 'RADIO'}), erlang:get({This, 'RESET'}), erlang:get({This, 'SUBMIT'})])),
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
        erlang:get(allbinary_java:static_key('HtmlInputData', instance)).

