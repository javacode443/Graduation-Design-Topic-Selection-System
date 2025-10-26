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

import com.cl.entity.LunwenchugaoEntity;
import com.cl.entity.view.LunwenchugaoView;

import com.cl.service.LunwenchugaoService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 论文初稿
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-27 12:32:45
 */
@RestController
@RequestMapping("/lunwenchugao")
public class LunwenchugaoController {
    @Autowired
    private LunwenchugaoService lunwenchugaoService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,LunwenchugaoEntity lunwenchugao,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("jiaoshi")) {
			lunwenchugao.setJiaoshigonghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("xuesheng")) {
			lunwenchugao.setXuehao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<LunwenchugaoEntity> ew = new EntityWrapper<LunwenchugaoEntity>();

		PageUtils page = lunwenchugaoService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, lunwenchugao), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,LunwenchugaoEntity lunwenchugao, 
		HttpServletRequest request){
        EntityWrapper<LunwenchugaoEntity> ew = new EntityWrapper<LunwenchugaoEntity>();

		PageUtils page = lunwenchugaoService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, lunwenchugao), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( LunwenchugaoEntity lunwenchugao){
       	EntityWrapper<LunwenchugaoEntity> ew = new EntityWrapper<LunwenchugaoEntity>();
      	ew.allEq(MPUtil.allEQMapPre( lunwenchugao, "lunwenchugao")); 
        return R.ok().put("data", lunwenchugaoService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(LunwenchugaoEntity lunwenchugao){
        EntityWrapper< LunwenchugaoEntity> ew = new EntityWrapper< LunwenchugaoEntity>();
 		ew.allEq(MPUtil.allEQMapPre( lunwenchugao, "lunwenchugao")); 
		LunwenchugaoView lunwenchugaoView =  lunwenchugaoService.selectView(ew);
		return R.ok("查询论文初稿成功").put("data", lunwenchugaoView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        LunwenchugaoEntity lunwenchugao = lunwenchugaoService.selectById(id);
		lunwenchugao = lunwenchugaoService.selectView(new EntityWrapper<LunwenchugaoEntity>().eq("id", id));
        return R.ok().put("data", lunwenchugao);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        LunwenchugaoEntity lunwenchugao = lunwenchugaoService.selectById(id);
		lunwenchugao = lunwenchugaoService.selectView(new EntityWrapper<LunwenchugaoEntity>().eq("id", id));
        return R.ok().put("data", lunwenchugao);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody LunwenchugaoEntity lunwenchugao, HttpServletRequest request){
    	lunwenchugao.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(lunwenchugao);
        lunwenchugaoService.insert(lunwenchugao);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody LunwenchugaoEntity lunwenchugao, HttpServletRequest request){
    	lunwenchugao.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(lunwenchugao);
        lunwenchugaoService.insert(lunwenchugao);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody LunwenchugaoEntity lunwenchugao, HttpServletRequest request){
        //ValidatorUtils.validateEntity(lunwenchugao);
        lunwenchugaoService.updateById(lunwenchugao);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        lunwenchugaoService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
