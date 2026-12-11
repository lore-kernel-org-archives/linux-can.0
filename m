Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007259;
	b=PtayuejnodCpelDZDX9Z4891bolUeAzjCADnMpD6Yj/JV05e5bYDdUpY94Xq0rtJlrb/
	 zEZpqLw67g4sI7/bKHiGI37lqV6bZHMWnlaF3ahAs24xgo3MzC8rFFj/SLKCHrTg7TtAP
	 TuDhJYLC5gGTWt0ZP/FNsJlmDCs2IsFGuwl9Be0dBO5ESRKjLZDw/RQ/zKzQqKr9MIl1J
	 ORbspciAAYEFv1yTxLPFfcKzFZuPPKIc8v5+eFB9VyjH+5XYujQyxgSMDR55uLxA8T+0O
	 VZOQHryOjid2DxXA4Zi4+mRyyrjKVJK4vZ/MPm34F63gH5b+xz+/mbmEuUE7i/wNx1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007259;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hi25qKkb8MqbuS7GPK3OsnP8OudTLQKzzjNdZIj1haI=;
	b=0WKKJbTkhSlPlLXHvkoAkA1zvWyRmJOFa7jJ9GI9S/sTIlLIqfMtX0cezHg8kBcFibk1
	 VZqlSbg9mnMtphQh4DT0ZhzPVNYGePtsx9sDIKoJrgyutF3pELy4TCOkw7iUTRop8V1nW
	 nQo44lBMgaNw2HOBKAc4AWX5VkjIAfBYvl7Y7o0qnTsTZEXTDIkir1XPTSTtXHPffil5K
	 C+ZZsPwqIwgdS7A7U6EBpoQRnwVO+ZvZNX4r96d/RTA/ry3N+YCdQRgU1A7Jzz0NuPDxb
	 LXbDoOfKPZmXKlAhfytOPRjOIc2WsSr/mSYSc440A28qavnD8Hiemm5ijBdpCELLuqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=R1oJfDtc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E6A606A325;
	Fri, 11 Dec 2026 16:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E6A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=R1oJfDtc
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A2436202959;
	Fri, 11 Dec 2026 17:40:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007252;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hi25qKkb8MqbuS7GPK3OsnP8OudTLQKzzjNdZIj1haI=;
	b=R1oJfDtcEZXEeGrhUK8nzBD7squtQC3MkwBbX97VDvm2K3/T61udI4lv9q5D8yGF/keQ5i
	Hhg1SOVaNh3rsX5jWDXmd3JsbgYwv3EMoNBik0oa8DgHks6DSjVD4+WvBkuQ4pekdlmpHA
	dpq2AnVJ5ifWSOQoFz1I37g8sabatr7NEF8kWK+kTX8AnmoqQdNxaT+wMkN3TyCZMdRaGW
	qNvIZjN19ep+OGSzyaneZTZWAxSoj62vv8NE2vOSubGODEvTXTqcp5rQrPh8anaDic3IFT
	GuP2bx7hDhVGE3r+HSx9ttwgTCDmGxs9ZMZjpOKSIVL1Ef9qFGQkqQboIck5XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007252;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hi25qKkb8MqbuS7GPK3OsnP8OudTLQKzzjNdZIj1haI=;
	b=bXc4rIVhYcoM5mXllwvcQ0i/RSt7bAbMdHTnv32kj4cbbEQmNHcQcaDQ/WVRCfduu3501S
	hQ5vX2rZqJ5+RbUQjqEDLxBxyMgh0DRRBc2Q/OL1fmbBddSmS0a6YlstWz7HzSEc0GcWdS
	ay5JHni0pex49wXu5zJ3M04Wp5uWMJX/r1OZw8aWhMqYVMhe3LpL8n8bCPx2UK6qP/v+iy
	1zQLxwQ/V30cnipPZ/DDuGm9mDZTDGPnXsKw2IpLfG0FdQr92ycmIDpCyfE4TQSapNUni7
	F+gg2Iz1G2Qu80peukUuqkIOHpwDVFDoKhXBRs1Hh8ARRrAtd2oH96bbpGkqwg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007252; a=rsa-sha256;
	cv=none;
	b=e1Es34/ox4nVxKAEhj8Dnysvy7XvjLS2kvwV840WMsTvSwkuZa9rkFrcj1S4GtxX67PZEO
	lOwBgoqzUsLXgx8MAPK82mH5Y7GJYLNnrS9nhz7vYy6a7TrTV3PLh9KsLO/XEPfkYju+Yd
	btRssEit1FbgQcpu/Dgzdm2OG7IeLr3ISmKQaetl05EjRqodkJM0ThsW1XKo8aKkNBoF+a
	RMs6znbYDHvLkIVS3BbRToOFD5EK5HdYJ9rAqst8e+8eEORbWxmHBD/30cS5UqtlctHCNY
	ApjmJxwujRIqahYcug7MqyrKi7vmzv9w/hln5kfwcTGkUJZoc/35OCRrouK3+g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 11/15] can: gs_usb: gs_usb_probe(): cleanup new CAN channel handling
Date: Fri, 11 Dec 2026 17:36:41 +0100
Message-ID: <20261211164003.4117333-12-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211164003.4117333-1-mkl@pengutronix.de>
References: <20261211164003.4117333-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

To improve the code's readability, replace parent->canch[i] in the function
with dev.

Link: https://patch.msgid.link/20261208-gs_usb-cleanups-and-fixes-v2-3-6425fe68619b@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 683738a7b874..e17304b4e4ad 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1727,21 +1727,21 @@ static int gs_usb_probe(struct usb_interface *intf,
 			goto out_gs_destroy_candev;
 		}
 		parent->canch[i] = dev;
-		parent->canch[i]->parent = parent;
+		dev->parent = parent;
 
-		if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+		if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
 			hw_ts_supported = true;
 
 		/* set RX packet size based on FD and if hardware
 		 * timestamps are supported.
 		 */
-		if (parent->canch[i]->can.ctrlmode_supported & CAN_CTRLMODE_FD) {
-			if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+		if (dev->can.ctrlmode_supported & CAN_CTRLMODE_FD) {
+			if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
 				hf_size_rx = struct_size(hf, canfd_ts, 1);
 			else
 				hf_size_rx = struct_size(hf, canfd, 1);
 		} else {
-			if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+			if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
 				hf_size_rx = struct_size(hf, classic_can_ts, 1);
 			else
 				hf_size_rx = struct_size(hf, classic_can, 1);
-- 
2.53.0

