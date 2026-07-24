package com.matematch.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.matematch.service.UserTeamService;
import com.matematch.model.domain.UserTeam;
import com.matematch.mapper.UserTeamMapper;
import org.springframework.stereotype.Service;

@Service
public class UserTeamServiceImpl extends ServiceImpl<UserTeamMapper, UserTeam>
        implements UserTeamService {

}
