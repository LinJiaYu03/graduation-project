import { createWebHistory, createRouter } from 'vue-router'
/* Layout */
import Layout from '@/layout'

/**
 * Note: 路由配置项
 *
 * hidden: true                     // 当设置 true 的时候该路由不会再侧边栏出现 如401，login等页面
 * alwaysShow: true                 // 当你一个路由下面的 children 声明的路由大于1个时，自动会变成嵌套的模式
 * redirect: noRedirect             // 当设置 noRedirect 的时候该路由在面包屑导航中不可被点击
 * name:'router-name'               // 设定路由的名字，一定要填写不然使用<keep-alive>时会出现各种问题
 * meta : {
    noCache: true                   // 如果设置为true，则不会被 <keep-alive> 缓存(默认 false)
    title: 'title'                  // 设置该路由在侧边栏和面包屑中展示的名字
    icon: 'svg-name'                // 设置该路由的图标，对应路径src/assets/icons/svg
    permissions: ['a:a:a']          // 拥有任一权限码才展示该菜单
  }
 */

// 公共路由
export const constantRoutes = [
  {
    path: '/redirect',
    component: Layout,
    hidden: true,
    children: [
      {
        path: '/redirect/:path(.*)',
        component: () => import('@/views/redirect/index.vue')
      }
    ]
  },
  {
    path: '/login',
    component: () => import('@/views/login'),
    hidden: true
  },
  {
    path: "/:pathMatch(.*)*",
    component: () => import('@/views/error/404'),
    hidden: true
  },
  {
    path: '/401',
    component: () => import('@/views/error/401'),
    hidden: true
  },
  {
    path: '',
    component: Layout,
    redirect: '/index',
    children: [
      {
        path: '/index',
        component: () => import('@/views/index'),
        name: 'Index',
        meta: { title: '首页', icon: 'dashboard', affix: true }
      }
    ]
  },
  {
    path: '/lock',
    component: () => import('@/views/lock.vue'),
    hidden: true,
    meta: { title: '锁定屏幕' }
  }
]

// 业务菜单路由，登录后按权限码过滤
export const adminRoutes = [
  {
    path: '/user',
    component: Layout,
    name: 'User',
    redirect: '/user/list',
    alwaysShow: true,
    meta: { title: '用户管理', icon: 'user' },
    children: [
      {
        path: 'list',
        name: 'UserList',
        component: () => import('@/views/campus/user/index.vue'),
        meta: { title: '用户列表', icon: 'list', permissions: ['user:view'] }
      }
    ]
  },
  {
    path: '/campus',
    component: Layout,
    name: 'Campus',
    redirect: '/campus/club',
    alwaysShow: true,
    meta: { title: '校园管理', icon: 'education' },
    children: [
      {
        path: 'club',
        name: 'CampusClub',
        component: () => import('@/views/campus/club/index.vue'),
        meta: { title: '社团管理', icon: 'peoples', permissions: ['club:view'] }
      }
    ]
  },
  {
    path: '/manage',
    component: Layout,
    name: 'Manage',
    redirect: '/manage/dict',
    alwaysShow: true,
    meta: { title: '系统管理', icon: 'system' },
    children: [
      {
        path: 'dict',
        name: 'ManageDict',
        component: () => import('@/views/manage/dict/index.vue'),
        meta: { title: '字典管理', icon: 'dict', permissions: ['rbac:manage'] }
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes: constantRoutes,
  scrollBehavior(to, from, savedPosition) {
    if (savedPosition) {
      return savedPosition
    }
    return { top: 0 }
  },
})

export default router
