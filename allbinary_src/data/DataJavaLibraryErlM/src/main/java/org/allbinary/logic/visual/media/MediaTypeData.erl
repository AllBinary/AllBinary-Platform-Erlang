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
% package org.allbinary.logic.visual.media

-module('MediaTypeData').
-allbinary_package('org.allbinary.logic.visual.media').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'MediaTypeData':new()),
    ok.

init_fields(This) ->
    put({This, 'RESIZABLE_MEDIA'}, "RESIZABLE_MEDIA"),
    put({This, 'NOT_RESIZABLE_MEDIA'}, "NOT_RESIZABLE_MEDIA"),
    ok.


getInstance() ->
        get(allbinary_java:static_key('MediaTypeData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

