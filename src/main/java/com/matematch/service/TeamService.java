package com.matematch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.matematch.model.domain.Team;
import com.matematch.model.domain.User;
import com.matematch.model.dto.TeamQuery;
import com.matematch.model.request.TeamJoinRequest;
import com.matematch.model.request.TeamQuitRequest;
import com.matematch.model.request.TeamUpdateRequest;
import com.matematch.model.vo.TeamUserVO;

import java.util.List;

public interface TeamService extends IService<Team> {

    long addTeam(Team team, User loginUser);

    List<TeamUserVO> listTeams(TeamQuery teamQuery, boolean isAdmin);

    boolean updateTeam(TeamUpdateRequest teamUpdateRequest, User loginUser);

    boolean joinTeam(TeamJoinRequest teamJoinRequest, User loginUser);

    boolean quitTeam(TeamQuitRequest teamQuitRequest, User loginUser);

    boolean deleteTeam(long id, User loginUser);
}
