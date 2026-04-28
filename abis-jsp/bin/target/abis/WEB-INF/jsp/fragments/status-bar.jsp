<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- Flash messages displayed as toast-triggering data attributes --%>
<c:if test="${not empty successMessage}">
  <div id="flashSuccess" data-message="${successMessage}" style="display:none;"></div>
</c:if>
<c:if test="${not empty errorMessage}">
  <div id="flashError" data-message="${errorMessage}" style="display:none;"></div>
</c:if>
