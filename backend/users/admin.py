from django.contrib import admin
from drf_stripe.models import Product, Price, Subscription, StripeUser, Feature, ProductFeature, SubscriptionItem
from django.contrib.auth import get_user_model
User = get_user_model()

for model in [Product, Price, Subscription, StripeUser]:
    try:
        admin.site.unregister(model)
    except admin.sites.NotRegistered:
        pass


class UserAdmin(admin.ModelAdmin):
    list_display = ('id', 'first_name', 'last_name',
                    'email', 'created_at', 'updated_at', )
    readonly_fields = ('created_at', 'updated_at', )
    list_display_links = ('id', 'first_name', 'last_name', 'email', )
    list_filter = ('is_active', 'is_staff', 'is_superuser', )
    search_fields = ('id', 'first_name', 'last_name',
                     'email', 'created_at', 'updated_at', )
    ordering = ('-created_at', )
    fieldsets = (
        ('Details', {
            'fields': ('first_name', 'last_name', 'email', 'password', )
        }),
        ('Permissions', {
            'fields': ('is_active', 'is_staff', 'is_superuser', )
        }),
        ('Timestamps', {
            'fields': ('created_at', 'updated_at', )
        }),
    )
    add_fieldsets = (
        ('Details', {
            'classes': ('wide', ),
            'fields': ('first_name', 'last_name', 'email', 'password1', 'password2', )
        }),
        ('Permissions', {
            'fields': ('is_active', 'is_staff', 'is_superuser', )
        }),
    )
    filter_horizontal = ()
    prepopulated_fields = {}
    list_per_page = 25


admin.site.register(User, UserAdmin)
