import React, { useState, useEffect, useRef } from 'react'
import { API_URL } from './config'
import { Search, ChevronDown, ChevronUp, Database, Activity, User, Info, AlertTriangle, LayoutList, Columns } from 'lucide-react'
import Prism from 'prismjs'
import 'prismjs/themes/prism-tomorrow.css'
import 'prismjs/components/prism-sql'
import './App.css'

interface QueryResponse {
  question: string
  retrieved_tables?: string[]
  generated_sql?: string
  columns?: string[]
  rows?: any[]
  error?: string | null
}

function App() {
  const [query, setQuery] = useState('')
  const [isLoading, setIsLoading] = useState(false)
  const [result, setResult] = useState<QueryResponse | null>(null)
  const [showSql, setShowSql] = useState(false)
  const [viewMode, setViewMode] = useState<'default' | 'split'>('default')

  useEffect(() => {
    if (showSql && result?.generated_sql) {
      Prism.highlightAll()
    }
  }, [showSql, result])

  const handleSearch = async () => {
    if (!query.trim()) return

    setIsLoading(true)
    setResult(null)
    setShowSql(false)

    try {
      const response = await fetch(`${API_URL}/api/chat`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ question: query }),
      })
      
      const data = await response.json()
      setResult(data)
    } catch (error) {
      console.error("Fetch error:", error)
      setResult({
        question: query,
        error: "Không thể kết nối đến máy chủ. Vui lòng kiểm tra lại kết nối mạng."
      })
    } finally {
      setIsLoading(false)
    }
  }

  const handleKeyDown = (e: React.KeyboardEvent) => {
    if (e.key === 'Enter') {
      handleSearch()
    }
  }

  const renderStatus = () => {
    if (isLoading) {
      return (
        <div className="status-card loading">
          <Activity className="spinner" size={48} />
          <h2>Đang xử lý yêu cầu...</h2>
          <p>Đang phân tích ngôn ngữ y khoa và đối chiếu lược đồ dữ liệu...</p>
        </div>
      )
    }

    if (!result) {
      return (
        <div className="status-card empty">
          <Info size={48} />
          <h2>Hệ thống sẵn sàng</h2>
          <p>Nhập yêu cầu vào ô tìm kiếm để tra cứu thông tin lâm sàng hoặc vận hành.</p>
        </div>
      )
    }

    if (result.error) {
      return (
        <div className="status-card error">
          <AlertTriangle size={48} />
          <h2>Từ chối thực thi</h2>
          <p>Truy vấn không hợp lệ hoặc vi phạm quy tắc an toàn dữ liệu.</p>
          <p style={{ marginTop: '8px', fontSize: '14px', opacity: 0.8 }}>
            (Chi tiết: {result.error})
          </p>
        </div>
      )
    }

    if (result.rows && result.rows.length === 0) {
      return (
        <div className="status-card empty">
          <Info size={48} />
          <h2>Không có dữ liệu</h2>
          <p>Hệ thống không tìm thấy hồ sơ bệnh án, thông tin nhân sự hoặc dữ liệu nào khớp với tiêu chí tra cứu của bạn.</p>
        </div>
      )
    }

    return null
  }

  return (
    <div className="app-container">
      <header className="header">
        <div className="header-title">
          <Database size={32} color="var(--primary)" />
          <h1>Hệ thống Tra cứu Dữ liệu Lâm sàng & Vận hành</h1>
        </div>
        <div className="header-actions">
          <div className="view-toggle">
            <button 
              className={`toggle-btn ${viewMode === 'default' ? 'active' : ''}`}
              onClick={() => setViewMode('default')}
              title="Chế độ Mặc định"
            >
              <LayoutList size={20} />
            </button>
            <button 
              className={`toggle-btn ${viewMode === 'split' ? 'active' : ''}`}
              onClick={() => setViewMode('split')}
              title="Chế độ Chia đôi"
            >
              <Columns size={20} />
            </button>
          </div>
          <div className="user-badge">
            <User size={16} />
            <span>Admin</span>
          </div>
        </div>
      </header>

      <main>
        <div className={`main-content ${viewMode}`}>
          <div className="col-left">
            <div className="search-section">
              <div className="search-box">
                <input
                  type="text"
                  className="search-input"
                  placeholder="Nhập thông tin tra cứu lâm sàng hoặc vận hành (Ví dụ: 'Danh sách bệnh nhân đăng ký khám hôm nay', 'Top 3 khoa có doanh thu cao nhất')..."
                  value={query}
                  onChange={(e) => setQuery(e.target.value)}
                  onKeyDown={handleKeyDown}
                  disabled={isLoading}
                />
                <button 
                  className="search-button"
                  onClick={handleSearch}
                  disabled={isLoading || !query.trim()}
                >
                  <Search size={20} />
                  Tra cứu
                </button>
              </div>
            </div>

            {result && !result.error && result.generated_sql && (
              <div className="sql-section">
                <div 
                  className="sql-header"
                  onClick={() => setShowSql(!showSql)}
                >
                  <div className="sql-title">
                    <Database size={16} />
                    Mã lệnh SQL đã thực thi
                  </div>
                  {showSql ? <ChevronUp size={20} /> : <ChevronDown size={20} />}
                </div>
                {showSql && (
                  <div className="sql-content">
                    <pre>
                      <code className="language-sql">
                        {result.generated_sql}
                      </code>
                    </pre>
                  </div>
                )}
              </div>
            )}
          </div>

          <div className="col-right">
            {renderStatus()}

            {result && !result.error && result.rows && result.rows.length > 0 && result.columns && (
              <div className="data-section">
                <div className="data-header">
                  <div className="data-title">Kết quả tra cứu ({result.rows.length} bản ghi)</div>
                </div>
                <div className="table-container">
                  <table>
                    <thead>
                      <tr>
                        {result.columns.map((col, idx) => (
                          <th key={idx}>{col}</th>
                        ))}
                      </tr>
                    </thead>
                    <tbody>
                      {result.rows.map((row, rowIdx) => (
                        <tr key={rowIdx}>
                          {result.columns!.map((col, colIdx) => (
                            <td key={colIdx}>
                              {row[col] !== null ? String(row[col]) : <span style={{color: '#9ca3af', fontStyle: 'italic'}}>NULL</span>}
                            </td>
                          ))}
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              </div>
            )}
          </div>
        </div>
      </main>
    </div>
  )
}

export default App
