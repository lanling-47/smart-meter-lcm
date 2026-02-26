import React, { useEffect, useState } from 'react'
import { Table, Button, Space, Tag, Input } from 'antd'
import { PlusOutlined, SearchOutlined } from '@ant-design/icons'
import axios from '../services/axios'

const MeterList = () => {
  const [meters, setMeters] = useState([])
  const [loading, setLoading] = useState(false)

  useEffect(() => {
    fetchMeters()
  }, [])

  const fetchMeters = async () => {
    setLoading(true)
    try {
      const response = await axios.get('/api/v1/meters')
      setMeters(response.data.data || [])
    } catch (error) {
      console.error('Failed to fetch meters:', error)
    } finally {
      setLoading(false)
    }
  }

  const columns = [
    {
      title: '电表编号',
      dataIndex: 'meter_id',
      key: 'meter_id',
    },
    {
      title: '制造商',
      dataIndex: 'manufacturer',
      key: 'manufacturer',
    },
    {
      title: '型号',
      dataIndex: 'model',
      key: 'model',
    },
    {
      title: '序列号',
      dataIndex: 'serial_number',
      key: 'serial_number',
    },
    {
      title: '安装位置',
      dataIndex: 'location',
      key: 'location',
    },
    {
      title: '状态',
      dataIndex: 'status',
      key: 'status',
      render: (status) => {
        const colorMap = {
          active: 'green',
          maintenance: 'orange',
          faulty: 'red',
          inactive: 'gray'
        }
        const textMap = {
          active: '正常',
          maintenance: '维护中',
          faulty: '故障',
          inactive: '离线'
        }
        return <Tag color={colorMap[status]}>{textMap[status] || status}</Tag>
      }
    },
    {
      title: '固件版本',
      dataIndex: 'firmware_version',
      key: 'firmware_version',
    },
    {
      title: '操作',
      key: 'action',
      render: (_, record) => (
        <Space size="middle">
          <Button type="link" size="small">查看</Button>
          <Button type="link" size="small">编辑</Button>
          <Button type="link" size="small" danger>删除</Button>
        </Space>
      ),
    },
  ]

  return (
    <div>
      <div style={{ marginBottom: 16, display: 'flex', justifyContent: 'space-between' }}>
        <Space>
          <Input
            placeholder="搜索电表编号或位置"
            prefix={<SearchOutlined />}
            style={{ width: 300 }}
          />
          <Button>搜索</Button>
        </Space>
        <Button type="primary" icon={<PlusOutlined />}>
          添加电表
        </Button>
      </div>
      <Table
        columns={columns}
        dataSource={meters}
        loading={loading}
        rowKey="id"
        pagination={{ pageSize: 10 }}
      />
    </div>
  )
}

export default MeterList

