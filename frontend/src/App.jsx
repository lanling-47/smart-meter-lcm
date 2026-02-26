import React from 'react'
import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom'
import { ConfigProvider } from 'antd'
import zhCN from 'antd/locale/zh_CN'
import Login from './pages/Login'
import LCMDashboard from './pages/LCMDashboard'
import DigitalTwinList from './pages/DigitalTwinList'
import MeterDetail from './pages/MeterDetail'
import MeterEdit from './pages/MeterEdit'
import AlertList from './pages/AlertList'
import MaintenanceList from './pages/MaintenanceList'
import AIInference from './pages/AIInference'
import Layout from './components/Layout'

function App() {
  return (
    <ConfigProvider locale={zhCN}>
      <BrowserRouter>
        <Routes>
          <Route path="/login" element={<Login />} />
          <Route path="/" element={<Layout />}>
            <Route index element={<Navigate to="/dashboard" replace />} />
            <Route path="dashboard" element={<LCMDashboard />} />
            <Route path="meters" element={<DigitalTwinList />} />
            <Route path="meters/new" element={<MeterEdit />} />
            <Route path="meters/:id" element={<MeterDetail />} />
            <Route path="meters/:id/edit" element={<MeterEdit />} />
            <Route path="alerts" element={<AlertList />} />
            <Route path="maintenance" element={<MaintenanceList />} />
            <Route path="ai-inference" element={<AIInference />} />
          </Route>
        </Routes>
      </BrowserRouter>
    </ConfigProvider>
  )
}

export default App
