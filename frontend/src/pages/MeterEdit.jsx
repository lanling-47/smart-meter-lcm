import React, { useEffect, useState } from 'react'
import { useParams, useNavigate } from 'react-router-dom'
import { Card, Form, Input, Select, DatePicker, Button, Space, message, InputNumber } from 'antd'
import { ArrowLeftOutlined, SaveOutlined } from '@ant-design/icons'
import axios from '../services/axios'
import dayjs from 'dayjs'

const { Option } = Select
const { TextArea } = Input

const MeterEdit = () => {
  const { id } = useParams()
  const navigate = useNavigate()
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [submitting, setSubmitting] = useState(false)
  const isEdit = !!id

  useEffect(() => {
    if (isEdit) {
      fetchMeterDetail()
    }
  }, [id])

  const fetchMeterDetail = async () => {
    setLoading(true)
    try {
      const response = await axios.get(`/api/v1/meters/${id}`)
      const meter = response.data.data
      form.setFieldsValue({
        ...meter,
        installationDate: meter.installationDate ? dayjs(meter.installationDate) : null,
      })
    } catch (error) {
      message.error('获取电表信息失败')
      console.error('Failed to fetch meter:', error)
    } finally {
      setLoading(false)
    }
  }

  const handleSubmit = async (values) => {
    setSubmitting(true)
    try {
      const data = {
        ...values,
        installationDate: values.installationDate ? values.installationDate.format('YYYY-MM-DD') : null,
      }

      if (isEdit) {
        await axios.put(`/api/v1/meters/${id}`, data)
        message.success('更新成功')
      } else {
        await axios.post('/api/v1/meters', data)
        message.success('创建成功')
      }
      navigate('/meters')
    } catch (error) {
      message.error(isEdit ? '更新失败' : '创建失败')
      console.error('Failed to submit meter:', error)
    } finally {
      setSubmitting(false)
    }
  }

  return (
    <div>
      <Card style={{ marginBottom: 16 }}>
        <Space>
          <Button icon={<ArrowLeftOutlined />} onClick={() => navigate('/meters')}>
            返回
          </Button>
        </Space>
      </Card>

      <Card title={isEdit ? '编辑电表' : '新增电表'} loading={loading}>
        <Form
          form={form}
          layout="vertical"
          onFinish={handleSubmit}
          initialValues={{
            status: 'active',
            accuracyClass: '1.0',
            communicationProtocol: 'Modbus',
            ratedVoltage: 220,
            ratedCurrent: 60,
          }}
        >
          <Form.Item
            label="电表编号"
            name="meterId"
            rules={[{ required: true, message: '请输入电表编号' }]}
          >
            <Input placeholder="例如: DT-2024-001" />
          </Form.Item>

          <Form.Item
            label="制造商"
            name="manufacturer"
            rules={[{ required: true, message: '请输入制造商' }]}
          >
            <Input placeholder="例如: 华立科技" />
          </Form.Item>

          <Form.Item
            label="型号"
            name="model"
            rules={[{ required: true, message: '请输入型号' }]}
          >
            <Input placeholder="例如: DTZY545-G" />
          </Form.Item>

          <Form.Item
            label="安装位置"
            name="location"
            rules={[{ required: true, message: '请输入安装位置' }]}
          >
            <Input placeholder="例如: 北京市朝阳区望京SOHO" />
          </Form.Item>

          <Form.Item
            label="安装日期"
            name="installationDate"
            rules={[{ required: true, message: '请选择安装日期' }]}
          >
            <DatePicker style={{ width: '100%' }} />
          </Form.Item>

          <Form.Item
            label="额定电压 (V)"
            name="ratedVoltage"
            rules={[{ required: true, message: '请输入额定电压' }]}
          >
            <InputNumber min={0} style={{ width: '100%' }} />
          </Form.Item>

          <Form.Item
            label="额定电流 (A)"
            name="ratedCurrent"
            rules={[{ required: true, message: '请输入额定电流' }]}
          >
            <InputNumber min={0} style={{ width: '100%' }} />
          </Form.Item>

          <Form.Item
            label="精度等级"
            name="accuracyClass"
            rules={[{ required: true, message: '请选择精度等级' }]}
          >
            <Select>
              <Option value="0.2">0.2级</Option>
              <Option value="0.5">0.5级</Option>
              <Option value="1.0">1.0级</Option>
              <Option value="2.0">2.0级</Option>
            </Select>
          </Form.Item>

          <Form.Item
            label="通信协议"
            name="communicationProtocol"
            rules={[{ required: true, message: '请选择通信协议' }]}
          >
            <Select>
              <Option value="Modbus">Modbus</Option>
              <Option value="DL/T645">DL/T645</Option>
              <Option value="IEC 61850">IEC 61850</Option>
              <Option value="MQTT">MQTT</Option>
            </Select>
          </Form.Item>

          <Form.Item
            label="状态"
            name="status"
            rules={[{ required: true, message: '请选择状态' }]}
          >
            <Select>
              <Option value="active">正常运行</Option>
              <Option value="warning">需要关注</Option>
              <Option value="critical">严重退化</Option>
              <Option value="retired">已退役</Option>
            </Select>
          </Form.Item>

          <Form.Item>
            <Space>
              <Button type="primary" htmlType="submit" icon={<SaveOutlined />} loading={submitting}>
                {isEdit ? '保存' : '创建'}
              </Button>
              <Button onClick={() => navigate('/meters')}>
                取消
              </Button>
            </Space>
          </Form.Item>
        </Form>
      </Card>
    </div>
  )
}

export default MeterEdit

