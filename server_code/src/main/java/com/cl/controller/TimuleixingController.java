package com.cl.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.cl.utils.ValidatorUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.cl.annotation.IgnoreAuth;

import com.cl.entity.TimuleixingEntity;
import com.cl.entity.view.TimuleixingView;

import com.cl.service.TimuleixingService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 题目类型
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-27 12:32:44
 */
@RestController
@RequestMapping("/timuleixing")
public class TimuleixingController {
    @Autowired
    private TimuleixingService timuleixingService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,TimuleixingEntity timuleixing,
		HttpServletRequest request){
        EntityWrapper<TimuleixingEntity> ew = new EntityWrapper<TimuleixingEntity>();

		PageUtils page = timuleixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, timuleixing), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,TimuleixingEntity timuleixing, 
		HttpServletRequest request){
        EntityWrapper<TimuleixingEntity> ew = new EntityWrapper<TimuleixingEntity>();

		PageUtils page = timuleixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, timuleixing), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( TimuleixingEntity timuleixing){
       	EntityWrapper<TimuleixingEntity> ew = new EntityWrapper<TimuleixingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( timuleixing, "timuleixing")); 
        return R.ok().put("data", timuleixingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(TimuleixingEntity timuleixing){
        EntityWrapper< TimuleixingEntity> ew = new EntityWrapper< TimuleixingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( timuleixing, "timuleixing")); 
		TimuleixingView timuleixingView =  timuleixingService.selectView(ew);
		return R.ok("查询题目类型成功").put("data", timuleixingView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        TimuleixingEntity timuleixing = timuleixingService.selectById(id);
		timuleixing = timuleixingService.selectView(new EntityWrapper<TimuleixingEntity>().eq("id", id));
        return R.ok().put("data", timuleixing);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        TimuleixingEntity timuleixing = timuleixingService.selectById(id);
		timuleixing = timuleixingService.selectView(new EntityWrapper<TimuleixingEntity>().eq("id", id));
        return R.ok().put("data", timuleixing);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody TimuleixingEntity timuleixing, HttpServletRequest request){
    	timuleixing.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(timuleixing);
        timuleixingService.insert(timuleixing);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody TimuleixingEntity timuleixing, HttpServletRequest request){
    	timuleixing.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(timuleixing);
        timuleixingService.insert(timuleixing);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody TimuleixingEntity timuleixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(timuleixing);
        timuleixingService.updateById(timuleixing);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        timuleixingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
