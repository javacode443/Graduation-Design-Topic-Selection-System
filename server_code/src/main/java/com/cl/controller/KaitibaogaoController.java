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

import com.cl.entity.KaitibaogaoEntity;
import com.cl.entity.view.KaitibaogaoView;

import com.cl.service.KaitibaogaoService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 开题报告
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-27 12:32:44
 */
@RestController
@RequestMapping("/kaitibaogao")
public class KaitibaogaoController {
    @Autowired
    private KaitibaogaoService kaitibaogaoService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,KaitibaogaoEntity kaitibaogao,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("jiaoshi")) {
			kaitibaogao.setJiaoshigonghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("xuesheng")) {
			kaitibaogao.setXuehao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<KaitibaogaoEntity> ew = new EntityWrapper<KaitibaogaoEntity>();

		PageUtils page = kaitibaogaoService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, kaitibaogao), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,KaitibaogaoEntity kaitibaogao, 
		HttpServletRequest request){
        EntityWrapper<KaitibaogaoEntity> ew = new EntityWrapper<KaitibaogaoEntity>();

		PageUtils page = kaitibaogaoService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, kaitibaogao), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( KaitibaogaoEntity kaitibaogao){
       	EntityWrapper<KaitibaogaoEntity> ew = new EntityWrapper<KaitibaogaoEntity>();
      	ew.allEq(MPUtil.allEQMapPre( kaitibaogao, "kaitibaogao")); 
        return R.ok().put("data", kaitibaogaoService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(KaitibaogaoEntity kaitibaogao){
        EntityWrapper< KaitibaogaoEntity> ew = new EntityWrapper< KaitibaogaoEntity>();
 		ew.allEq(MPUtil.allEQMapPre( kaitibaogao, "kaitibaogao")); 
		KaitibaogaoView kaitibaogaoView =  kaitibaogaoService.selectView(ew);
		return R.ok("查询开题报告成功").put("data", kaitibaogaoView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        KaitibaogaoEntity kaitibaogao = kaitibaogaoService.selectById(id);
		kaitibaogao = kaitibaogaoService.selectView(new EntityWrapper<KaitibaogaoEntity>().eq("id", id));
        return R.ok().put("data", kaitibaogao);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        KaitibaogaoEntity kaitibaogao = kaitibaogaoService.selectById(id);
		kaitibaogao = kaitibaogaoService.selectView(new EntityWrapper<KaitibaogaoEntity>().eq("id", id));
        return R.ok().put("data", kaitibaogao);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody KaitibaogaoEntity kaitibaogao, HttpServletRequest request){
    	kaitibaogao.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(kaitibaogao);
        kaitibaogaoService.insert(kaitibaogao);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody KaitibaogaoEntity kaitibaogao, HttpServletRequest request){
    	kaitibaogao.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(kaitibaogao);
        kaitibaogaoService.insert(kaitibaogao);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody KaitibaogaoEntity kaitibaogao, HttpServletRequest request){
        //ValidatorUtils.validateEntity(kaitibaogao);
        kaitibaogaoService.updateById(kaitibaogao);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        kaitibaogaoService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
