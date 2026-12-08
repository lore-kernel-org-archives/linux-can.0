Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765531;
	b=dlV09TpGbnqQJGApjRF9qc72qkB9qT7mH8Q1AM2PbzEy62CYBRnaM3UpIFO+nN7p2szC
	 G6ImSuJZ4qnazfeGK2ToYLCiY4+YwpgO0zPY0grUzZHmSa95u0/SDvlmKmxGtscFk0Lm/
	 qd/0OfkTqfgZ8NAOe70NeqhXlTCI+62hv7/OXtPTVf4qT9TvmLzf9joH/PWyO2GwhGbvW
	 9cios9OJhHDxH9YLFE9E181lq2NbxXXSey7yC32ZDP705Pz3VgYutyrHIxK1In0ur26Xi
	 vDZiWBFF/2KcWYWDk737p9cl9u5XDOTLWFbXFOGyxJubyovNHzF8pL/IRZpsM4ansIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765531;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NrHv9Zw2FzSSzpM3K49CvvfXHoF9ElgwHc4hIZw4CVQ=;
	b=hztHGxaMVEA1oXIcXNHf6zhcwhNhmL9Yl6w2Dz/5Cqqo0BmW4zQqhvexZCBYQlRaduIP
	 ORflVzQaBd4m8+RYwQI7N13zO8WTpV16TvDlpLRKmpt5bolqwqcvko/jH7gpll7ijKAha
	 qKyTcxnAgXMgmtc5ShPvp0z6fQFBmZsRV4Ueok+d4i/yEIywvAXPD401zgNBO/ETVcDqK
	 W4c5ldLLqSnF5sbV4sqsn1iDd8zRzascIAGbSijXMoEevPcMq+EG2sSV78DuypK9n3Xpa
	 OXqkjgz2whBlwEMSRjhBj/JHRQvgV1qOmvO4NW2Pc58ck/sBBiUZk7BAan4m0Su8obw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WwE2EZRG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C402606A335;
	Tue,  8 Dec 2026 21:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C402606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WwE2EZRG
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 36AED20013F;
	Tue, 08 Dec 2026 22:32:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765525;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NrHv9Zw2FzSSzpM3K49CvvfXHoF9ElgwHc4hIZw4CVQ=;
	b=WwE2EZRGIi6lR6QXmzXDOVgFVx5cUbzW+xysDCIFoZyhGOaN8IExc+GnnS/Jgaevfbp24u
	ATeYTByb8sg4I+t3yUNWC1QAOxKg/u6/by3QuzHminAW6tc3lqrdOatfCqDYtKpYiuo7QI
	+bGF8XzNNaJBSTzn8za1KVcfxFYiSvaGIOyowPoUwiCzDy8gR3mx7Iu5JHLNyuc4OJWeED
	CZhezLTpNZqAJGl9LbrDzo0X6o1OFKIoj38QYUX/noqmcts8vBWTYep8AmJLrDB/p9Zq1A
	HbWQdihQUpbIGHDd+z8excdzvuPbaxMYRWkijKY608+3IHL2t22O2KBafQPBnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765525;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NrHv9Zw2FzSSzpM3K49CvvfXHoF9ElgwHc4hIZw4CVQ=;
	b=hFQQK7h0Uc8TQa3seTSximrFmPEE3t0lUnQJiIf2/xnxrByJFYJQhJO3NonDuGicE0FQd/
	FTlnwEabvcq9eEqPQhznIyZ8pXlBzq1fqaiofSK64z8NBxNqHmcUCKIoFD0YwZQgahi3G9
	N7wvQlUAkgaVzafdsE3zYDwXKnOlI9RRkmvaRRzfnBATJJ4AJ+QrAYVTBP83KyOoug4aWV
	85JaFXdwl+N06/SCt/JGlhpQwjuCnWPr8nExSVV696WXjlgoGgkQmuWtEdJp1LacvDLcy2
	DPY84BMXiQBIUtOTTQUpleWAPHxzeIYb2yIddt11rCbFDTbpYcbJyY9Z6t+/Tg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796765525; a=rsa-sha256;
	cv=none;
	b=FVPUybyuFAUoBCaqtW3fJLVO+wMlxECFjYr4w4xNiy4hB2nMawTWF1FJMJ55OmrRZET1wg
	OfO3QIJuUZcPuVMM1Hfxy6P+W8n1fzS+6e7CsPkZJhe0jkNyoqn17RNlRHg9QvcqquBhcz
	+3Xo0hQ4gkys0hx0fIKpkvKcpK6eowvYHC6qsBwrcxJa9JygWM+mOW41G3QFulv+JeK++4
	U9GAVPKGouK5GB0ZY/stDUbVEGXvmkifnLHGIVJYhPppd/xXBhzOK1dugBhblYuitKUGB1
	uynmtCmdOeY7NSEtzigSKhnnAvCqRbz9RVtf5lgiFPdy42K6GxbHKN8m+M327Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 22:31:35 +0100
Subject: [PATCH can-next v2 5/7] can: gs_usb: implement
 CAN_CTRLMODE_BERR_REPORTING for devices without native support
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
Message-Id: <20261208-gs_usb-new-features-v2-5-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3158; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=9IDL35gEMQ+Suk8nED7H+WP1LPBzizCDPg1PDJePwdU=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWKLf+OO2gxKFg3suXLv88l/Xx+Mkk3w/bK8syfQWbT
 Q/n+l1b0FHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJZG1m+B969MB9lcVp7yQa
 q9ZsXaImvWJ31okkEaM8wQ0z1k53vf+e4b9vX07WzegLR4z9fZwF/ZwetLd9XuJiPe3OtvPbtIS
 2NvIAAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

RX or TX problems on the CAN bus are signaled by the controller in the form
of CAN bus error. Each bus error increases the CAN error
counters (successful RX or TX decreases the counters). When certain limits
are crossed the controller changes into a different state.

As CAN bus errors might come at a very high rate (>1 KHz), they are
disabled in Linux by default.

Commit 2f3cdad1c616 ("can: gs_usb: add ability to enable / disable berr
reporting") added support to disable CAN bus error reporting if the
firmware supports it. The candlelight firmware recently added support for
this.

Implement CAN_CTRLMODE_BERR_REPORTING for devices that don't support
disabling CAN bus error reporting.

In gs_usb_receive_bulk_callback(), check if the driver received a CAN error
message. If CAN bus error reporting is disabled, drop CAN bus errors, but
process CAN state changes.

Unconditionally announce that the driver supports CAN bus error reporting
by setting CAN_CTRLMODE_BERR_REPORTING in ctrlmode_supported. But only
request CAN bus error reporting from the device if the firmware supports
it and the user space has configured it.

Link: https://github.com/candle-usb/candleLight_fw/pull/303
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 0abe0cc65118..c230ea4421f5 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -854,7 +854,8 @@ gs_usb_should_handle_can_error(const struct gs_can *dev, const struct gs_host_fr
 		return true;
 
 	/* handle CAN bus errors */
-	if (hf->can_id & cpu_to_le32(CAN_ERR_LOSTARB | CAN_ERR_PROT | CAN_ERR_TRX |
+	if (dev->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING &&
+	    hf->can_id & cpu_to_le32(CAN_ERR_LOSTARB | CAN_ERR_PROT | CAN_ERR_TRX |
 				     CAN_ERR_ACK | CAN_ERR_BUSERROR))
 		return true;
 
@@ -1306,7 +1307,7 @@ static int gs_can_open(struct net_device *netdev)
 	if (ctrlmode & CAN_CTRLMODE_ONE_SHOT)
 		flags |= GS_CAN_FEATURE_ONE_SHOT;
 
-	if (ctrlmode & CAN_CTRLMODE_BERR_REPORTING)
+	if (ctrlmode & CAN_CTRLMODE_BERR_REPORTING && dev->feature & GS_CAN_FEATURE_BERR_REPORTING)
 		flags |= GS_CAN_FEATURE_BERR_REPORTING;
 
 	if (ctrlmode & CAN_CTRLMODE_FD)
@@ -1645,7 +1646,8 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	dev->can.clock.freq = le32_to_cpu(bt_const.fclk_can);
 	dev->can.bittiming_const = &dev->bt_const;
 
-	dev->can.ctrlmode_supported = CAN_CTRLMODE_CC_LEN8_DLC;
+	dev->can.ctrlmode_supported = CAN_CTRLMODE_BERR_REPORTING |
+		CAN_CTRLMODE_CC_LEN8_DLC;
 
 	feature = le32_to_cpu(bt_const.feature);
 	dev->feature = FIELD_GET(GS_CAN_FEATURE_MASK, feature);
@@ -1747,9 +1749,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 		}
 	}
 
-	if (feature & GS_CAN_FEATURE_BERR_REPORTING)
-		dev->can.ctrlmode_supported |= CAN_CTRLMODE_BERR_REPORTING;
-
 	if (feature & GS_CAN_FEATURE_GET_STATE)
 		dev->can.do_get_berr_counter = gs_usb_can_get_berr_counter;
 

-- 
2.53.0

