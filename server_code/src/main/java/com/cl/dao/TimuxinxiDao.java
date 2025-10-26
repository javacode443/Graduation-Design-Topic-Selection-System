package com.cl.dao;

import com.cl.entity.TimuxinxiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.TimuxinxiView;


/**
 * 题目信息
 * 
 * @author 
 * @email 
 * @date 2024-02-27 12:32:44
 */
public interface TimuxinxiDao extends BaseMapper<TimuxinxiEntity> {
	
	List<TimuxinxiView> selectListView(@Param("ew") Wrapper<TimuxinxiEntity> wrapper);

	List<TimuxinxiView> selectListView(Pagination page,@Param("ew") Wrapper<TimuxinxiEntity> wrapper);
	
	TimuxinxiView selectView(@Param("ew") Wrapper<TimuxinxiEntity> wrapper);
	

}
