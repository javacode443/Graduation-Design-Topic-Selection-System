package com.cl.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.cl.utils.PageUtils;
import com.cl.utils.Query;


import com.cl.dao.TimuxinxiDao;
import com.cl.entity.TimuxinxiEntity;
import com.cl.service.TimuxinxiService;
import com.cl.entity.view.TimuxinxiView;

@Service("timuxinxiService")
public class TimuxinxiServiceImpl extends ServiceImpl<TimuxinxiDao, TimuxinxiEntity> implements TimuxinxiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<TimuxinxiEntity> page = this.selectPage(
                new Query<TimuxinxiEntity>(params).getPage(),
                new EntityWrapper<TimuxinxiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<TimuxinxiEntity> wrapper) {
		  Page<TimuxinxiView> page =new Query<TimuxinxiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<TimuxinxiView> selectListView(Wrapper<TimuxinxiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public TimuxinxiView selectView(Wrapper<TimuxinxiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
