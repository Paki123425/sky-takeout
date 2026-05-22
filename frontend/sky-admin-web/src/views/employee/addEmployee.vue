<template>
  <div class="addBrand-container">
    <div class="container">
      <el-form :model="ruleForm" :rules="rules" ref="ruleForm" label-width="180px">
        <el-form-item label="账号" prop="username">
          <el-input v-model="ruleForm.username"></el-input>
        </el-form-item>
        <el-form-item label="员工姓名" prop="name">
          <el-input v-model="ruleForm.name"></el-input>
        </el-form-item>
        <el-form-item label="手机号" prop="phone">
          <el-input v-model="ruleForm.phone"></el-input>
        </el-form-item>
        <el-form-item label="性别" prop="sex">
            <el-radio v-model="ruleForm.sex" label="1">男</el-radio>
            <el-radio v-model="ruleForm.sex" label="2">女</el-radio>
        </el-form-item>
        <el-form-item label="身份证号" prop="idNumber">
          <el-input v-model="ruleForm.idNumber"></el-input>
        </el-form-item>
        <div class="subBox">
          <el-button type="primary" @click="submitForm('ruleForm',false)">保存</el-button>
          <el-button 
            v-if="optType === 'add'" 
            type="primary" 
            @click="submitForm('ruleForm',true)">保存并继续添加员工
          </el-button>
          <el-button @click="() => this.$router.push('/employee')">返回</el-button>
        </div>
      </el-form>
    </div>
  </div>
</template>

<script lang="ts">
import { addEmployee, queryEmployeeById ,updateEmployee} from '@/api/employee'

export default {
  data(){
    return{
      optType: '', //操作类型，add表示新增，update表示修改
      ruleForm: {
        name: '',
        username: '',
        sex: '1',
        phone: '',
        idNumber: ''
      },
      rules: {
        name: [
          { required: true, message: '请输入员工姓名', trigger: 'blur' },
        ],
        username: [
          { required: true, message: '请输入员工账号', trigger: 'blur' },
        ],
        phone: [
          { required: true, message: '请输入正确的手机号', trigger: 'blur' ,validator: (rule, value, callback) => {
            if(value === '' || !/^1[3-9]\d{9}$/.test(value)){
              callback(new Error('请输入正确的手机号!'))
            }else{
              callback()
             }
           }
         }
        ],
        idNumber: [
            {required: true,trigger:'blur',validator: (rule, value, callback) => {
              if(value === '' || (!/(^\d{15}$)|(^\d{18}$)|(^\d{17}(\d|X|x)$)/.test(value))){
                callback(new Error('请输入正确的身份证号!'))
              }else{
                callback()
            }
           }
          }
        ]
      }
    }
  },
  created(){
    // 根据路由参数判断操作类型
    if(this.$route.query.id){
      this.optType = 'update'
    }else{
      this.optType = 'add'
    }
    //如果是修改操作，查询员工信息，并回显到表单中
    if(this.optType === 'update'){
      queryEmployeeById(this.$route.query.id).then(res => {
        if(res.data.code === 1){
          this.ruleForm = res.data.data
        }
      })
    }
  },
  methods:{
    submitForm(formName,isContinue){
      // 进行表单校验
      this.$refs[formName].validate((valid) => {
        if (valid) {
          if(this.optType === 'add'){
          //alert('submit!')
          addEmployee(this.ruleForm).then(res => {
            if(res.data.code === 1){
              this.$message.success('员工添加成功！')
            }
            if(isContinue){
              //清空表单数据
              this.ruleForm = {
                name: '',
                username: '',
                sex: '1',
                phone: '',
                idNumber: ''
              }
            }
          })
         }else{
          //修改操作
          updateEmployee(this.ruleForm).then(res => {
            if(res.data.code === 1){
              this.$message.success('员工信息修改成功！')
              this.$router.push('/employee') //返回员工列表页面
              }
            })
          }
        }
      })
    }
  }
}

</script>

<style lang="scss" scoped>
.addBrand {
  &-container {
    margin: 30px;
    margin-top: 30px;
    .HeadLable {
      background-color: transparent;
      margin-bottom: 0px;
      padding-left: 0px;
    }
    .container {
      position: relative;
      z-index: 1;
      background: #fff;
      padding: 30px;
      border-radius: 4px;
      // min-height: 500px;
      .subBox {
        padding-top: 30px;
        text-align: center;
        border-top: solid 1px $gray-5;
      }
    }
    .idNumber {
      margin-bottom: 39px;
    }

    .el-form-item {
      margin-bottom: 29px;
    }
    .el-input {
      width: 293px;
    }
  }
}
</style>
