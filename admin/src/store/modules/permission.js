import auth from '@/plugins/auth'
import { constantRoutes, adminRoutes } from '@/router'

const usePermissionStore = defineStore(
  'permission',
  {
    state: () => ({
      routes: [],
      addRoutes: [],
      defaultRoutes: [],
      topbarRouters: [],
      sidebarRouters: []
    }),
    actions: {
      setRoutes(routes) {
        this.addRoutes = routes
        this.routes = constantRoutes.concat(routes)
      },
      setDefaultRoutes(routes) {
        this.defaultRoutes = constantRoutes.concat(routes)
      },
      setTopbarRoutes(routes) {
        this.topbarRouters = routes
      },
      setSidebarRouters(routes) {
        this.sidebarRouters = routes
      },
      generateRoutes() {
        return new Promise(resolve => {
          // 本系统 RBAC 无菜单表，前端静态路由按权限码过滤
          const routes = filterMenus(adminRoutes)
          this.setRoutes(routes)
          this.setSidebarRouters(constantRoutes.concat(routes))
          this.setDefaultRoutes(routes)
          this.setTopbarRoutes(routes)
          resolve(routes)
        })
      }
    }
  })

// 递归过滤：父菜单下无可见子菜单时一并隐藏
function filterMenus(routes) {
  return routes
    .map(route => {
      if (route.children && route.children.length) {
        const children = filterMenus(route.children)
        if (!children.length) {
          return null
        }
        return { ...route, children }
      }
      const permissions = route.meta && route.meta.permissions
      if (permissions && !auth.hasPermiOr(permissions)) {
        return null
      }
      return route
    })
    .filter(Boolean)
}

export default usePermissionStore
