import React, { useEffect, useState } from 'react'
import { Table, Button, Space, Tag, Input, Select, Card, Progress, Tooltip, message } from 'antd'
import { SearchOutlined, EyeOutlined, WarningOutlined, PlusOutlined, EditOutlined, DeleteOutlined } from '@ant-design/icons'
import { useNavigate } from 'react-router-dom'
import axios from '../services/axios'

const { Option } = Select

const DigitalTwinList = () => {
  const navigate = useNavigate()
  const [meters, setMeters] = useState([])
  const [loading, setLoading] = useState(false)
  const [pagination, setPagination] = useState({
    current: 1,
    pageSize: 20,
    total: 0
  })
  const [filters, setFilters] = useState({
    status: '',
    search: ''
  })

  useEffect(() => {
    fetchMeters()
  }, [pagination.current, pagination.pageSize, filters])

  const fetchMeters = async () => {
    setLoading(true)
    try {
      const params = {
        page: pagination.current,
        pageSize: pagination.pageSize,
        status: filters.status
      }
      
      const response = await axios.get('/api/v1/meters', { params })
      setMeters(response.data.data || [])
      setPagination(prev => ({
        ...prev,
        total: response.data.total
      }))
    } catch (error) {
      console.error('Failed to fetch meters:', error)
    } finally {
      setLoading(false)
    }
  }

  const getStatusColor = (status) => {
    const colors = {
      active: 'green',
      warning: 'orange',
      critical: 'red',
      retired: 'gray'
    }
    return colors[status] || 'default'
  }

  const getStatusText = (status) => {
    const texts = {
      active: '正常运行',
      warning: '需要关注',
      critical: '严重退化',
      retired: '已退役'
    }
    return texts[status] || status
  }

  const handleDelete = async (id) => {
    if (window.confirm('确定要删除这个电表吗？此操作不可恢复！')) {
      try {
        await axios.delete(`/api/v1/meters/${id}`)
        message.success('删除成功')
        fetchMeters()
      } catch (error) {
        message.error('删除失败')
        console.error('Failed to delete meter:', error)
      }
    }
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
      title: '制造商',
      dataIndex: 'manufacturer',
      key: 'manufacturer',
      width: 120,
    },
    {
      title: '型号',
      dataIndex: 'model',
      key: 'model',
      width: 120,
    },
    {
      title: '安装位置',
      dataIndex: 'location',
      key: 'location',
      ellipsis: true,
      width: 200,
    },
    {
      title: '健康度',
      dataIndex: 'healthScore',
      key: 'healthScore',
      width: 150,
      sorter: (a, b) => a.healthScore - b.healthScore,
      render: (score) => (
        <Tooltip title={`健康度: ${score.toFixed(1)}%`}>
          <Progress 
            percent={score} 
            size="small"
            status={score < 50 ? 'exception' : score < 70 ? 'normal' : 'success'}
            format={percent => `${percent.toFixed(0)}%`}
          />
        </Tooltip>
      ),
    },
    {
      title: '预测RUL',
      dataIndex: 'predictedRul',
      key: 'predictedRul',
      width: 120,
      sorter: (a, b) => a.predictedRul - b.predictedRul,
      render: (rul) => {
        let color = 'green'
        let icon = null
        if (rul < 90) {
          color = 'red'
          icon = <WarningOutlined />
        } else if (rul < 180) {
          color = 'orange'
          icon = <WarningOutlined />
        }
        return (
          <Tag color={color} icon={icon}>
            {rul} 天
          </Tag>
        )
      },
    },
    {
      title: '当前误差',
      dataIndex: 'currentError',
      key: 'currentError',
      width: 120,
      render: (error) => {
        const errorPercent = (error * 100).toFixed(3)
        const isExceed = error > 0.02
        return (
          <span style={{ 
            color: isExceed ? '#ff4d4f' : '#52c41a',
            fontWeight: isExceed ? 'bold' : 'normal'
          }}>
            {errorPercent}%
            {isExceed && <WarningOutlined style={{ marginLeft: 4 }} />}
          </span>
        )
      },
    },
    {
      title: '预计失效日期',
      dataIndex: 'predictedFailureDate',
      key: 'predictedFailureDate',
      width: 130,
    },
    {
      title: '状态',
      dataIndex: 'status',
      key: 'status',
      width: 100,
      render: (status) => (
        <Tag color={getStatusColor(status)}>
          {getStatusText(status)}
        </Tag>
      ),
    },
    {
      title: '操作',
      key: 'action',
      fixed: 'right',
      width: 180,
      render: (_, record) => (
        <Space size="small">
          <Button 
            type="link" 
            size="small" 
            icon={<EyeOutlined />}
            onClick={() => navigate(`/meters/${record.id}`)}
          >
            详情
          </Button>
          <Button 
            type="link" 
            size="small" 
            icon={<EditOutlined />}
            onClick={() => navigate(`/meters/${record.id}/edit`)}
          >
            编辑
          </Button>
          <Button 
            type="link" 
            size="small" 
            danger
            icon={<DeleteOutlined />}
            onClick={() => handleDelete(record.id)}
          >
            删除
          </Button>
        </Space>
      ),
    },
  ]

  const handleTableChange = (newPagination) => {
    setPagination(newPagination)
  }

  return (
    <div>
      <Card style={{ marginBottom: 16 }}>
        <Space size="middle" style={{ width: '100%', justifyContent: 'space-between' }}>
          <Space size="middle">
            <Input
              placeholder="搜索电表编号或位置"
              prefix={<SearchOutlined />}
              style={{ width: 300 }}
              value={filters.search}
              onChange={(e) => setFilters({ ...filters, search: e.target.value })}
              onPressEnter={fetchMeters}
            />
            <Select
              placeholder="选择状态"
              style={{ width: 150 }}
              value={filters.status}
              onChange={(value) => setFilters({ ...filters, status: value })}
              allowClear
            >
              <Option value="">全部</Option>
              <Option value="active">正常运行</Option>
              <Option value="warning">需要关注</Option>
              <Option value="critical">严重退化</Option>
              <Option value="retired">已退役</Option>
            </Select>
            <Button type="primary" onClick={fetchMeters}>
              搜索
            </Button>
          </Space>
          <Button type="primary" icon={<PlusOutlined />} onClick={() => navigate('/meters/new')}>
            新增电表
          </Button>
        </Space>
      </Card>

      <Card>
        <Table
          columns={columns}
          dataSource={meters}
          loading={loading}
          rowKey="id"
          pagination={pagination}
          onChange={handleTableChange}
          scroll={{ x: 1500 }}
        />
      </Card>
    </div>
  )
}

export default DigitalTwinList


