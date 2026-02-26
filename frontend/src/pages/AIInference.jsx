import React, { useState } from 'react'
import { Card, Row, Col, Form, Input, Select, Button, Upload, Table, Progress, Tag, Space, message, Divider, Statistic } from 'antd'
import { 
  RobotOutlined, 
  UploadOutlined, 
  PlayCircleOutlined, 
  DownloadOutlined,
  ThunderboltOutlined,
  LineChartOutlined,
  ExperimentOutlined,
  CheckCircleOutlined
} from '@ant-design/icons'
import axios from '../services/axios'

const { Option } = Select
const { TextArea } = Input

const AIInference = () => {
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(false)
  const [predictionResult, setPredictionResult] = useState(null)
  const [batchResults, setBatchResults] = useState([])
  const [modelInfo, setModelInfo] = useState({
    name: 'LSTM-RUL预测模型',
    version: 'v1.0.0',
    accuracy: 94.5,
    lastTrained: '2024-02-15',
    status: 'active'
  })

  // 单个电表预测
  const handleSinglePredict = async (values) => {
    setLoading(true)
    try {
      const response = await axios.post('/api/v1/ai/predict', values)
      setPredictionResult(response.data.data)
      message.success('预测完成')
    } catch (error) {
      message.error('预测失败，请检查输入数据')
      console.error('Prediction failed:', error)
    } finally {
      setLoading(false)
    }
  }

  // 批量预测
  const handleBatchPredict = async () => {
    setLoading(true)
    try {
      const response = await axios.post('/api/v1/ai/batch-predict')
      setBatchResults(response.data.data || [])
      message.success(`批量预测完成，共处理 ${response.data.data?.length || 0} 个电表`)
    } catch (error) {
      message.error('批量预测失败')
      console.error('Batch prediction failed:', error)
    } finally {
      setLoading(false)
    }
  }

  // 模型训练
  const handleTrainModel = async () => {
    message.info('模型训练功能开发中...')
    // TODO: 实现模型训练逻辑
  }

  // 导出结果
  const handleExport = () => {
    if (batchResults.length === 0) {
      message.warning('没有可导出的数据')
      return
    }
    // TODO: 实现导出功能
    message.success('导出功能开发中...')
  }

  const columns = [
    {
      title: '电表编号',
      dataIndex: 'meterId',
      key: 'meterId',
      fixed: 'left',
      width: 150,
    },
    {
      title: '当前健康度',
      dataIndex: 'currentHealth',
      key: 'currentHealth',
      width: 150,
      render: (health) => (
        <Progress 
          percent={health} 
          size="small"
          status={health < 50 ? 'exception' : health < 70 ? 'normal' : 'success'}
        />
      )
    },
    {
      title: '预测RUL',
      dataIndex: 'predictedRul',
      key: 'predictedRul',
      width: 120,
      sorter: (a, b) => a.predictedRul - b.predictedRul,
      render: (rul) => {
        let color = 'green'
        if (rul < 90) color = 'red'
        else if (rul < 180) color = 'orange'
        return <Tag color={color}>{rul} 天</Tag>
      }
    },
    {
      title: '置信度',
      dataIndex: 'confidence',
      key: 'confidence',
      width: 120,
      render: (conf) => `${(conf * 100).toFixed(1)}%`
    },
    {
      title: '预测失效日期',
      dataIndex: 'predictedFailureDate',
      key: 'predictedFailureDate',
      width: 130,
    },
    {
      title: '风险等级',
      dataIndex: 'riskLevel',
      key: 'riskLevel',
      width: 100,
      render: (risk) => {
        const colors = {
          low: 'green',
          medium: 'orange',
          high: 'red',
          critical: 'purple'
        }
        const texts = {
          low: '低风险',
          medium: '中风险',
          high: '高风险',
          critical: '严重'
        }
        return <Tag color={colors[risk]}>{texts[risk]}</Tag>
      }
    },
    {
      title: '建议措施',
      dataIndex: 'recommendation',
      key: 'recommendation',
      ellipsis: true,
    },
  ]

  return (
    <div>
      {/* 模型信息卡片 */}
      <Row gutter={16} style={{ marginBottom: 16 }}>
        <Col span={6}>
          <Card>
            <Statistic
              title="模型名称"
              value={modelInfo.name}
              prefix={<ExperimentOutlined />}
              valueStyle={{ fontSize: 16 }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="模型版本"
              value={modelInfo.version}
              prefix={<CheckCircleOutlined />}
              valueStyle={{ fontSize: 16 }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="预测准确率"
              value={modelInfo.accuracy}
              suffix="%"
              prefix={<LineChartOutlined />}
              valueStyle={{ color: '#3f8600' }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="最后训练时间"
              value={modelInfo.lastTrained}
              prefix={<ThunderboltOutlined />}
              valueStyle={{ fontSize: 16 }}
            />
          </Card>
        </Col>
      </Row>

      {/* 单个预测 */}
      <Card 
        title={
          <Space>
            <RobotOutlined />
            <span>单电表RUL预测</span>
          </Space>
        }
        style={{ marginBottom: 16 }}
      >
        <Form
          form={form}
          layout="vertical"
          onFinish={handleSinglePredict}
        >
          <Row gutter={16}>
            <Col span={8}>
              <Form.Item
                label="电表编号"
                name="meterId"
                rules={[{ required: true, message: '请输入电表编号' }]}
              >
                <Input placeholder="例如: DT-2024-001" />
              </Form.Item>
            </Col>
            <Col span={8}>
              <Form.Item
                label="当前误差率 (%)"
                name="errorRate"
                rules={[{ required: true, message: '请输入误差率' }]}
              >
                <Input type="number" placeholder="例如: 0.015" />
              </Form.Item>
            </Col>
            <Col span={8}>
              <Form.Item
                label="运行天数"
                name="operatingDays"
                rules={[{ required: true, message: '请输入运行天数' }]}
              >
                <Input type="number" placeholder="例如: 365" />
              </Form.Item>
            </Col>
          </Row>

          <Row gutter={16}>
            <Col span={8}>
              <Form.Item
                label="平均温度 (°C)"
                name="avgTemperature"
                rules={[{ required: true, message: '请输入平均温度' }]}
              >
                <Input type="number" placeholder="例如: 35.5" />
              </Form.Item>
            </Col>
            <Col span={8}>
              <Form.Item
                label="平均负载率 (%)"
                name="avgLoadRate"
                rules={[{ required: true, message: '请输入平均负载率' }]}
              >
                <Input type="number" placeholder="例如: 75" />
              </Form.Item>
            </Col>
            <Col span={8}>
              <Form.Item
                label="校准次数"
                name="calibrationCount"
                rules={[{ required: true, message: '请输入校准次数' }]}
              >
                <Input type="number" placeholder="例如: 2" />
              </Form.Item>
            </Col>
          </Row>

          <Form.Item>
            <Space>
              <Button 
                type="primary" 
                htmlType="submit" 
                icon={<PlayCircleOutlined />}
                loading={loading}
              >
                开始预测
              </Button>
              <Button onClick={() => form.resetFields()}>
                重置
              </Button>
            </Space>
          </Form.Item>
        </Form>

        {predictionResult && (
          <>
            <Divider>预测结果</Divider>
            <Row gutter={16}>
              <Col span={6}>
                <Card>
                  <Statistic
                    title="预测RUL"
                    value={predictionResult.predictedRul}
                    suffix="天"
                    valueStyle={{ 
                      color: predictionResult.predictedRul < 90 ? '#cf1322' : '#3f8600' 
                    }}
                  />
                </Card>
              </Col>
              <Col span={6}>
                <Card>
                  <Statistic
                    title="健康度"
                    value={predictionResult.healthScore}
                    suffix="%"
                    precision={1}
                    valueStyle={{ 
                      color: predictionResult.healthScore < 50 ? '#cf1322' : '#3f8600' 
                    }}
                  />
                </Card>
              </Col>
              <Col span={6}>
                <Card>
                  <Statistic
                    title="置信度"
                    value={predictionResult.confidence * 100}
                    suffix="%"
                    precision={1}
                  />
                </Card>
              </Col>
              <Col span={6}>
                <Card>
                  <Statistic
                    title="风险等级"
                    value={predictionResult.riskLevel === 'low' ? '低' : 
                           predictionResult.riskLevel === 'medium' ? '中' : 
                           predictionResult.riskLevel === 'high' ? '高' : '严重'}
                    valueStyle={{ 
                      color: predictionResult.riskLevel === 'low' ? '#3f8600' : 
                             predictionResult.riskLevel === 'medium' ? '#faad14' : '#cf1322'
                    }}
                  />
                </Card>
              </Col>
            </Row>
            <Card style={{ marginTop: 16 }}>
              <p><strong>预测失效日期：</strong>{predictionResult.predictedFailureDate}</p>
              <p><strong>建议措施：</strong>{predictionResult.recommendation}</p>
            </Card>
          </>
        )}
      </Card>

      {/* 批量预测 */}
      <Card 
        title={
          <Space>
            <ThunderboltOutlined />
            <span>批量RUL预测</span>
          </Space>
        }
        extra={
          <Space>
            <Button 
              type="primary" 
              icon={<PlayCircleOutlined />}
              onClick={handleBatchPredict}
              loading={loading}
            >
              批量预测所有电表
            </Button>
            <Button 
              icon={<DownloadOutlined />}
              onClick={handleExport}
              disabled={batchResults.length === 0}
            >
              导出结果
            </Button>
          </Space>
        }
      >
        <Table
          columns={columns}
          dataSource={batchResults}
          rowKey="meterId"
          loading={loading}
          pagination={{ pageSize: 10 }}
          scroll={{ x: 1200 }}
        />
      </Card>

      {/* 模型管理 */}
      <Card 
        title={
          <Space>
            <ExperimentOutlined />
            <span>模型管理</span>
          </Space>
        }
        style={{ marginTop: 16 }}
      >
        <Space size="large">
          <Button icon={<UploadOutlined />}>
            上传新模型
          </Button>
          <Button icon={<PlayCircleOutlined />} onClick={handleTrainModel}>
            重新训练模型
          </Button>
          <Button icon={<DownloadOutlined />}>
            导出模型
          </Button>
        </Space>
        
        <Divider />
        
        <div style={{ color: '#666' }}>
          <p><strong>模型说明：</strong></p>
          <p>• 基于LSTM深度学习网络的RUL预测模型</p>
          <p>• 训练数据：10000+电表历史运行数据</p>
          <p>• 输入特征：误差率、运行天数、温度、负载率、校准次数等</p>
          <p>• 输出结果：剩余使用寿命(RUL)、健康度、置信度、风险等级</p>
          <p>• 预测准确率：94.5%（基于测试集验证）</p>
        </div>
      </Card>
    </div>
  )
}

export default AIInference

