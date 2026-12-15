Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333478;
	b=X1T+uh3rX64TtO/K+V3ns8/m8r1n6ENNEEitReT25VfkNTlzqYEPUajxz4vZfYvyrN7i
	 xgZoQ0GcPrdTTvsbhonPLUleae/qPkOCbI8RGmUTtF5MuBbkBYch+KwMWKKeeF8szFFHC
	 BotCrGX2QVlQx4Zfr3Mhtq7r8iek5IyfhZZSLbZ6DC4ZnR7VUOyqvchP2UQnWXLdCDhcP
	 IeFLCs7AJl5i8M3r386VB8hXepjcgcVVkZwydiUIp7rUacehIx5Sy+uX06oDkPLP8UXif
	 aWBUs7wUiRqYOM4Cvip+iBBfSVQ0aPZf0wpEM5yN1F2LMb3VaFAXnr1Y2u4eQ6niv6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333478;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=f3h1nplO+gomrhcV7zrtpiFTxQM+EL9K8qPXJIY+U/8=;
	b=X7smFkijMTZ0npdnrjjDHjaV8K6hpnG3M9NGh4/JooQGACZ6/LMkFkVVlF2KL2PDFz0f
	 52NlXx23VZ5J04BfWFPH3k5UQTTJYEtaWH7OP/l7NwkjxX/RO0/vHzuMVHurRJqizQ5Zo
	 84lTD4HuqcBpdBRt4uDSABbmzq4GbbrWh8Skx+BgCkOwjm4QruGnzp9o8ecWOHS0nMsuP
	 YjG0cJy/0W4KAt4hBGq5IqR8jRZSZm75PFS0RD4cmm2inmsshrjVxnQ1KafcXrZbT+LT5
	 CzRpE2vXa32aLAe+8IDEKzEIC8BPqz8YD/oc+V//7mV0zGrE3KQb4xcxxAtEIIy/dSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="AJQ/ecK6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB672606A324;
	Tue, 15 Dec 2026 11:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB672606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=AJQ/ecK6
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 486BB205A7E;
	Tue, 15 Dec 2026 12:17:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f3h1nplO+gomrhcV7zrtpiFTxQM+EL9K8qPXJIY+U/8=;
	b=AJQ/ecK63XjIIIDqZap3JibSb+dKQgb5MJFvTFadOcwxsTRrPwfWSgyJ2T9Hs+Zp1tVSJJ
	1mJah4QAEWB5j7nFKESHA32Wz939begz5w1F9oKg4/3Aq5f3xlWufC+u0Oy5RFbpGkntxK
	F0eTRBC1zGcFzZWp6zFbswLshDgQkkSIxio571IDmZXJWjryIdUxRTx/IBV583xuccKAUi
	p/IpTJ/quAsM1gRKFCF2IJuNXTdXS/rTGM3Qn8DlxLzce8t8VQsCJ63Qobob+DA8c2kgPE
	tAxu84fBYt8FxZbCRkCz7cQwuEzEivMSKfuFos4Qn+RH9trGSKc1SlUjDz8Xqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f3h1nplO+gomrhcV7zrtpiFTxQM+EL9K8qPXJIY+U/8=;
	b=EFyysgYiSzwZOhzoaCGsRm2FU1D3pwox03/LAwWpMgIvk7YQkWy5EQdW4J0+krbH6e/rpS
	i/4Yqd0qw1YC9jvElCN8n7o9rq0Jg7nDyYZ3V59tiXFiSx40aUkEBNG4pqgptE1TF/7x/X
	8U8Y9H4B3asU6BLmIZqNE/h5HWO3YKqF207lOrFuYNnhegVJLcY462rJ4TaqkTShsotf1r
	+YmfqFv9n18DWZmxtLfTknw2QIjzlSHnnukQb+gdgDovsVhrNSHXlaIN/jL9jEO+LSZ121
	40I2RoxlUIhSX8nNi8kQQMSbGzM4iZhkEgq32Qjji1w5se5jozmDHB19W5ZOCQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333476; a=rsa-sha256;
	cv=none;
	b=NnXW0+sUCftzmJN8P4zSuzTKN2h0CVz3pGTMtMST1C4ZPz+mebtXPusMjgC24oKQ0LLCDb
	XIuTlqM7387SIlQPdR6t8NdU0dXc82z/mKNPugC0NllDMlYJqRoAkK4U7CcRlnDReuORWK
	fYCpC47F+0EpHqOVvPS1y7zx0vSPGb1675qytLeFyBhhTN7fOodAqwcDQUJzUx0Z8v4f8I
	cnbqhPurHhKUzrg3SxLo3bRiYxVG2iZwxuGZBehEmcSMeFEu0MhdNnTmKIX1+P9Ka2KhNK
	XOyQhgqnbZdd/t8DT+4oUqJX3BnCFTIeXg7cOR7t/mSZG/WaXA/RniNzmG/dLQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 12:17:42 +0100
Subject: [PATCH can-next v3 4/7] can: gs_usb: gs_make_candev(): reduce
 scope of variable bt_const_extended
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
Message-Id: <20261215-gs_usb-cleanups-and-fixes-v3-4-a090c9774d84@pengutronix.de>
References: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
In-Reply-To: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1097; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=xpGfFQ04hjmhEtKIcj0ga3H49AY33q25DfWVIUN/nQk=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWVLz3Z124XKHaN0mHXoetr97VmWtOXC91NZ3jqNy04
 vN3Uxcu6ihlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBE4nwZGV7N2K0ZJ1G7Q21f
 wtugiy/yS9f+bvtzSGmJo+/fNBV7Uy9GhtnFT3yFow0m3pr6//rm5+ZfbbRmCs+UyS4LEdb6eGJ
 BMwMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To improve readability of the code, reduce the scope of the variable
bt_const_extended.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 99780208e449..1bff119e0ec6 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1450,7 +1450,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	struct gs_can *dev;
 	struct net_device *netdev;
 	int rc;
-	struct gs_device_bt_const_extended bt_const_extended;
 	struct gs_device_bt_const bt_const;
 	u32 feature;
 
@@ -1590,6 +1589,8 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	 */
 	if (feature & GS_CAN_FEATURE_FD &&
 	    feature & GS_CAN_FEATURE_BT_CONST_EXT) {
+		struct gs_device_bt_const_extended bt_const_extended;
+
 		rc = usb_control_msg_recv(interface_to_usbdev(intf), 0,
 					  GS_USB_BREQ_BT_CONST_EXT,
 					  USB_DIR_IN | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,

-- 
2.53.0

