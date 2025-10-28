import express from "express";
import crypto from "crypto";
import moment from "moment";
import querystring from "qs";
import cors from "cors";

const app = express();
app.use(cors());
app.use(express.json());

const vnp_TmnCode = "YOUR_VNPAY_TMNCODE"; // Mã website VNPAY của bạn
const vnp_HashSecret = "YOUR_VNPAY_HASH_SECRET"; // Chuỗi bí mật
const vnp_Url = "https://sandbox.vnpayment.vn/paymentv2/vpcpay.html";
const vnp_ReturnUrl = "http://localhost:3000/vnpay_return"; // Link trả về sau khi thanh toán

app.post("/create_payment", (req, res) => {
  let { amount, orderId, orderInfo } = req.body;

  const date = new Date();
  const createDate = moment(date).format("YYYYMMDDHHmmss");
  const ipAddr = req.headers["x-forwarded-for"] || req.socket.remoteAddress;

  const vnp_Params = {
    vnp_Version: "2.1.0",
    vnp_Command: "pay",
    vnp_TmnCode,
    vnp_Locale: "vn",
    vnp_CurrCode: "VND",
    vnp_TxnRef: orderId,
    vnp_OrderInfo: orderInfo,
    vnp_OrderType: "other",
    vnp_Amount: amount * 100,
    vnp_ReturnUrl,
    vnp_IpAddr: ipAddr,
    vnp_CreateDate: createDate,
  };

  const sorted = sortObject(vnp_Params);

  const signData = querystring.stringify(sorted, { encode: false });
  const hmac = crypto.createHmac("sha512", vnp_HashSecret);
  const signed = hmac.update(Buffer.from(signData, "utf-8")).digest("hex");
  sorted["vnp_SecureHash"] = signed;

  const paymentUrl = `${vnp_Url}?${querystring.stringify(sorted, { encode: true })}`;
  res.json({ paymentUrl });
});

function sortObject(obj) {
  const sorted = {};
  const keys = Object.keys(obj).sort();
  for (const key of keys) {
    sorted[key] = obj[key];
  }
  return sorted;
}

const PORT = 3000;
app.listen(PORT, () => console.log(`Server chạy tại http://localhost:${PORT}`));
