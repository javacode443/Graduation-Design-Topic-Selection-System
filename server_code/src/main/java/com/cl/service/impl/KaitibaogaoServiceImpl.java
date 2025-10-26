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


import com.cl.dao.KaitibaogaoDao;
import com.cl.entity.KaitibaogaoEntity;
import com.cl.service.KaitibaogaoService;
import com.cl.entity.view.KaitibaogaoView;

@Service("kaitibaogaoService")
public class KaitibaogaoServiceImpl extends ServiceImpl<KaitibaogaoDao, KaitibaogaoEntity> implements KaitibaogaoService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<KaitibaogaoEntity> page = this.selectPage(
                new Query<KaitibaogaoEntity>(params).getPage(),
                new EntityWrapper<KaitibaogaoEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<KaitibaogaoEntity> wrapper) {
		  Page<KaitibaogaoView> page =new Query<KaitibaogaoView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<KaitibaogaoView> selectListView(Wrapper<KaitibaogaoEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public KaitibaogaoView selectView(Wrapper<KaitibaogaoEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
