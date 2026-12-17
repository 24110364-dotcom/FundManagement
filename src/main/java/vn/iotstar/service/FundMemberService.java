
package vn.iotstar.service;

import vn.iotstar.entity.FundMember;

public interface FundMemberService {

    boolean register(FundMember member);

    FundMember login(String email, String password);

    FundMember findByEmail(String email);
}

