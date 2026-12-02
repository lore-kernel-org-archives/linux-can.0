Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796253024;
	b=rY5PFkC+aI3G7nER5ieLC4cRDtHNoPJDBE/GRaCUV/SX2hybq7pKxyrqEet+kwCozdOx
	 Pozhcf81UWGrTlbCWjN7aeo09aZp7Eo864rs7ZawoaIuNpVrtF0PBkK9KD1J+5SwZ6PmX
	 +v8/HazACnPktUYc0LqeHuPLENgvw2DzNtpFYU1ktwn+HZjYQDYsPLxAM/MjE+wFxUu8A
	 hc1DCHyPA0ahIMbNRQFYcxV/L+KCXELUjdXb6cQXCm+VfRji22O7pZ7su1szFCR+MeSVp
	 GCMhN5x/5WIAmUpStGmt8JzCvRIgP3kVwWINFxlWE0si54byZkXN6I9MlHgHTqUqoaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253024;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e611Qg6i69dyzcV/hMaaaKJ6hgAudvmW1fT/g2/VZLE=;
	b=5CbQjoMfhtvEd7BS/H3KyQrz8JMoXzUMrLmgBiIUaNViqzHjHd67W0bHLcR2p1Ow6b/G
	 KO0foeX/sIDr+fo/PsuwoX2gO7uvCzegSXpB+b7YTXgsuVyE8v+8NSmiwSQr0PeZ+B0+D
	 JG6MJpPIviRdP9FIixlJTpNDulsMEmCLc/VZJoLS4xlLM8IrncSurTuRvPPe7Uhgyhox0
	 /wYXc6ii2lA0aKult9ZbkTZnWJnC2yoNW5Z/LoR2+U5iYZQL49HRCsqFkJTWNWAsDjW0Y
	 7dKfsGIAgpdQmJj7LhxVq5Ff+c1krIXbfbatImnCLbDE5XmWUrjAPWhgXBibzrUnDXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OnlMpeSZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0EB606A330;
	Wed,  2 Dec 2026 23:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0EB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OnlMpeSZ
Received: from pengutronix.de (unknown [IPv6:2a0e:1580:1000::2dff:fe0e:e982])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 26B4E2010CF;
	Thu, 03 Dec 2026 00:10:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796253018;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e611Qg6i69dyzcV/hMaaaKJ6hgAudvmW1fT/g2/VZLE=;
	b=OnlMpeSZKouUX3Ipv8lc0mv64RRVJMtrUCZyweUAIM7qr9wQQrRzLeovLafc07srOAGdK0
	ezPn2nqsyZ2hwbuS+Qi9Uq4NHK+xVPtdD6TWYf2yrEZhvDgW106e2mgTiJ2lxgyGBDZOyN
	CHSAtGc7MFs8r7oYqy/hnSN6NNUdxLOCUuUT0Q2jDWpGUFP4/n2ydtoard4dN3H+MHnAb0
	JeEBgbICCpdDn+yYvzQEjjVmAqQbBJjugvHMsq6lNQYymtwVrMEFey71ngY2Y4kqBXhHrQ
	UF5/QyNjb+p4s21t+pztffSPGxSwpxZIwmQ13QMuWE9juE9L5iYmbqJqHog2hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796253018;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e611Qg6i69dyzcV/hMaaaKJ6hgAudvmW1fT/g2/VZLE=;
	b=dms0m5FUEPCsVVc6reAIonjvd7NrLpqeLL4SAEBE41t2Nyv4Yy1Uhfec6Sds6XQEHzjtb1
	n2iLmyLsJDN5FCjhcfuVEW7/BfjTjfm11gcXjRm652Gl71qyX4tmpoWPTZzjoD3XzVJic9
	RW6LuCT0+7+egD4f5zIe02QfEkrPFGhNjDJeFQpFeYaYn+J/ujsyGA1zWD5MRV9KzW8VlB
	NKt2AjVjlVN7ZOEtEmA74wHD6laALwT+69FlGFeGKBaiZN9Dw5Fl6KtnHotS4Wh7zX+eSy
	WQ/TCbZnomVvP1u+R70bmZCtRDIli4iSZ/oGEkgcyxajxows132avJoDPO1Bbw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796253018; a=rsa-sha256;
	cv=none;
	b=PIodMFWjO22BE+OnKTDK+6CwfrTU3eHgXdYOzgCIcqOBO8nS9VjjetaOpgadHfGDZ/+oC+
	Fvq29LnXmepBK4ofpigoNoj9ZZGHsccZBU74p9QMBuCn+FLqc32H5hQ7eqkKhQzG4mY4zN
	yViHDL6o7ei/3QUCx8iVufVPaF+W6zmQc7NWE8SFCkJIeeCXLC3gVv8+qw8f8zzUzUnjbR
	T5D5BHAyOhIPcvbDrdkVX4Fvk1nnnJIuqFcsqAimbcnFTdUjkC5Qi6E+LVwUgwg8ynzZFg
	h4DQXAuKbqdGtZ66Oofjqt53uVkf3UEhGcq0+263ZZEcxwT2aBa9Mj6wurY/lQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 18/23] can: peak_usb: don't read past the message in PCAN-USB Pro decoders
Date: Thu,  3 Dec 2026 00:04:43 +0100
Message-ID: <20261202230853.2665144-19-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202230853.2665144-1-mkl@pengutronix.de>
References: <20261202230853.2665144-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-9-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
index 38307d452a5a..88d21806207b 100644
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
@@ -745,8 +750,15 @@ static int pcan_usb_pro_decode_buf(struct peak_usb_device *dev, struct urb *urb)
 	rec_cnt = le16_to_cpu(*usb_msg.u.rec_cnt_rd);
 	for (; rec_cnt > 0; rec_cnt--) {
 		union pcan_usb_pro_rec *pr = (union pcan_usb_pro_rec *)rec_ptr;
-		u16 sizeof_rec = pcan_usb_pro_sizeof_rec[pr->data_type];
+		u16 sizeof_rec;
 
+		/* rec_cnt comes from the device: don't read past the message */
+		if (rec_ptr >= msg_end) {
+			err = -EBADMSG;
+			break;
+		}
+
+		sizeof_rec = pcan_usb_pro_sizeof_rec[pr->data_type];
 		if (!sizeof_rec) {
 			netdev_err(netdev,
 				   "got unsupported rec in usb msg:\n");
-- 
2.53.0

