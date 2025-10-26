import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import newsList from '@/views/pages/news/list'
import xueshengList from '@/views/pages/xuesheng/list'
import xueshengDetail from '@/views/pages/xuesheng/formModel'
import xueshengAdd from '@/views/pages/xuesheng/formAdd'
import xueshengRegister from '@/views/pages/xuesheng/register'
import xueshengCenter from '@/views/pages/xuesheng/center'
import jiaoshiList from '@/views/pages/jiaoshi/list'
import jiaoshiDetail from '@/views/pages/jiaoshi/formModel'
import jiaoshiAdd from '@/views/pages/jiaoshi/formAdd'
import timuleixingList from '@/views/pages/timuleixing/list'
import timuleixingDetail from '@/views/pages/timuleixing/formModel'
import timuleixingAdd from '@/views/pages/timuleixing/formAdd'
import timuxinxiList from '@/views/pages/timuxinxi/list'
import timuxinxiDetail from '@/views/pages/timuxinxi/formModel'
import timuxinxiAdd from '@/views/pages/timuxinxi/formAdd'
import xuantishenqingList from '@/views/pages/xuantishenqing/list'
import xuantishenqingDetail from '@/views/pages/xuantishenqing/formModel'
import xuantishenqingAdd from '@/views/pages/xuantishenqing/formAdd'
import storeupList from '@/views/pages/storeup/list'
import shenhejianyiList from '@/views/pages/shenhejianyi/list'
import shenhejianyiDetail from '@/views/pages/shenhejianyi/formModel'
import shenhejianyiAdd from '@/views/pages/shenhejianyi/formAdd'
import kaitibaogaoList from '@/views/pages/kaitibaogao/list'
import kaitibaogaoDetail from '@/views/pages/kaitibaogao/formModel'
import kaitibaogaoAdd from '@/views/pages/kaitibaogao/formAdd'
import dabianlunwenList from '@/views/pages/dabianlunwen/list'
import dabianlunwenDetail from '@/views/pages/dabianlunwen/formModel'
import dabianlunwenAdd from '@/views/pages/dabianlunwen/formAdd'
import pingfenshenheList from '@/views/pages/pingfenshenhe/list'
import pingfenshenheDetail from '@/views/pages/pingfenshenhe/formModel'
import pingfenshenheAdd from '@/views/pages/pingfenshenhe/formAdd'
import lunwenchugaoList from '@/views/pages/lunwenchugao/list'
import lunwenchugaoDetail from '@/views/pages/lunwenchugao/formModel'
import lunwenchugaoAdd from '@/views/pages/lunwenchugao/formAdd'
import daibanxinxiList from '@/views/pages/daibanxinxi/list'
import daibanxinxiDetail from '@/views/pages/daibanxinxi/formModel'
import daibanxinxiAdd from '@/views/pages/daibanxinxi/formAdd'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'newsList',
			component: newsList
		}
		, {
			path: 'xueshengList',
			component: xueshengList
		}, {
			path: 'xueshengDetail',
			component: xueshengDetail
		}, {
			path: 'xueshengAdd',
			component: xueshengAdd
		}
		, {
			path: 'xueshengCenter',
			component: xueshengCenter
		}
		, {
			path: 'jiaoshiList',
			component: jiaoshiList
		}, {
			path: 'jiaoshiDetail',
			component: jiaoshiDetail
		}, {
			path: 'jiaoshiAdd',
			component: jiaoshiAdd
		}
		, {
			path: 'timuleixingList',
			component: timuleixingList
		}, {
			path: 'timuleixingDetail',
			component: timuleixingDetail
		}, {
			path: 'timuleixingAdd',
			component: timuleixingAdd
		}
		, {
			path: 'timuxinxiList',
			component: timuxinxiList
		}, {
			path: 'timuxinxiDetail',
			component: timuxinxiDetail
		}, {
			path: 'timuxinxiAdd',
			component: timuxinxiAdd
		}
		, {
			path: 'xuantishenqingList',
			component: xuantishenqingList
		}, {
			path: 'xuantishenqingDetail',
			component: xuantishenqingDetail
		}, {
			path: 'xuantishenqingAdd',
			component: xuantishenqingAdd
		}
		, {
			path: 'storeupList',
			component: storeupList
		}
		, {
			path: 'shenhejianyiList',
			component: shenhejianyiList
		}, {
			path: 'shenhejianyiDetail',
			component: shenhejianyiDetail
		}, {
			path: 'shenhejianyiAdd',
			component: shenhejianyiAdd
		}
		, {
			path: 'kaitibaogaoList',
			component: kaitibaogaoList
		}, {
			path: 'kaitibaogaoDetail',
			component: kaitibaogaoDetail
		}, {
			path: 'kaitibaogaoAdd',
			component: kaitibaogaoAdd
		}
		, {
			path: 'dabianlunwenList',
			component: dabianlunwenList
		}, {
			path: 'dabianlunwenDetail',
			component: dabianlunwenDetail
		}, {
			path: 'dabianlunwenAdd',
			component: dabianlunwenAdd
		}
		, {
			path: 'pingfenshenheList',
			component: pingfenshenheList
		}, {
			path: 'pingfenshenheDetail',
			component: pingfenshenheDetail
		}, {
			path: 'pingfenshenheAdd',
			component: pingfenshenheAdd
		}
		, {
			path: 'lunwenchugaoList',
			component: lunwenchugaoList
		}, {
			path: 'lunwenchugaoDetail',
			component: lunwenchugaoDetail
		}, {
			path: 'lunwenchugaoAdd',
			component: lunwenchugaoAdd
		}
		, {
			path: 'daibanxinxiList',
			component: daibanxinxiList
		}, {
			path: 'daibanxinxiDetail',
			component: daibanxinxiDetail
		}, {
			path: 'daibanxinxiAdd',
			component: daibanxinxiAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/xueshengRegister',
		component: xueshengRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
