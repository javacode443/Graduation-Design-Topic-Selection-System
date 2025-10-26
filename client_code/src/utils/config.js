const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '题目信息管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'题目信息',
							url:'/index/timuxinxiList'
						},
					]
				},
				{
					name: '公告信息',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'公告信息',
							url:'/index/newsList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "基于SpringBoot的毕业设计选题系统"
        } 
    }
}
export default config
