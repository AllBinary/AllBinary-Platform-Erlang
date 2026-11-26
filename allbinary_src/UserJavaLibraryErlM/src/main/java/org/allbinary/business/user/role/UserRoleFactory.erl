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
% package org.allbinary.business.user.role
% import org.allbinary.business.user.modules.UserFactory
% import org.allbinary.business.user.modules.admin.AdminUserFactory
% import org.allbinary.business.user.modules.admin.store.StoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.order.OrderStoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.order.ship.ShipOrderStoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.payment.PaymentStoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.web.WebStoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUserFactory
% import org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUserFactory
% import org.allbinary.business.user.modules.customer.subscriber.SubscriberUserFactory
% import org.allbinary.business.user.modules.customer.wholesale.WholesaleUserFactory

-module('UserRoleFactory').
-allbinary_package('org.allbinary.business.user.role').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'UserRoleFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, basicUserRoleFactory}, 'BasicUserRoleFactory':getInstance()),
    erlang:put({This, 'INSTALLER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'INSTALLER'}), undefined)),
    erlang:put({This, 'ADMINISTRATOR'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'ADMINISTRATOR'}), 'AdminUserFactory':new())),
    erlang:put({This, 'CUSTOMER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'CUSTOMER'}), 'UserFactory':new())),
    erlang:put({This, 'SUBSCRIBERCUSTOMER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'SUBSCRIBERCUSTOMER'}), 'SubscriberUserFactory':new())),
    erlang:put({This, 'WHOLESALECUSTOMER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'WHOLESALECUSTOMER'}), 'WholesaleUserFactory':new())),
    erlang:put({This, 'STOREMANAGER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'STOREMANAGER'}), 'StoreAdminUserFactory':new())),
    erlang:put({This, 'PRODUCTMANAGER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'PRODUCTMANAGER'}), 'ProductStoreAdminUserFactory':new())),
    erlang:put({This, 'CUSTOMERMANAGER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'CUSTOMERMANAGER'}), 'CustomerStoreAdminUserFactory':new())),
    erlang:put({This, 'PAYMENTMANAGER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'PAYMENTMANAGER'}), 'PaymentStoreAdminUserFactory':new())),
    erlang:put({This, 'ORDERMANAGER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'ORDERMANAGER'}), 'OrderStoreAdminUserFactory':new())),
    erlang:put({This, 'WEBMANAGER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'WEBMANAGER'}), 'WebStoreAdminUserFactory':new())),
    erlang:put({This, 'REVIEWER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'REVIEWER'}), 'ReviewOrderStoreAdminUserFactory':new())),
    erlang:put({This, 'SHIPPING'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'SHIPPING'}), 'ShipOrderStoreAdminUserFactory':new())),
    erlang:put({This, 'ADJUSTER'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'ADJUSTER'}), 'AdjustOrderStoreAdminUserFactory':new())),
    erlang:put({This, 'WORKFLOWEDITOR'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'WORKFLOWEDITOR'}), 'WorkflowEditorWebStoreAdminUserFactory':new())),
    erlang:put({This, 'WIZARD'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'WIZARD'}), 'WizardWebStoreAdminUserFactory':new())),
    erlang:put({This, 'VIEWEDITOR'}, 'UserRoleB':new(erlang:get({erlang:get({This, basicUserRoleFactory}), 'VIEWEDITOR'}), 'ViewEditorWebStoreAdminUserFactory':new())),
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
        erlang:get(allbinary_java:static_key('UserRoleFactory', instance)).

