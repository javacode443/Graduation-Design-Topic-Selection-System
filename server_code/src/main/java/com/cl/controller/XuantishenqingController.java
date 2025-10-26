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

import com.cl.entity.XuantishenqingEntity;
import com.cl.entity.view.XuantishenqingView;

import com.cl.service.XuantishenqingService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 选题申请
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-27 12:32:44
 */
@RestController
@RequestMapping("/xuantishenqing")
public class XuantishenqingController {
    @Autowired
    private XuantishenqingService xuantishenqingService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,XuantishenqingEntity xuantishenqing,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("jiaoshi")) {
			xuantishenqing.setJiaoshigonghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("xuesheng")) {
			xuantishenqing.setXuehao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<XuantishenqingEntity> ew = new EntityWrapper<XuantishenqingEntity>();

		PageUtils page = xuantishenqingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, xuantishenqing), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,XuantishenqingEntity xuantishenqing, 
		HttpServletRequest request){
        EntityWrapper<XuantishenqingEntity> ew = new EntityWrapper<XuantishenqingEntity>();

		PageUtils page = xuantishenqingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, xuantishenqing), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( XuantishenqingEntity xuantishenqing){
       	EntityWrapper<XuantishenqingEntity> ew = new EntityWrapper<XuantishenqingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( xuantishenqing, "xuantishenqing")); 
        return R.ok().put("data", xuantishenqingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(XuantishenqingEntity xuantishenqing){
        EntityWrapper< XuantishenqingEntity> ew = new EntityWrapper< XuantishenqingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( xuantishenqing, "xuantishenqing")); 
		XuantishenqingView xuantishenqingView =  xuantishenqingService.selectView(ew);
		return R.ok("查询选题申请成功").put("data", xuantishenqingView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        XuantishenqingEntity xuantishenqing = xuantishenqingService.selectById(id);
		xuantishenqing = xuantishenqingService.selectView(new EntityWrapper<XuantishenqingEntity>().eq("id", id));
        return R.ok().put("data", xuantishenqing);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        XuantishenqingEntity xuantishenqing = xuantishenqingService.selectById(id);
		xuantishenqing = xuantishenqingService.selectView(new EntityWrapper<XuantishenqingEntity>().eq("id", id));
        return R.ok().put("data", xuantishenqing);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody XuantishenqingEntity xuantishenqing, HttpServletRequest request){
    	xuantishenqing.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(xuantishenqing);
        xuantishenqingService.insert(xuantishenqing);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody XuantishenqingEntity xuantishenqing, HttpServletRequest request){
    	xuantishenqing.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(xuantishenqing);
        xuantishenqingService.insert(xuantishenqing);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody XuantishenqingEntity xuantishenqing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(xuantishenqing);
        xuantishenqingService.updateById(xuantishenqing);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        xuantishenqingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
