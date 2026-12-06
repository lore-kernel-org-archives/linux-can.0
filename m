Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578782;
	b=yVpOAPoZFd6oWrkPehmilJ1GLDPxyCHM4pOMoM7kcLGfz6oGoLd02Ac88R09dSvSOav/
	 cJiN9SWYV5XgE3IeVfmz70TqSXz4J4HWRh/ngtXq7VTElTpoped0gUO+vd7OjnMFFtofo
	 fzEr77zDXNHEH948clXC69o82C4VQJve58vO+PeVBSZJ76N68P+oIX1SzY+YPHft0fEX0
	 S4HeLTEFedsbWo7EHsF4vu2SAImRspKY0+okQAu8pfktbguz2yiLMGwxvDigt8QziPsBO
	 bPBpl7Uejr2UEC3Oh7Vp/vlhR3vpQG4s0Q6GSBM7MMqmKSatORIP0kBiLkTHTmMbmTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578782;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e611Qg6i69dyzcV/hMaaaKJ6hgAudvmW1fT/g2/VZLE=;
	b=3Ci+ALQGpR9r4X6LadxlEtg0wbkjHPn89BY/PnkZo6tYf91eMIV1WJn+K23wT0X29Fs5
	 pKKd2T5PufyAZCFKPfHbhRddkmAVW9wva7MocibDT3CuXhEV8I+P+cFtSYTGPwqzFPKWR
	 9/ZYROIVmSqkxgSF5NCNAY/Av4fQ64fr+LK1CFvmltviopAdd33JKvw5TFCGUdKLBgSw7
	 T6q5RZyjKhjzYOQLJBkMuRoeNtR6eNXd61KuQGF6W2Urx97PdMwT8ebCEc/2CFWuV3uJZ
	 iSC2VXehv8FHywmnH2FgV0lTsGcpOxNI//6yW8z414CbyaVX8Yd6UgarirLw5IoUOsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Uwds4G0a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F1C606A683;
	Sun,  6 Dec 2026 17:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F1C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Uwds4G0a
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 988A9205C27;
	Sun, 06 Dec 2026 18:39:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578777;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e611Qg6i69dyzcV/hMaaaKJ6hgAudvmW1fT/g2/VZLE=;
	b=Uwds4G0aY2PYFnciEr7UiONnNrugwBICVuqztDcXQQv8qqTfOFKXqrsm8Bh2KwlTR25Xf4
	322vjdqD7ma49WR2GB6o0hPd0XZeZ3vYEsm4s7xHJFmL14jYKxF/rvCUfL9YeOsQq9ZGka
	qmXg8EJvQtoDwuSDuOWKfsCdCxDeACHK/nFHIpl5fA+6ijbrlFr58TZN3JAbuEXl6p9nUl
	lUvwtIDL0DZFc21xm/GPZVDF8AUGnR2Twdup5sUz8VbcL4GTPMcZIK0GV/yepWmvXedgOK
	UtK5N8i3fDUiRH+4UI11Kbg3TkOMdN8/uOThjJI8i2YkeEI6GcelTdUbAPhudA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578777;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e611Qg6i69dyzcV/hMaaaKJ6hgAudvmW1fT/g2/VZLE=;
	b=eZvNnM1YuuVOTVAihx4n/LDa6+8vkUSudULhKSkHqTMIr3ckrDZHC0ZtHG0krCFPlND2/X
	33sc8DXtCGk8SbU6qp3pD5alxa8YjkCTt+307Mox68aQ+zVJ8bX1OMMYT2aTDSoVyWwlCe
	1L5SOufPa+8JJoYSEmV0J0zghvskFILFhHgouQr3DM3VpQpMKhNtL9OCDGnz8fTcv8XzoP
	1lng142MdE5aQ3McqSsRBoJXkkRo4sfzJQAqAwxxC6pibtqcIQ2WOInCAX6xhShLsdxoYf
	LadHECR1HQ+CQfIdTKkwHZzEVt+KpJs60y3d8sez2a6oVK7By73lEOG+mnivnA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578777; a=rsa-sha256;
	cv=none;
	b=EiGIKXpOZKTyv7Qbd6eiKFcdVNmO2TJPRz+JVR+SgdIaOvhiGxUS1YZIYD/bHkompdRSEL
	s4KyA/8QcvsxWRRiRP258eAT1cyBBc6dZHp6lCQJ4ilZKuUdiJQPy8tZnar6hjxd7xfIGU
	rqRmqLRIpgvLCM+tAOpUxgJRInF5f9yk20fG/MYw5d2C0r3VcgjCF0AzDiOFf5niPc81VK
	trHs8chj3jX6tt05BOTvOQHs4V9+upaqfOgIpjeoyJ0MvpYNXDKJIu6iU5D4OOAqTg13q4
	jOZww1K8Yb7XmFv8KqZNsjLlXbLiPYxGSZQLvUGIKkN5d8l7lflEHDp3RInaVw==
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
Subject: [PATCH net-next 19/24] can: peak_usb: don't read past the message in PCAN-USB Pro decoders
Date: Sun,  6 Dec 2026 18:37:24 +0100
Message-ID: <20261206173931.2992820-20-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173931.2992820-1-mkl@pengutronix.de>
References: <20261206173931.2992820-1-mkl@pengutronix.de>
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

