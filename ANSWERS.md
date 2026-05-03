# Bai 1

## Giai thich loi Data Binding

- `RestaurantProfile` co property `name`, nhung form cu lai gui `restaurantName`. Spring MVC bind theo ten `name` cua input trung voi property trong POJO, nen `profile.name` khong nhan duoc gia tri va bi `null`.
- Checkbox `active` la kieu `boolean`, nhung HTML cu lai gui `value="MO_CUA"`. Khi tick, request mang len mot chuoi khong phai `true/false`; khi khong tick thi trinh duyet khong gui tham so nay. Vi vay backend rat de bind sai logic hoac sinh loi convert.

## HTML thuan da sua

```html
<form action="/restaurant/update-profile" method="post">
    <label for="name">Ten cua hang</label>
    <input type="text" id="name" name="name" />

    <label for="phone">So dien thoai</label>
    <input type="text" id="phone" name="phone" />

    <label for="active">Dang mo cua</label>
    <input type="checkbox" id="active" name="active" />

    <button type="submit">Luu thong tin</button>
</form>
```

## Thymeleaf bonus

```html
<form th:action="@{/restaurant/update-profile}" th:object="${restaurantProfile}" method="post">
    <input type="text" th:field="*{name}">
    <input type="text" th:field="*{phone}">
    <input type="checkbox" th:field="*{active}">
</form>
```
