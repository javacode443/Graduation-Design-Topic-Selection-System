package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.TimuxinxiEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.TimuxinxiView;


/**
 * 题目信息
 *
 * @author 
 * @email 
 * @date 2024-02-27 12:32:44
 */
public interface TimuxinxiService extends IService<TimuxinxiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<TimuxinxiView> selectListView(Wrapper<TimuxinxiEntity> wrapper);
   	
   	TimuxinxiView selectView(@Param("ew") Wrapper<TimuxinxiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<TimuxinxiEntity> wrapper);
   	

}

