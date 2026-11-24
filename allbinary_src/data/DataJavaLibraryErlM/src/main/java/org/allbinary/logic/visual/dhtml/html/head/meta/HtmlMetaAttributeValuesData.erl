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
% package org.allbinary.logic.visual.dhtml.html.head.meta

-module('HtmlMetaAttributeValuesData').
-allbinary_package('org.allbinary.logic.visual.dhtml.html.head.meta').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'HtmlMetaAttributeValuesData':new()),
    ok.

init_fields(This) ->
    put({This, 'ABSTRACT'}, "abstract"),
    put({This, 'DESCRIPTION'}, "description"),
    put({This, 'KEYWORDS'}, "keywords"),
    ok.


getInstance() ->
        get(allbinary_java:static_key('HtmlMetaAttributeValuesData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

