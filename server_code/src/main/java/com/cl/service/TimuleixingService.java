package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.TimuleixingEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.TimuleixingView;


/**
 * 题目类型
 *
 * @author 
 * @email 
 * @date 2024-02-27 12:32:44
 */
public interface TimuleixingService extends IService<TimuleixingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<TimuleixingView> selectListView(Wrapper<TimuleixingEntity> wrapper);
   	
   	TimuleixingView selectView(@Param("ew") Wrapper<TimuleixingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<TimuleixingEntity> wrapper);
   	

}

