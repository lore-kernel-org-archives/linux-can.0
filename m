Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003080;
	b=XfoTAgIeApX/jnvlbwwCslu9+0NHR55Hyy5syjjnmyAGvJS0JYAGO929Yf56Ec7SixdB
	 ge1kSfPwDGnLszO3btWyZj9dh1Cy6Bmg3+mA501iiBWkwlQUrmzh0mCaKFbT/mlNfkCaP
	 G0ek/dK/itt5fNwlo9Nj7b1tIuvGK2bRRHEnlGJVZCL/+rpGkBZxJUrnADLLRB7Gs5gFk
	 d0algJCdrNNV4VjHnWlMkwZypplOThtNzphF7wLc3v/OAdmX7AJ2+EF4zvYlt+D1ajOhr
	 UMZDHfGlQvnvaursJOii3Bv2vU2ph254GS8dvI25bxBtudlUfE1VSA7OsxDQXF3fpcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003080;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wNHEYSu8QiPrQULqVw3GYEXUWfKgcXgcp8SAmoy2o6M=;
	b=Oc4b5uQhJX0+4+qhRsLK5LcekZkksuUB1woRiAxNxzyaCCE7rIk25xyGXHsqFB5rIgs3
	 s/85WJhGjOGXx2toLwQ3IIO4ZW1CZNAbHtnqsqsW/Y1dxVegmDNLQ9XxsKl/qbY9lL6ci
	 DIakX975h7gSnbgYBNOIgcEj2Z/uUvLRUDKTy5U0/DN0jcC9uaHpx2yuXeGv/Xrm1eio6
	 cfPdLrrZUtBMs5CWdOdNagG8gTYRG+pWm5yTW+xWMHSJtkFCYVdWpmCjquke/LHIeD3Kv
	 ugx1Pf2NAz4m+8UWXv2XoixgwZ0cbToAZxHVBdm6f0lFZqeu1zZLLIY81SOrlzN/Lmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wzsq3pSE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED4760A262F;
	Fri, 11 Dec 2026 15:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wzsq3pSE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003080;
	b=Te2IxjUmNyyqZV5J+kRCZ7YCSvkBpGCBAFHp38/lTT/pnOpVuG/gLmfj8RgUZf8gtbD/
	 uqqWR6G/2ao3U0dLp65iBsJpmMW7ku7VN4XCCwdObZl8r2c69Kqsf1XWS0CqKUf2aIyb/
	 lHuV9w5VCJ7ZBRUsKhsevMI6cvX17Ud0UjeYDdG0vqpzhOx7c3C0t53R0kSJMoUrKkhI/
	 XaE1bUMZneLAOjr2675KBX6Fj6lU6wzueTKwdXYJQZ8bHlhoXgHK2Tm5ylsJvOVpl+f0L
	 GP2HdcBEUpDY7UXgHbPpJMPuiaPtvjOjaKYiFy1V63iqrFNRLwl5nejnLihd2fvYqFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003080;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wNHEYSu8QiPrQULqVw3GYEXUWfKgcXgcp8SAmoy2o6M=;
	b=sQT1gM8L8OXkPy/rqO/Kb6+VV6YHcnIUsnuzSBQ3IjkJsH0kyVcnNn5JoKcXQdL7YG4M
	 AHzqQD+ote1Czp+1E9qieOn5/er0c58t3KUkBXzWjQNuW9iZ24rBwt9jvyAag0qv0e6zB
	 AitOuXv6/304D1N/SxY0H9KQN9HsvBQYwIl8EQon7tie3p+oSUlr/fauWG+XVWBKnGhUg
	 3YLNW6YKqBrBdB9fo9wEuUAJKpLmf3ItfTbDzzxuTjRtMIUyz08/l0VQjc5Vk+Wx17tbK
	 +AQq0l30a3kTyWC664c3FF9/Eq4nYg3xdti9FIAXGkB5Ik69hhiJggY6wo7TOImBafQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D65621F01573;
	Fri, 11 Dec 2026 15:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003080;
	bh=wNHEYSu8QiPrQULqVw3GYEXUWfKgcXgcp8SAmoy2o6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wzsq3pSE5H+KiVFbpyImf1bz0iUo0VUAzz7AEtJin9xIzEKXMUuzjggAnHTm+Pgws
	 0qbfiBMU6of0uW+vSdy5KMTXWAFgnETt8A3Gz6Lk09Pqgn3dWxoLqEtLfZjJEnQ6G6
	 CGt1i9EyP2ycu/fb/cYl26fYZJQKlsSOfNgIHSZPy2O7ty4ED0BiI55y9yy3mDL9L3
	 CSTDgAQXlA0xi+Peh0Q35hvw2JwyFXyilSDHRZ7H88bCewtfzvxYZLTnJ8dvAR9TE3
	 ZQkexn/Giqqpkxv2mpGfBrjFdi37z/PpJEEQeV16CVt/DKr81gT24Z4VGBJkKIJj+2
	 Zcamhy7rYOL7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2AF1B4D893;
	Fri, 11 Dec 2026 15:31:16 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:51 +0100
Subject: [PATCH v10 10/15] can: peak_usb: don't read past the message in
 PCAN-USB Pro decoders
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-canfd_check_channel_idx-v10-10-dae38e6429e4@peak-system.fr>
References: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
In-Reply-To: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>, 
 Dan Carpenter <error27@gmail.com>, Lukas Magel <lukas.magel@posteo.net>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Tristan Madani <tristmd@gmail.com>, 
 Tristan Madani <tristan@talencesecurity.com>, 
 =?utf-8?q?Stefan_G=C3=BCnther?= <stefangun@pm.me>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=3322;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=TamiBdjSd/AKScG0A1BC+GvVk8bUHMkqsxL7yK5SFhE=;
 b=zk0cwr/Gcqa8HcHUWwzYknkep9rAUTmMLLYzNgHVPasQnum9KS/m+HDrQFLnGz86Z4/3D3Gm7
 EfLPOJjGI3ODX9RI0xi9l0vz10yF1BRxN3m+womEZac4AnoBTO2lOOR
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

The messages received from a PCAN-USB Pro device start with a record
count, followed by records whose size depends on their type, given by
their first byte. Both pcan_usb_pro_decode_buf() and
pcan_usb_pro_wait_rsp() trust this count:

- pcan_usb_pro_decode_buf() reads the type of the next record before
  checking that this record starts inside the URB. When the device
  claims more records than the URB holds, it reads the byte following
  the URB data, which is beyond the 1024-byte RX buffer when the URB
  fills it;
- pcan_usb_pro_wait_rsp() doesn't check the records against the
  received length at all. A truncated response is then accepted, and
  pcan_usb_pro_get_can_channel_id() returns stale bytes of its own
  request as the channel id. With the current callers, the walk only
  stays within the command buffer because its unused tail is zeroed.

Stop decoding a message at its end in both functions, and in
pcan_usb_pro_wait_rsp() also reject a record that doesn't fit in the
message.

Found by Sashiko AI review.

Fixes: d8a199355f8f ("can: usb: PEAK-System Technik PCAN-USB Pro specific part")
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
index 11b80eaf7f63..378c349f155e 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
@@ -244,9 +244,9 @@ static int pcan_usb_pro_wait_rsp(struct peak_usb_device *dev,
 	for (i = 0; !err && i < PCAN_USBPRO_RSP_SUBMIT_MAX; i++) {
 		struct pcan_usb_pro_msg rsp;
 		union pcan_usb_pro_rec *pr;
+		u8 *pc, *rsp_end;
 		u32 r, rec_cnt;
 		u16 rec_len;
-		u8 *pc;
 
 		err = usb_bulk_msg(dev->udev,
 			usb_rcvbulkpipe(dev->udev, PCAN_USBPRO_EP_CMDIN),
@@ -271,13 +271,18 @@ static int pcan_usb_pro_wait_rsp(struct peak_usb_device *dev,
 		pc = pcan_msg_init(&rsp, pum->u.rec_buffer,
 			actual_length);
 
+		rsp_end = pum->u.rec_buffer + actual_length;
 		rec_cnt = le32_to_cpu(*rsp.u.rec_cnt);
 
 		/* loop on records stored into message */
 		for (r = 0; r < rec_cnt; r++) {
+			/* rec_cnt comes from the device: stay in the message */
+			if (pc >= rsp_end)
+				break;
+
 			pr = (union pcan_usb_pro_rec *)pc;
 			rec_len = pcan_usb_pro_sizeof_rec[pr->data_type];
-			if (!rec_len) {
+			if (!rec_len || pc + rec_len > rsp_end) {
 				netdev_err(dev->netdev,
 					   "got unprocessed record in msg\n");
 				pcan_dump_mem("rcvd rsp msg", pum->u.rec_buffer,
@@ -757,8 +762,15 @@ static int pcan_usb_pro_decode_buf(struct peak_usb_device *dev, struct urb *urb)
 	rec_cnt = le16_to_cpu(*usb_msg.u.rec_cnt_rd);
 	for (; rec_cnt > 0; rec_cnt--) {
 		union pcan_usb_pro_rec *pr = (union pcan_usb_pro_rec *)rec_ptr;
-		u16 sizeof_rec = pcan_usb_pro_sizeof_rec[pr->data_type];
+		u16 sizeof_rec;
+
+		/* rec_cnt comes from the device: don't read past the message */
+		if (rec_ptr >= msg_end) {
+			err = -EBADMSG;
+			break;
+		}
 
+		sizeof_rec = pcan_usb_pro_sizeof_rec[pr->data_type];
 		if (!sizeof_rec) {
 			netdev_err(netdev,
 				   "got unsupported rec in usb msg:\n");

-- 
2.53.0


