# ☕ OdooCafe POS - Modern Restaurant Point of Sale System

> **A full-featured, real-time Point of Sale system built for modern cafes and restaurants**

![React](https://img.shields.io/badge/React-18.x-61DAFB?logo=react)
![TypeScript](https://img.shields.io/badge/TypeScript-5.x-3178C6?logo=typescript)
![Supabase](https://img.shields.io/badge/Supabase-PostgreSQL-3ECF8E?logo=supabase)
![Vite](https://img.shields.io/badge/Vite-5.x-646CFF?logo=vite)

---

## 🏆 Team

| Name | Contributions |
|------|---------------|
| **Tanay Vakharia** | Full-stack development - from database architecture design to frontend implementation, real-time features, and payment integrations |
| **Zeel Patel** | Full-stack development - from database schema design to UI/UX implementation, QR code systems, and kitchen display features |

*Both team members collaborated on the entire codebase, sharing responsibilities across database architecture, backend logic, frontend React components, real-time subscriptions, and deployment.*

---

## ✨ Key Features

### 🍽️ **Table Management**
- Interactive floor plan with drag-and-drop table positioning
- Real-time table status (Available / Occupied / Reserved)
- Multi-floor support for large restaurants
- Visual table layout editor

### 🛒 **Order Processing**
- Fast product selection with category filtering
- Quantity adjustments with numpad interface
- Kitchen notes for special requests
- Price adjustments and discounts on-the-fly
- Real-time cart synchronization

### 👨‍🍳 **Kitchen Display System (KDS)**
- Real-time order tickets pushed instantly
- Item-level status updates (Pending → Preparing → Done)
- Order completion workflow
- Audio/visual notifications for new orders

### 📱 **Self-Ordering via QR Code**
- Generate unique QR codes for each table
- Customers scan and order from their phones
- Orders go directly to kitchen
- Order history tracking per session

### 💳 **Payment Processing**
- **UPI QR Code Payment** - Dynamic QR with amount
- Cash payment tracking
- Digital payment support
- Invoice email generation
- Customer display integration

### 📊 **Customer Display**
- Real-time cart mirroring
- Shows items as they're added
- UPI QR code display for payments
- Thank you screen after payment

### 🔐 **Session Management**
- Opening/closing cash drawer balances
- Shift-based order tracking
- Session sales summary
- Multi-staff support with roles

### 📈 **Reports & Analytics**
- Daily/weekly/monthly sales charts
- Best-selling products
- Session-wise breakdown
- Exportable reports

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| **Frontend** | React 18, TypeScript, Vite |
| **UI Components** | shadcn/ui, Tailwind CSS |
| **State Management** | React Context API |
| **Backend & Database** | Supabase (PostgreSQL) |
| **Authentication** | Supabase Auth |
| **Real-time** | Supabase Realtime (WebSockets) |
| **QR Generation** | goQR.me API |
| **Email Service** | Mailtrap (configurable) |

---

## 📦 Installation

### Prerequisites
- Node.js 18+ 
- npm or yarn
- Supabase account (free tier works)

### Steps

```bash
# 1. Clone the repository
git clone https://github.com/your-repo/odoocafe-pos.git
cd odoocafe-pos

# 2. Install dependencies
npm install

# 3. Configure environment variables
cp .env.example .env.local
# Edit .env.local with your Supabase credentials

# 4. Start development server
npm run dev

# 5. Open in browser
# http://localhost:8080
```

### Environment Variables

```env
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_PUBLISHABLE_KEY=your_supabase_anon_key

# Optional - for email invoices
VITE_MAILTRAP_API_TOKEN=your_mailtrap_token
VITE_MAILTRAP_SENDER_EMAIL=hello@yourdomain.com
```

---

## 🗄️ Database Schema

```mermaid
erDiagram
    users ||--o{ orders : creates
    users ||--o{ pos_sessions : manages
    
    floors ||--|{ tables : contains
    tables ||--o{ orders : has
    tables ||--o{ self_order_tokens : generates
    
    categories ||--|{ products : contains
    products ||--o{ product_variants : has
    products ||--o{ order_items : included_in
    
    pos_sessions ||--|{ orders : tracks
    orders ||--|{ order_items : contains
    orders ||--o{ payments : receives
    
    payment_methods ||--o{ payments : processes
    customers ||--o{ orders : places
```

### Key Tables
| Table | Purpose |
|-------|---------|
| `users` | Staff accounts with roles (admin/staff/kitchen) |
| `floors` | Restaurant floor definitions |
| `tables` | Physical tables with positions |
| `categories` | Product categories |
| `products` | Menu items with pricing |
| `pos_sessions` | Work shifts with cash tracking |
| `orders` | Customer orders |
| `order_items` | Line items with kitchen notes |
| `payments` | Payment records |
| `payment_methods` | Payment types (Cash/UPI/Digital) |
| `self_order_tokens` | QR code tokens for tables |
| `customers` | Customer database |

---

## 🚀 Usage Guide

### Starting a Shift
1. Login with staff credentials
2. Click "Open Session" on Floor View
3. Enter opening cash balance
4. Start taking orders!

### Taking an Order
1. Click on a table (turns occupied)
2. Select products from the menu
3. Adjust quantities, add notes
4. Click "Send" to push to kitchen
5. Process payment when ready

### Kitchen Workflow
1. Open `/kitchen` on a separate screen
2. Orders appear as tickets in real-time
3. Click items to mark as preparing/done
4. Complete order when all items ready

### Self-Ordering Setup
1. Go to Dashboard → Self-Order Tokens
2. Generate QR for each table
3. Print and place on tables
4. Customers scan → order → kitchen receives

### Payment with UPI QR
1. Click "Payment" on order
2. Select UPI QR method
3. QR code appears with amount
4. Customer scans with any UPI app
5. Staff confirms after payment received

---

## ⚙️ Configuration

### Changing UPI ID
1. Go to **Dashboard → Settings → Payment Methods**
2. Edit "UPI QR" payment method
3. Enter your merchant UPI ID
4. Save changes

The QR code will automatically use your UPI ID for all payments.

### Adding Products
1. Dashboard → Settings → Products tab
2. Click "Add Product"
3. Fill name, price, category, tax rate
4. Toggle "Send to Kitchen" if applicable
5. Save

### Managing Floors & Tables
1. Dashboard → Settings → Floor Plan tab
2. Add/edit floors
3. Drag tables to position
4. Set table numbers and seats
5. Save layout

---

## 📱 Routes

| Route | Purpose |
|-------|---------|
| `/` | Dashboard with analytics |
| `/auth` | Login/Register |
| `/floor-view` | Main POS view with tables |
| `/order/:tableId` | Order screen for a table |
| `/kitchen` | Kitchen display |
| `/customer-display` | Customer-facing screen |
| `/payment/:orderId` | Payment processing |
| `/s/:token` | Self-order page (customer) |
| `/reports` | Sales reports |

---

## 🔒 Security

- **Row Level Security (RLS)** enabled on all Supabase tables
- **Role-based access** (Admin / Staff / Kitchen)
- **Session-based authentication** with Supabase Auth
- **Secure password hashing** via Supabase

---

## 🎯 Future Roadmap

- [ ] Inventory management
- [ ] Multi-outlet support
- [ ] Loyalty points system
- [ ] Online delivery integration
- [ ] Receipt printing
- [ ] Offline mode with sync

---

## 📄 License

MIT License - feel free to use for your own projects!

---

## 🙏 Acknowledgments

- [shadcn/ui](https://ui.shadcn.com/) for beautiful components
- [Supabase](https://supabase.com/) for the backend infrastructure
- [Lucide Icons](https://lucide.dev/) for the icon set
- [goQR.me](https://goqr.me/api/) for QR code generation

---

<div align="center">

**Built with ❤️ by Tanay Vakharia & Zeel Patel**

*Hackathon 2026*

</div>
