package vn.iotstar.service.impl;

import java.util.List;

import org.springframework.stereotype.Service;

import vn.iotstar.entity.ClassFund;
import vn.iotstar.repository.ClassFundRepository;
import vn.iotstar.service.ClassFundService;

@Service
public class ClassFundServiceImpl implements ClassFundService {

    private final ClassFundRepository repository;

    public ClassFundServiceImpl(ClassFundRepository repository) {
        this.repository = repository;
    }

    @Override
    public List<ClassFund> findAll() {
        return repository.findAll();
    }

    @Override
    public ClassFund findById(Long id) {
        return repository.findById(id).orElse(null);
    }

    @Override
    public ClassFund save(ClassFund fund) {
        return repository.save(fund);
    }

    @Override
    public void deleteById(Long id) {
        repository.deleteById(id);
    }
}