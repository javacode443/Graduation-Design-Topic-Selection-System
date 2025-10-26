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


import com.cl.dao.TimuleixingDao;
import com.cl.entity.TimuleixingEntity;
import com.cl.service.TimuleixingService;
import com.cl.entity.view.TimuleixingView;

@Service("timuleixingService")
public class TimuleixingServiceImpl extends ServiceImpl<TimuleixingDao, TimuleixingEntity> implements TimuleixingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<TimuleixingEntity> page = this.selectPage(
                new Query<TimuleixingEntity>(params).getPage(),
                new EntityWrapper<TimuleixingEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<TimuleixingEntity> wrapper) {
		  Page<TimuleixingView> page =new Query<TimuleixingView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<TimuleixingView> selectListView(Wrapper<TimuleixingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public TimuleixingView selectView(Wrapper<TimuleixingEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
