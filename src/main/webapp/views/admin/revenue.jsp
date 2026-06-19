<%@page contentType="text/html" pageEncoding="UTF-8"%>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Báo Cáo Doanh Thu</h1>
            <p>Tổng quan 30 ngày gần đây</p>
        </div>
    </section>

    <%-- Summary Cards --%>
    <div class="summary-cards">
        <div class="summary-card revenue">
            <div class="card-icon"><i class="fa fa-dollar-sign"></i></div>
            <div class="card-content">
                <h3>Tổng Doanh Thu</h3>
                <div class="card-value">45.234.000đ</div>
            </div>
        </div>
        <div class="summary-card orders">
            <div class="card-icon"><i class="fa fa-shopping-cart"></i></div>
            <div class="card-content">
                <h3>Tổng Đơn Hàng</h3>
                <div class="card-value">234</div>
            </div>
        </div>
        <div class="summary-card average">
            <div class="card-icon"><i class="fa fa-chart-line"></i></div>
            <div class="card-content">
                <h3>Trung Bình / Đơn</h3>
                <div class="card-value">193.000đ</div>
            </div>
        </div>
    </div>

    <%-- Charts Grid --%>
    <div class="charts-grid">
        <div class="chart-box full-width">
            <div class="chart-header">
                <h3><i class="fa fa-chart-area"></i> Doanh Thu 30 Ngày</h3>
            </div>
            <div class="chart-body">
                <canvas id="revenueChart"></canvas>
            </div>
        </div>
        <div class="chart-box">
            <div class="chart-header">
                <h3><i class="fa fa-chart-bar"></i> Top 10 Sản Phẩm Bán Chạy</h3>
            </div>
            <div class="chart-body">
                <canvas id="productsChart"></canvas>
            </div>
        </div>
        <div class="chart-box">
            <div class="chart-header">
                <h3><i class="fa fa-chart-pie"></i> Phương Thức Thanh Toán</h3>
            </div>
            <div class="chart-body">
                <canvas id="paymentChart"></canvas>
            </div>
        </div>
        <div class="chart-box">
            <div class="chart-header">
                <h3><i class="fa fa-spinner"></i> Trạng Thái Đơn Hàng</h3>
            </div>
            <div class="chart-body">
                <canvas id="statusChart"></canvas>
            </div>
        </div>
        <div class="chart-box">
            <div class="chart-header">
                <h3><i class="fa fa-tags"></i> Doanh Thu Theo Danh Mục</h3>
            </div>
            <div class="chart-body">
                <canvas id="categoryChart"></canvas>
            </div>
        </div>
    </div>

    <%-- Tables Grid --%>
    <div class="tables-grid">
        <div class="table-card">
            <div class="table-card-header">
                <h3><i class="fa fa-clipboard-list"></i> Đơn Hàng Theo Trạng Thái</h3>
            </div>
            <table class="mini-table">
                <thead><tr><th>Trạng Thái</th><th>Số Lượng</th><th>Tổng Tiền</th></tr></thead>
                <tbody>
                    <tr><td><span class="badge Pending">Chờ xử lý</span></td><td>45</td><td class="price">8.700.000đ</td></tr>
                    <tr><td><span class="badge Processing">Đang xử lý</span></td><td>78</td><td class="price">15.100.000đ</td></tr>
                    <tr><td><span class="badge Delivered">Đang giao</span></td><td>56</td><td class="price">10.800.000đ</td></tr>
                    <tr><td><span class="badge Completed">Hoàn thành</span></td><td>55</td><td class="price">10.634.000đ</td></tr>
                </tbody>
            </table>
        </div>
        <div class="table-card">
            <div class="table-card-header">
                <h3><i class="fa fa-calendar-week"></i> Doanh Thu Theo Tuần</h3>
            </div>
            <table class="mini-table">
                <thead><tr><th>Tuần</th><th>Đơn Hàng</th><th>Doanh Thu</th></tr></thead>
                <tbody>
                    <tr><td>Tuần 1</td><td>52</td><td class="price">10.200.000đ</td></tr>
                    <tr><td>Tuần 2</td><td>67</td><td class="price">13.100.000đ</td></tr>
                    <tr><td>Tuần 3</td><td>58</td><td class="price">11.400.000đ</td></tr>
                    <tr><td>Tuần 4</td><td>57</td><td class="price">10.534.000đ</td></tr>
                </tbody>
            </table>
        </div>
        <div class="table-card">
            <div class="table-card-header">
                <h3><i class="fa fa-crown"></i> Top 5 Khách Hàng VIP</h3>
            </div>
            <table class="mini-table">
                <thead><tr><th>Khách Hàng</th><th>Đơn</th><th>Tổng Mua</th></tr></thead>
                <tbody>
                    <tr><td>Nguyễn Văn A</td><td>12</td><td class="price">2.400.000đ</td></tr>
                    <tr><td>Trần Thị B</td><td>10</td><td class="price">1.950.000đ</td></tr>
                    <tr><td>Lê Văn C</td><td>9</td><td class="price">1.800.000đ</td></tr>
                    <tr><td>Phạm Thị D</td><td>8</td><td class="price">1.600.000đ</td></tr>
                    <tr><td>Hoàng Văn E</td><td>7</td><td class="price">1.400.000đ</td></tr>
                </tbody>
            </table>
        </div>
        <div class="table-card">
            <div class="table-card-header">
                <h3><i class="fa fa-credit-card"></i> Phương Thức Thanh Toán</h3>
            </div>
            <table class="mini-table">
                <thead><tr><th>Phương Thức</th><th>Đơn Hàng</th><th>Doanh Thu</th></tr></thead>
                <tbody>
                    <tr><td><span class="pay-badge cod">COD</span></td><td>156 (67%)</td><td class="price">30.200.000đ</td></tr>
                    <tr><td><span class="pay-badge banking">Chuyển khoản</span></td><td>58 (25%)</td><td class="price">11.300.000đ</td></tr>
                    <tr><td><span class="pay-badge card">Thẻ</span></td><td>20 (8%)</td><td class="price">3.734.000đ</td></tr>
                </tbody>
            </table>
        </div>
        <div class="table-card">
            <div class="table-card-header">
                <h3><i class="fa fa-tags"></i> Danh Mục Bán Chạy</h3>
            </div>
            <table class="mini-table">
                <thead><tr><th>Danh Mục</th><th>Sản Phẩm</th><th>Doanh Thu</th></tr></thead>
                <tbody>
                    <tr><td>Bánh Kem</td><td>89</td><td class="price">17.800.000đ</td></tr>
                    <tr><td>Bánh Sinh Nhật</td><td>67</td><td class="price">13.400.000đ</td></tr>
                    <tr><td>Bánh Cookies</td><td>45</td><td class="price">8.900.000đ</td></tr>
                    <tr><td>Bánh Mì</td><td>33</td><td class="price">5.134.000đ</td></tr>
                </tbody>
            </table>
        </div>
        <div class="table-card">
            <div class="table-card-header">
                <h3><i class="fa fa-clock"></i> Khung Giờ Bán Hàng</h3>
            </div>
            <table class="mini-table">
                <thead><tr><th>Khung Giờ</th><th>Đơn Hàng</th><th>Doanh Thu</th></tr></thead>
                <tbody>
                    <tr><td>8h - 12h</td><td>62</td><td class="price">12.400.000đ</td></tr>
                    <tr><td>12h - 14h</td><td>45</td><td class="price">8.900.000đ</td></tr>
                    <tr><td>14h - 18h</td><td>78</td><td class="price">15.600.000đ</td></tr>
                    <tr><td>18h - 22h</td><td>49</td><td class="price">8.334.000đ</td></tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%-- Chart.js --%>
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<script>
const navyColors = ['#0D1F3C','#1B3A6B','#2E5FA3','#4A7EC0','#7A9EC0','#A8C4E0','#5B8DB8','#3A6FA0','#254E7A','#1A3A5C'];

// 1. Doanh thu 30 ngày
new Chart(document.getElementById('revenueChart'), {
    type: 'line',
    data: {
        labels: ['01/02','02/02','03/02','04/02','05/02','06/02','07/02','08/02','09/02','10/02',
                 '11/02','12/02','13/02','14/02','15/02','16/02','17/02','18/02','19/02','20/02',
                 '21/02','22/02','23/02','24/02','25/02','26/02','27/02','28/02','29/02','01/03'],
        datasets: [{
            label: 'Doanh thu (đ)',
            data: [1200000,1500000,1800000,1400000,1600000,2100000,1900000,1700000,1550000,1650000,
                   1450000,1750000,1850000,1950000,1350000,1550000,1650000,1750000,1450000,1850000,
                   1250000,1650000,1450000,1750000,1550000,1950000,1650000,1850000,1450000,1750000],
            borderColor: '#2E5FA3',
            backgroundColor: 'rgba(46,95,163,0.12)',
            borderWidth: 3, tension: 0.4, fill: true,
            pointRadius: 0, pointHoverRadius: 6, pointBackgroundColor: '#2E5FA3'
        }]
    },
    options: {
        responsive: true, maintainAspectRatio: false,
        plugins: { legend: {display:false}, tooltip: { callbacks: { label: (ctx) => new Intl.NumberFormat('vi-VN').format(ctx.raw)+'đ' } } },
        scales: { y: { beginAtZero:true, ticks: { callback: (val) => new Intl.NumberFormat('vi-VN',{notation:'compact'}).format(val)+'đ' } } }
    }
});

// 2. Top 10 sản phẩm
new Chart(document.getElementById('productsChart'), {
    type: 'bar',
    data: {
        labels: ['Bánh Kem Dâu','Bánh Sinh Nhật Socola','Bánh Cookies Bơ','Bánh Mì Gối',
                 'Bánh Bông Lan','Bánh Tart Chanh','Bánh Macaron','Bánh Tiramisu','Bánh Red Velvet','Bánh Mousse'],
        datasets: [{ label: 'Doanh thu (đ)', data: [8500000,7200000,5800000,4300000,3900000,3400000,2800000,2400000,2100000,1800000],
            backgroundColor: navyColors, borderRadius: 6 }]
    },
    options: {
        responsive: true, maintainAspectRatio: false, indexAxis: 'y',
        plugins: { legend: {display:false}, tooltip: { callbacks: { label: (ctx) => new Intl.NumberFormat('vi-VN').format(ctx.raw)+'đ' } } },
        scales: { x: { beginAtZero:true, ticks: { callback: (val) => new Intl.NumberFormat('vi-VN',{notation:'compact'}).format(val)+'đ' } } }
    }
});

// 3. Phương thức thanh toán
new Chart(document.getElementById('paymentChart'), {
    type: 'pie',
    data: {
        labels: ['COD','Chuyển khoản','Thẻ'],
        datasets: [{ data: [30200000,11300000,3734000],
            backgroundColor: ['#0D1F3C','#2E5FA3','#7A9EC0'], borderWidth: 2, borderColor: '#fff' }]
    },
    options: {
        responsive: true, maintainAspectRatio: false,
        plugins: { legend: { position:'bottom', labels: { padding:15, font:{size:12,weight:'bold'} } },
            tooltip: { callbacks: { label: (ctx) => ctx.label+': '+new Intl.NumberFormat('vi-VN').format(ctx.raw)+'đ' } } }
    }
});

// 4. Trạng thái đơn hàng
new Chart(document.getElementById('statusChart'), {
    type: 'doughnut',
    data: {
        labels: ['Chờ xử lý','Đang xử lý','Đang giao','Hoàn thành'],
        datasets: [{ data: [45,78,56,55],
            backgroundColor: ['#DCE8F5','#A8C4E0','#2E5FA3','#0D1F3C'], borderWidth: 2, borderColor: '#fff' }]
    },
    options: {
        responsive: true, maintainAspectRatio: false,
        plugins: { legend: { position:'bottom', labels: { padding:15, font:{size:12,weight:'bold'} } },
            tooltip: { callbacks: { label: (ctx) => ctx.label+': '+ctx.raw+' đơn' } } }
    }
});

// 5. Doanh thu theo danh mục
new Chart(document.getElementById('categoryChart'), {
    type: 'bar',
    data: {
        labels: ['Bánh Kem','Bánh Sinh Nhật','Bánh Cookies','Bánh Mì','Bánh Bông Lan','Bánh Tart'],
        datasets: [{ label: 'Doanh thu', data: [17800000,13400000,8900000,5134000,3200000,2100000],
            backgroundColor: '#2E5FA3', borderRadius: 6 }]
    },
    options: {
        responsive: true, maintainAspectRatio: false,
        plugins: { legend: {display:false}, tooltip: { callbacks: { label: (ctx) => new Intl.NumberFormat('vi-VN').format(ctx.raw)+'đ' } } },
        scales: { y: { beginAtZero:true, ticks: { callback: (val) => new Intl.NumberFormat('vi-VN',{notation:'compact'}).format(val)+'đ' } } }
    }
});
</script>
