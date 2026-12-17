package vn.iotstar.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import vn.iotstar.entity.FundMember;
import java.util.Optional;

public interface FundMemberRepository
        extends JpaRepository<FundMember, Long> {

    Optional<FundMember> findByEmail(String email);
}