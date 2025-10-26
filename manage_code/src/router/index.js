	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import news from '@/views/news/list'
	import xuesheng from '@/views/xuesheng/list'
	import dabianlunwen from '@/views/dabianlunwen/list'
	import daibanxinxi from '@/views/daibanxinxi/list'
	import timuxinxi from '@/views/timuxinxi/list'
	import shenhejianyi from '@/views/shenhejianyi/list'
	import jiaoshi from '@/views/jiaoshi/list'
	import storeup from '@/views/storeup/list'
	import kaitibaogao from '@/views/kaitibaogao/list'
	import pingfenshenhe from '@/views/pingfenshenhe/list'
	import lunwenchugao from '@/views/lunwenchugao/list'
	import timuleixing from '@/views/timuleixing/list'
	import config from '@/views/config/list'
	import xuantishenqing from '@/views/xuantishenqing/list'
	import jiaoshiRegister from '@/views/jiaoshi/register'
	import jiaoshiCenter from '@/views/jiaoshi/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/jiaoshiCenter',
			name: '教师个人中心',
			component: jiaoshiCenter
		}
		,{
			path: '/news',
			name: '公告信息',
			component: news
		}
		,{
			path: '/xuesheng',
			name: '学生',
			component: xuesheng
		}
		,{
			path: '/dabianlunwen',
			name: '答辩论文',
			component: dabianlunwen
		}
		,{
			path: '/daibanxinxi',
			name: '待办信息',
			component: daibanxinxi
		}
		,{
			path: '/timuxinxi',
			name: '题目信息',
			component: timuxinxi
		}
		,{
			path: '/shenhejianyi',
			name: '审核建议',
			component: shenhejianyi
		}
		,{
			path: '/jiaoshi',
			name: '教师',
			component: jiaoshi
		}
		,{
			path: '/storeup',
			name: '我的收藏',
			component: storeup
		}
		,{
			path: '/kaitibaogao',
			name: '开题报告',
			component: kaitibaogao
		}
		,{
			path: '/pingfenshenhe',
			name: '评分审核',
			component: pingfenshenhe
		}
		,{
			path: '/lunwenchugao',
			name: '论文初稿',
			component: lunwenchugao
		}
		,{
			path: '/timuleixing',
			name: '题目类型',
			component: timuleixing
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/xuantishenqing',
			name: '选题申请',
			component: xuantishenqing
		}
		]
	},
	{
		path: '/jiaoshiRegister',
		name: '教师注册',
		component: jiaoshiRegister
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
