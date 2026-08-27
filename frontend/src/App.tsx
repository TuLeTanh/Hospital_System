import { useState, useEffect } from 'react'
import { API_URL } from './config'
import { Search, ChevronDown, ChevronUp, Database, Activity, User, Info, AlertTriangle, LayoutList, Columns, BookOpen, TableProperties, X } from 'lucide-react'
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


const SAMPLE_QUESTIONS = [
  { label: "Phép chia quan hệ", question: "Bác sĩ nào khám tất cả các khoa trong bệnh viện?" },
  { label: "LEFT JOIN + NULL", question: "Bệnh nhân nào chưa từng được kê đơn thuốc?" },
  { label: "Multi-join", question: "Liệt kê tên bệnh nhân, tên bác sĩ khám, và tên khoa cho mỗi lịch hẹn" },
  { label: "Self-join", question: "Hai bác sĩ nào cùng thuộc một khoa?" },
  { label: "HAVING", question: "Khoa nào có nhiều hơn 3 bác sĩ?" },
  { label: "Correlated subquery", question: "Bệnh nhân nào có hóa đơn cao hơn mức trung bình?" },
  { label: "Set difference", question: "Bác sĩ nào chưa từng làm trưởng khoa?" },
  { label: "Nested MAX/MIN", question: "Phòng nào có giá thuê cao nhất trong từng loại phòng?" },
  { label: "UNION", question: "Liệt kê tất cả người có trong hệ thống là bác sĩ hoặc y tá" },
  { label: "CASE WHEN", question: "Phân loại bệnh nhân theo độ tuổi: trẻ em, người lớn, người cao tuổi" },
  { label: "Doanh thu theo khoa", question: "Top 3 khoa có doanh thu cao nhất" },
];

const TABLE_NAMES = [
  'ambulance', 'ambulance_log', 'appointments', 'billing', 'blood_bank', 
  'cleaning_service', 'departments', 'doctor_department', 'doctors', 
  'medical_records', 'medical_records_medicine', 'medicine', 'nurses', 
  'patients', 'pharmacy', 'prescription', 'room_assignments', 'room_types', 
  'rooms', 'staff', 'workers'
];

function App() {
  const [query, setQuery] = useState('')
  const [isLoading, setIsLoading] = useState(false)
  const [result, setResult] = useState<QueryResponse | null>(null)
  const [showSql, setShowSql] = useState(false)
  const [viewMode, setViewMode] = useState<'default' | 'split'>('default')

  const [showQuestionsDropdown, setShowQuestionsDropdown] = useState(false)
  const [showTablesModal, setShowTablesModal] = useState(false)
  const [selectedTable, setSelectedTable] = useState<string | null>(null)
  const [tableData, setTableData] = useState<QueryResponse | null>(null)
  const [isTableLoading, setIsTableLoading] = useState(false)

  const handleTableClick = async (tableName: string) => {
    setSelectedTable(tableName)
    setIsTableLoading(true)
    setTableData(null)
    
    try {
      const response = await fetch(`${API_URL}/api/tables/${tableName}?page=1&page_size=100`)
      const data = await response.json()
      let columns: string[] = []
      if (data.rows && data.rows.length > 0) {
        columns = Object.keys(data.rows[0])
      }
      setTableData({
        question: `Dữ liệu bảng ${tableName}`,
        columns: columns,
        rows: data.rows
      })
    } catch (error) {
      console.error("Fetch error:", error)
      setTableData({
        question: `Dữ liệu bảng ${tableName}`,
        error: "Không thể lấy dữ liệu bảng."
      })
    } finally {
      setIsTableLoading(false)
    }
  }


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
          <div className="view-toggle" style={{ position: 'relative' }}>
            <button 
              className={`toggle-btn ${showQuestionsDropdown ? 'active' : ''}`}
              onClick={() => setShowQuestionsDropdown(!showQuestionsDropdown)}
              title="Câu hỏi mẫu"
            >
              <BookOpen size={20} />
            </button>
            {showQuestionsDropdown && (
              <div className="questions-dropdown">
                {SAMPLE_QUESTIONS.map((item, idx) => (
                  <div 
                    key={idx} 
                    className="question-item"
                    onClick={() => {
                      setQuery(item.question)
                      setShowQuestionsDropdown(false)
                    }}
                  >
                    <div className="question-label">{item.label}</div>
                    <div className="question-text">{item.question}</div>
                  </div>
                ))}
              </div>
            )}
            
            <button 
              className="toggle-btn"
              onClick={() => setShowTablesModal(true)}
              title="Danh sách bảng"
            >
              <TableProperties size={20} />
            </button>
          </div>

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
      {showTablesModal && (
        <div className="modal-overlay" onClick={() => setShowTablesModal(false)}>
          <div className="modal-content" onClick={e => e.stopPropagation()}>
            <div className="modal-header">
              <h2>Danh sách bảng CSDL</h2>
              <button className="close-btn" onClick={() => setShowTablesModal(false)}>
                <X size={24} />
              </button>
            </div>
            <div className="modal-body">
              <div className="table-list">
                {TABLE_NAMES.map(name => (
                  <button 
                    key={name} 
                    className={`table-name-btn ${selectedTable === name ? 'active' : ''}`}
                    onClick={() => handleTableClick(name)}
                  >
                    {name}
                  </button>
                ))}
              </div>
              
              <div className="table-preview">
                {isTableLoading ? (
                  <div className="status-card loading" style={{ padding: '20px' }}>
                    <Activity className="spinner" size={32} />
                    <p>Đang tải dữ liệu...</p>
                  </div>
                ) : tableData ? (
                  tableData.error ? (
                    <div className="status-card error" style={{ padding: '20px' }}>
                      <p>{tableData.error}</p>
                    </div>
                  ) : tableData.rows && tableData.rows.length > 0 && tableData.columns ? (
                    <div className="data-section" style={{ margin: 0, boxShadow: 'none' }}>
                      <div className="table-container" style={{ maxHeight: '400px' }}>
                        <table>
                          <thead>
                            <tr>
                              {tableData.columns.map((col, idx) => (
                                <th key={idx}>{col}</th>
                              ))}
                            </tr>
                          </thead>
                          <tbody>
                            {tableData.rows.map((row, rowIdx) => (
                              <tr key={rowIdx}>
                                {tableData.columns!.map((col, colIdx) => (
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
                  ) : (
                    <div className="status-card empty" style={{ padding: '20px' }}>
                      <p>Bảng không có dữ liệu.</p>
                    </div>
                  )
                ) : (
                  <div className="status-card empty" style={{ padding: '20px' }}>
                    <p>Chọn một bảng bên trái để xem dữ liệu (tối đa 100 dòng).</p>
                  </div>
                )}
              </div>
            </div>
          </div>
        </div>
      )}
    </div>
  )
}

export default App
