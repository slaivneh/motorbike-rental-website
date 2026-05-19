<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Đặt xe"/></jsp:include>

<div style="max-width:760px;margin:0 auto;padding:2rem">
    <div class="page-header">
        <div>
            <h2>Đặt xe</h2>
            <div class="breadcrumb">
                <a href="${pageContext.request.contextPath}/motorbikes">Xe cho thuê</a> › Đặt xe
            </div>
        </div>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-danger"><i class="fa fa-circle-exclamation"></i> ${error}</div>
    </c:if>

    <%-- Bike Summary --%>
    <div class="card mb-3">
        <div class="card-header">Thông tin xe</div>
        <div class="card-body" style="display:flex;gap:1.5rem;align-items:center">
            <div style="width:100px;height:80px;background:linear-gradient(135deg,#1A1A2E,#16213E);
                        border-radius:10px;display:flex;align-items:center;justify-content:center;
                        color:rgba(255,255,255,.2);font-size:2.5rem;flex-shrink:0;overflow:hidden">
                <c:choose>
                    <c:when test="${not empty bike.imageUrl}">
                        <img src="${bike.imageUrl}" alt="" style="width:100%;height:100%;object-fit:cover;border-radius:10px">
                    </c:when>
                    <c:otherwise><i class="fa fa-motorcycle"></i></c:otherwise>
                </c:choose>
            </div>
            <div style="flex:1">
                <h3 style="margin-bottom:.25rem">${bike.name}</h3>
                <p class="text-muted text-sm">${bike.brand} · ${bike.categoryName}
                    <c:if test="${bike.engineCc != null}"> · ${bike.engineCc}cc</c:if>
                </p>
                <div style="font-size:1.3rem;font-weight:800;color:var(--primary);margin-top:.5rem">
                    <fmt:formatNumber value="${bike.pricePerDay}" type="number" groupingUsed="true"/>₫
                    <span style="font-size:.8rem;font-weight:400;color:var(--text-muted)">/ngày</span>
                </div>
            </div>
        </div>
    </div>

    <%-- Booking Form --%>
    <div class="card">
        <div class="card-header">Thông tin đặt xe</div>
        <div class="card-body">
            <form method="post" action="${pageContext.request.contextPath}/user/booking">
                <input type="hidden" name="motorbikeId" value="${bike.id}">
                <input type="hidden" id="pricePerDay"   value="${bike.pricePerDay}">

                <div class="grid-2">
                    <div class="form-group">
                        <label class="form-label">Ngày nhận xe <span style="color:var(--danger)">*</span></label>
                        <input type="date" id="startDate" name="startDate" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Ngày trả xe <span style="color:var(--danger)">*</span></label>
                        <input type="date" id="endDate" name="endDate" class="form-control" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label">Địa chỉ nhận xe</label>
                    <input type="text" name="pickupAddress" class="form-control"
                           placeholder="Nhập địa chỉ nhận xe hoặc để tại cửa hàng">
                </div>

                <%-- ===== INSURANCE SECTION ===== --%>
                <div class="form-group">
                    <label class="form-label">
                        <i class="fa fa-shield-halved" style="color:var(--primary)"></i>
                        Gói bảo hiểm
                        <span style="font-size:.78rem;color:var(--text-muted);font-weight:400">(không bắt buộc)</span>
                    </label>

                    <%-- No insurance option --%>
                    <label style="display:flex;align-items:flex-start;gap:.75rem;padding:1rem;
                                  border:1.5px solid var(--border);border-radius:10px;
                                  cursor:pointer;margin-bottom:.6rem;transition:border-color .2s"
                           id="ins-label-0" class="ins-option-label">
                        <input type="radio" name="insuranceId" value="" checked
                               onchange="calcTotal()" style="margin-top:3px;accent-color:var(--primary)">
                        <div>
                            <div style="font-weight:600;font-size:.9rem">Không cần bảo hiểm</div>
                            <div style="font-size:.78rem;color:var(--text-muted)">Tự chịu trách nhiệm khi xảy ra sự cố</div>
                        </div>
                        <div style="margin-left:auto;font-weight:700;color:var(--text-muted);white-space:nowrap">
                            0₫/ngày
                        </div>
                    </label>

                    <%-- Insurance packages from DB --%>
                    <c:forEach var="ins" items="${insurancePackages}">
                        <label style="display:flex;align-items:flex-start;gap:.75rem;padding:1rem;
                                      border:1.5px solid var(--border);border-radius:10px;
                                      cursor:pointer;margin-bottom:.6rem;transition:border-color .2s"
                               id="ins-label-${ins.id}" class="ins-option-label">
                            <input type="radio" name="insuranceId" value="${ins.id}"
                                   data-price="${ins.pricePerDay}"
                                   onchange="calcTotal()" style="margin-top:3px;accent-color:var(--primary)">
                            <div style="flex:1">
                                <div style="font-weight:600;font-size:.9rem;margin-bottom:3px">
                                    <i class="fa fa-shield-halved" style="color:var(--primary);margin-right:4px"></i>
                                    ${ins.name}
                                </div>
                                <div style="font-size:.78rem;color:var(--text-muted);margin-bottom:.4rem">
                                    ${ins.description}
                                </div>
                                <%-- Coverage details (pipe-separated) --%>
                                <c:if test="${not empty ins.coverageDetails}">
                                    <div style="display:flex;flex-wrap:wrap;gap:4px">
                                        <c:forTokens items="${ins.coverageDetails}" delims="|" var="item">
                                            <span style="font-size:.72rem;background:var(--surface);
                                                         border:1px solid var(--border);border-radius:50px;
                                                         padding:2px 8px;color:var(--text-secondary)">
                                                ✓ ${item}
                                            </span>
                                        </c:forTokens>
                                    </div>
                                </c:if>
                            </div>
                            <div style="margin-left:.5rem;font-weight:800;color:var(--primary);white-space:nowrap;font-size:.95rem">
                                +<fmt:formatNumber value="${ins.pricePerDay}" type="number" groupingUsed="true"/>₫/ngày
                            </div>
                        </label>
                    </c:forEach>
                </div>
                <%-- ===== END INSURANCE ===== --%>

                <div class="form-group">
                    <label class="form-label">Ghi chú</label>
                    <textarea name="notes" class="form-control" rows="3"
                              placeholder="Yêu cầu đặc biệt, giờ nhận xe..."></textarea>
                </div>

                <%-- Price Summary --%>
                <div style="background:var(--surface);border-radius:12px;padding:1.25rem;margin-bottom:1.5rem">
                    <div style="display:flex;justify-content:space-between;margin-bottom:.5rem">
                        <span class="text-muted">Số ngày thuê</span>
                        <strong id="rentalDays">—</strong>
                    </div>
                    <div style="display:flex;justify-content:space-between;margin-bottom:.5rem">
                        <span class="text-muted">Giá thuê xe</span>
                        <strong>
                            <fmt:formatNumber value="${bike.pricePerDay}" type="number" groupingUsed="true"/>₫/ngày
                        </strong>
                    </div>
                    <%-- Insurance cost row (hidden when no insurance) --%>
                    <div id="insRow" style="display:flex;justify-content:space-between;margin-bottom:.5rem;display:none">
                        <span class="text-muted">Phí bảo hiểm</span>
                        <strong id="insCostDisplay" style="color:var(--primary)">0₫</strong>
                    </div>
                    <hr style="border:1px dashed var(--border);margin:.75rem 0">
                    <div style="display:flex;justify-content:space-between">
                        <span style="font-weight:700">Tổng tiền</span>
                        <span style="font-size:1.3rem;font-weight:800;color:var(--primary)"
                              id="totalPrice">—</span>
                    </div>
                </div>

                <div style="display:flex;gap:1rem">
                    <a href="${pageContext.request.contextPath}/motorbikes/detail?id=${bike.id}"
                       class="btn btn-secondary" style="flex:1;justify-content:center">
                        <i class="fa fa-arrow-left"></i> Quay lại
                    </a>
                    <button type="submit" class="btn btn-primary" style="flex:2;justify-content:center">
                        <i class="fa fa-calendar-check"></i> Xác nhận đặt xe
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
const pricePerDay = parseFloat(document.getElementById('pricePerDay').value) || 0;

// Highlight selected insurance card
document.querySelectorAll('input[name="insuranceId"]').forEach(radio => {
    radio.addEventListener('change', function() {
        document.querySelectorAll('.ins-option-label').forEach(l => {
            l.style.borderColor = 'var(--border)';
            l.style.background  = '';
        });
        const lbl = this.closest('.ins-option-label');
        if (lbl) {
            lbl.style.borderColor = 'var(--primary)';
            lbl.style.background  = 'var(--surface)';
        }
        calcTotal();
    });
});

function getInsPrice() {
    const checked = document.querySelector('input[name="insuranceId"]:checked');
    return checked && checked.dataset.price ? parseFloat(checked.dataset.price) : 0;
}

function calcTotal() {
    const s = document.getElementById('startDate').value;
    const e = document.getElementById('endDate').value;
    if (!s || !e) return;
    const days = Math.max(1, Math.round((new Date(e) - new Date(s)) / 86400000));
    const insPrice = getInsPrice();
    const total = pricePerDay * days + insPrice * days;

    document.getElementById('rentalDays').textContent = days + ' ngày';

    const insRow = document.getElementById('insRow');
    const insCostDisplay = document.getElementById('insCostDisplay');
    if (insPrice > 0) {
        insRow.style.display = 'flex';
        insCostDisplay.textContent = new Intl.NumberFormat('vi-VN').format(insPrice * days) + '₫';
    } else {
        insRow.style.display = 'none';
    }

    document.getElementById('totalPrice').textContent =
        new Intl.NumberFormat('vi-VN').format(total) + '₫';
}

// Set default dates
const t1 = new Date(); t1.setDate(t1.getDate() + 1);
const t2 = new Date(); t2.setDate(t2.getDate() + 3);
document.getElementById('startDate').min =
document.getElementById('endDate').min   = new Date().toISOString().split('T')[0];
document.getElementById('startDate').value = t1.toISOString().split('T')[0];
document.getElementById('endDate').value   = t2.toISOString().split('T')[0];
calcTotal();

document.getElementById('startDate').addEventListener('change', calcTotal);
document.getElementById('endDate').addEventListener('change',   calcTotal);
</script>

<jsp:include page="../common/footer.jsp"/>
