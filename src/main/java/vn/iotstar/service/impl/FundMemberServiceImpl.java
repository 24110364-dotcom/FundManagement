
package vn.iotstar.service.impl;

import org.springframework.stereotype.Service;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

import vn.iotstar.entity.FundMember;
import vn.iotstar.repository.FundMemberRepository;
import vn.iotstar.service.FundMemberService;

@Service
public class FundMemberServiceImpl implements FundMemberService {

    private final FundMemberRepository repository;

    private final BCryptPasswordEncoder passwordEncoder =
            new BCryptPasswordEncoder();

    public FundMemberServiceImpl(FundMemberRepository repository) {
        this.repository = repository;
    }

    @Override
    public boolean register(FundMember member) {

        if (member.getEmail() == null
                || member.getEmail().isBlank()
                || member.getFullName() == null
                || member.getFullName().isBlank()
                || member.getPassword() == null
                || member.getPassword().length() < 6
                || member.getPassword().getBytes(
                    java.nio.charset.StandardCharsets.UTF_8).length > 72) {
            return false;
        }

        member.setEmail(member.getEmail().trim().toLowerCase(
                java.util.Locale.ROOT));

        if (repository.findByEmail(member.getEmail()).isPresent()) {
            return false;
        }

        member.setMemberId(null);

        member.setPassword(
                passwordEncoder.encode(member.getPassword()));

        member.setRole("USER");

        repository.save(member);

        return true;
    }

    @Override
    public FundMember login(String email, String password) {

        if (email == null || password == null) {
            return null;
        }

        FundMember member = findByEmail(email);

        if (member != null
                && passwordEncoder.matches(
                    password, member.getPassword())) {
            return member;
        }

        return null;
    }

    @Override
    public FundMember findByEmail(String email) {

        if (email == null) {
            return null;
        }

        return repository.findByEmail(
                email.trim().toLowerCase(java.util.Locale.ROOT))
                .orElse(null);
    }
}
