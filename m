Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347907;
	b=m03le38fK5+/MX1EQZLOzSwKSv1jxIS7gWF4CQn476M3Gd1gu1wfVii4WbeLgOsysVWI
	 TJ3WAGgqqrIM4BuYPXogVsuyKdJjzvG7TLFLFArObOJFdR05vtCx+IbNGr55P6Rd03OPO
	 99DXRDvfb9WkjvWcH5Bpj9cQ2FR7BzPoq3/3872rs4hk73wX760X+z7priRzHPowlE1+g
	 NQlMlcKP1V0OilCb4WPQV+0oBMiORb1A4H/xsx/m78Ll70UlS2g8sSK4BZZ9apEZgrUIz
	 P7IF/5bs7E2oxOnBw52iDgRisddypyJgXaSQUDTg8d5rS3y38krIi6mrp7OuRwWYTkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347907;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wNHEYSu8QiPrQULqVw3GYEXUWfKgcXgcp8SAmoy2o6M=;
	b=eUq+mI/5P2ZAyF7t87vYCqUqNd8hTwcwJ5R/L1ar2tLYF0FgvsRnpIjNH473XH8QBpaT
	 MWOTm/PbBymZfcD6lDq6m2WbKj0KsLVmCUr1WUBAi0lr4OBGQzObTMXaY+d4Zr0qz6fuV
	 3k5VAiy2/LvHCRgvcCDX6jAqbJgfCSRqWcHPyxzPgnE0kjIT+04abbsGYZ3bwNdMFSvYs
	 jEDHTl7o0ygbc0Z3e9acZl7mymFvIoRZ1kha+K6f+kWYk59VZd+Hdf7j827JZRONTwVzP
	 agBe4OR0fuVY81rOHedkY6xB6tJita0ZixNkHh/3mp5WNZc2zp8pEyn0nep8Q9EzRfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krvZHezo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C44606A6A1;
	Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krvZHezo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347906;
	b=ubP40M2GnAOnz23SioE7VkGywwOLVsfHD+MP30yVlMAjGVOIYI7vXMhinmuw7uunw9Ct
	 H85Cu4O4HbXNlC47V/PNhRu4MPb+XX1+NYCEx+/tOl6uswMYbAhvJL+LffQI5FQ0pWrna
	 PR2J0LrsoHWkGJh0OMnrjQ4pPdtVDQRd84LnlS3sWckKeH7pEnRgBA+pkObfwbSnhpCMG
	 jH4Dni5HxDp+JOyfB1JVuJA+b8A92r97cZGSsV2RPIgtTfgXi+AckqDz3jnghyuAaCvAp
	 2h5l2+3tnU4aeS7JDRCJWfvAtjp442XYGTfcZbER0sav0tgYTnk8esQu2/EG+RdI5PQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347906;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wNHEYSu8QiPrQULqVw3GYEXUWfKgcXgcp8SAmoy2o6M=;
	b=bPvhKUH4YYf8NdmND2A4JrnoulpjcPfn/6apDZqITCj4ZnhEyL5xay0OJFaD2MDBcZ5t
	 7TCRBDHyLHAFM/Nx8LE7oSDM9C7Wq9Fi/W6cOq8ESsews8CVEB8wCxqsvyxH0qlq+MzZd
	 9HTcmot18SkgpS2KTnE0hjFhfNMziFg3L7J7LE8XZ+S+vj8rWdrVeYgSqttQfYkS9/oqw
	 YXpvhGte5O56VB4l0hWJUGVlybToZpQV66SaAlUgw9YElsBqvKDAH/HWtkJaXQxDAXkyE
	 lxpWACQzDQJq/KQlmQEHtN0YcvtK8VtVjwacr6LyBReysIwC0ZUliaqSSUXIzFPsdkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC78C1F01571;
	Tue, 15 Dec 2026 15:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347906;
	bh=wNHEYSu8QiPrQULqVw3GYEXUWfKgcXgcp8SAmoy2o6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=krvZHezoCwTXCYei9eVvQMUnGo5b6+2lubOSbtFZormP+081TDTQI8/S+O0zWgbmw
	 Y+bYagKa7gxPRQ96/0azKXzzxrhbvEUwKt49XbClrVwinieXsf8fKt8BfH2bXHwLxX
	 ngydRe5gilas+OVh38DK4NInRhfvwaMIP2nQ0T14QViLpR6X/b9tc015yuDzys+3nI
	 sbo10EXu83VQTgAFbmDco/SezRLmgX+jO3cEAOIb9ZhJZrwbG+UXzs4adJki21khrw
	 dHls53hEB57JqkK5oGCFe0/RldM9G3U0zxuv2TeGO4YIuA09D+0xWGXyEOSYGDDK4W
	 0xKh2rtCLXxRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34F225421B;
	Tue, 15 Dec 2026 15:18:25 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:11 +0100
Subject: [PATCH v11 10/15] can: peak_usb: don't read past the message in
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
Message-Id: <20261215-canfd_check_channel_idx-v11-10-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=3322;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=TamiBdjSd/AKScG0A1BC+GvVk8bUHMkqsxL7yK5SFhE=;
 b=UwHtxg+c/0gO+/jLpM2vIwAkgM+05yz8hu8EDBSxptXX9RWmKQ6SluWJJ1SzOHK4A15TebQqd
 J6Sg1gZj4ZcCgcm+cgWNDmnLvDijvHTcE8cE8waMJNj2n9W5ivzlX+Z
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


