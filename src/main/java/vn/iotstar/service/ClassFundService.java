package vn.iotstar.service;

import java.util.List;
import vn.iotstar.entity.ClassFund;

public interface ClassFundService {

    List<ClassFund> findAll();

    ClassFund findById(Long id);

    ClassFund save(ClassFund fund);

    void deleteById(Long id);
}