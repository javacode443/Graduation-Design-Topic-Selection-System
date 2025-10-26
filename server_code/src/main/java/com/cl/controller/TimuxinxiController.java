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

import com.cl.entity.TimuxinxiEntity;
import com.cl.entity.view.TimuxinxiView;

import com.cl.service.TimuxinxiService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;
import com.cl.service.StoreupService;
import com.cl.entity.StoreupEntity;

/**
 * 题目信息
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-27 12:32:44
 */
@RestController
@RequestMapping("/timuxinxi")
public class TimuxinxiController {
    @Autowired
    private TimuxinxiService timuxinxiService;

    @Autowired
    private StoreupService storeupService;


    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,TimuxinxiEntity timuxinxi,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("jiaoshi")) {
			timuxinxi.setJiaoshigonghao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<TimuxinxiEntity> ew = new EntityWrapper<TimuxinxiEntity>();

		PageUtils page = timuxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, timuxinxi), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,TimuxinxiEntity timuxinxi, 
		HttpServletRequest request){
        EntityWrapper<TimuxinxiEntity> ew = new EntityWrapper<TimuxinxiEntity>();

		PageUtils page = timuxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, timuxinxi), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( TimuxinxiEntity timuxinxi){
       	EntityWrapper<TimuxinxiEntity> ew = new EntityWrapper<TimuxinxiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( timuxinxi, "timuxinxi")); 
        return R.ok().put("data", timuxinxiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(TimuxinxiEntity timuxinxi){
        EntityWrapper< TimuxinxiEntity> ew = new EntityWrapper< TimuxinxiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( timuxinxi, "timuxinxi")); 
		TimuxinxiView timuxinxiView =  timuxinxiService.selectView(ew);
		return R.ok("查询题目信息成功").put("data", timuxinxiView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        TimuxinxiEntity timuxinxi = timuxinxiService.selectById(id);
		timuxinxi = timuxinxiService.selectView(new EntityWrapper<TimuxinxiEntity>().eq("id", id));
        return R.ok().put("data", timuxinxi);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        TimuxinxiEntity timuxinxi = timuxinxiService.selectById(id);
		timuxinxi = timuxinxiService.selectView(new EntityWrapper<TimuxinxiEntity>().eq("id", id));
        return R.ok().put("data", timuxinxi);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody TimuxinxiEntity timuxinxi, HttpServletRequest request){
    	timuxinxi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(timuxinxi);
        timuxinxiService.insert(timuxinxi);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody TimuxinxiEntity timuxinxi, HttpServletRequest request){
    	timuxinxi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(timuxinxi);
        timuxinxiService.insert(timuxinxi);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody TimuxinxiEntity timuxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(timuxinxi);
        timuxinxiService.updateById(timuxinxi);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        timuxinxiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
