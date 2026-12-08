Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760811;
	b=GHEdwa3X0HlYqOtulX1XYLDLRNsRqDBR7ZjNexn2Z5Jl1MNsLKHSvctY3973NJV1jkhu
	 1mXhVYFq5J+g0tvggEorfAGwqVu0aCDu+lNu8k5IbfSRqZNEPY6iGyaKow3RZ9MLHhOt/
	 vnenmEFCKtBRZkIQ9fniWqXjDIeIM6FDcFPhZSSbQSt64Zv1hmoq1rlDTrGJcDY3sFvqE
	 e8xGid4v6p0S07nDwj2Lz0dcgVQMK0/f9ZPBKLki+uSJwQWevuqhGV+g0BOVPA6ki6aFw
	 3VGeRcQ6DWkpr36Gw3Vj40wYJ7Pvren0IukvonlUj0ey3WFY/GFR56cM+6wb1/1uvvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760811;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=961YUmT8TC05dUlilCJEAnZ1Gh48Q+cjx1QR+71NAFw=;
	b=rK4FXjQgwNIpMiOk/JXZNMdkmm1UajJ58G7RVnkbL3tD7hfirpko1M5skei6U26J750y
	 SxoE5y5RoceL1z99ovNzLyPoQwzt5lE862/RAXrgxYE6+3iIzwOdpLKb6Yt8JltwsnBgY
	 Srkv3O/2DzD4NIC4uYbHcumULQNJ1pDkv9NzIEBH4f8v3UT5/Ar0Q34usEJ7alUfgJD3W
	 7ECIY1aJRLC714d7jRRNB64GQrIG5yo71mUxozbNzT2sHdTn3BNWE9wLmSlw7VuHS88D9
	 o9rM6OT7j62hvgZZxoZdEwBj6IRQbC3HjeOUZksZXKyXI2rej4VizD076T3O6FfFoHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XSP8uxNY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E491606A32F;
	Tue,  8 Dec 2026 20:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E491606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XSP8uxNY
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CC0112021D5;
	Tue, 08 Dec 2026 21:13:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760808;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=961YUmT8TC05dUlilCJEAnZ1Gh48Q+cjx1QR+71NAFw=;
	b=XSP8uxNY80ZGuy+FgCuB7dtc5ubmaIbMgiYGgnIHhd3HeK8uOYNpuZDoCr+0zLpJau4gM9
	cfkdbJpWX9Q+qzsFaqyDSZ1z9r7BBfIakRSVhMukl+31FoOg9R5T5W2sOfuMp5Kki4rvD9
	hj4xIp7uQ1Jjh/f9zkMeTXbRTZ6U4BNjozaCTBwKqSkVezjesOaDtKPhgud59WgkVmtuE2
	Fa7rmITAz4iYk+1/gpE3zuP6Lf6wNlz/4yYGBhMqh83AUFIHn1E2gb8DVINqIgMSbTCqYz
	ToLDD+am+nV3RNWUhKfCKGHBTvSTaJUE3CkCagCZjNAoWrrsRFgrPaZNnOPc3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760808;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=961YUmT8TC05dUlilCJEAnZ1Gh48Q+cjx1QR+71NAFw=;
	b=H7JWP0LimCFYHzBt4FxxFHZZN8JYxCOuJ1zUOB3HoI0iAJ5dqw1KEsc4MEBlcmcZFVpstJ
	QC+UgPWEjwWsRDq3xTgLloIrergatQTIztxgi07Glhd7qoUDhDlI28uCoWZY8WQWCzrgrN
	rwl2CZKQVW1BejdU8OqMfjJNh4uQPdi37WdiEBeMRfBT4AVV8sZRXJVnL6IR6WDMALS9uA
	jzwttGckQWfHeLSZzuVB8jx/iVFIUGreX+JdGMJCkz40igXZBn0hVWPTkTUTqjRN1c930C
	jtQMjP5EnhblyFeR3e4uzHzKwSxZ04cZE//lykfZH1Y+RJ+mA9hMBMxnA9RvFQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796760808; a=rsa-sha256;
	cv=none;
	b=RQRyfEsrmcQzJbA3cBuuMdw5nFhDk77C+miadWjG3P/yg15fC3MIW0dkQFuGUlYqNJf5vM
	gj8fej2Z3HN73aM4WjASS6t25Nf14U4HoSPKCbGNv7H+vlJrb9ryRzqDA9ezigyTjQwpx8
	ho+/fYFJ3cod/8BYbiHzoMNdX70HlzQUfXVvrwh6RUXdDsC/MhyR/WOcOUdc85GGqNr4iw
	9RVxSNuyexyFIX2w4HpZXcEhDS3BNyryMZ5ttws70YdGxMV6d1iOKtoh7xjTLWS+p75WXH
	Nix8aNJDI04x0JR+oXB5ygNZfzYgVQWV7zgmnQiHhm7cLDsSDXyG4viXF3SMrw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 21:13:02 +0100
Subject: [PATCH can-next v2 3/7] can: gs_usb: gs_usb_probe(): cleanup new
 CAN channel handling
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-gs_usb-cleanups-and-fixes-v2-3-6425fe68619b@pengutronix.de>
References: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
In-Reply-To: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1507; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=UmILXsJAXTVAXoHM15F9rQvA+14rIDlvd+CpEEZAfPE=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWSLk5X+jev0CWojtvS+yYrmoKLt0Qbzfvp4Xlsnkcq
 xpPPzlT01HKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJLJ3L8M+8cs2SuyI2tWEb
 Mib5F+psqnsd26usO8NGKz7baFKaaB7DP412T8UfB0Vu+sQEl+nOeTSjxdjNqu63YFWY/1wL49C
 zPAA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To improve the code's readability, replace parent->canch[i] in the function
with dev.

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

