Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997966;
	b=0VDvEIGldNbNoAJRtPPMRLmExl+Noh+RgrgaDqWs8nIqySROVPubTrJ4I8LhwAlcAA/x
	 qHujINBnbxapUybACvbVuk+1EqbLXH4Ezt0O2dHSDBZlASR6JnJ6qFIvmNMyDgL45o0Uv
	 ARkX2SXjBg59c/MlOWA7KHxaXQW7RI7R0p2TYjYmHtejKqcb1ZIlfpmsvjWGXOYmogx+b
	 rnfKboA84khRYdahQcBuSjAW5xksM+nXioJDvezdjAeb3tMFMkGCwAcpG8CmHud9owoHe
	 k6wnoqpCpep8TWInZHpGJURr88saTAxgKqEU+Z6FmfYskG4f6PBZSYbRKJF3RmQm0vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997966;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Sc5fyr3HMc+zeHAFw4BFPB4A0O6NpID6M6nAA1K5AVg=;
	b=sQ8mIwb5MvPMWbfTg13MfjbZu4h4GsCXh/yWhn3tnBtopNQCqbmJpN8VhxWZHlTRNPZH
	 5+8FapRX4NFJpkPgOt/iUz7XYSdUh/EoMPsRnUZhjwTa56PU+d4heaMcKbRbKoKXwB+VR
	 eAK4UF6ffE82f3zbjF/Co5tCQ7mqojaGeAWmW4Tn2KBgiJk0BaEq+QKC3j5I/k2ab33sY
	 Zfa7AQnCRm4Dgmyz3swt3ljfA/I1755IUCPXDkyvz4IGrG0L2dku8W5L3p5M5WUivAA96
	 LaAT8B7vzm2a931aUEspPZjjA5JcLgaiw8NaWQLztb/0xxTk7fI+jR8C+00r7A8Rr1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BZBJ70OE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE452606A698;
	Fri, 11 Dec 2026 14:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE452606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BZBJ70OE
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 32E93205A7E;
	Fri, 11 Dec 2026 15:06:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sc5fyr3HMc+zeHAFw4BFPB4A0O6NpID6M6nAA1K5AVg=;
	b=BZBJ70OElijKObYXbL1GEHAUznWe7obWEhBYTNSsSv5jVMIJMlvJNXyXkLmt+VynderJkp
	uQhRhO/e92T0dvHsyB+Bgzc8pwtcMrxTpee7Ngjba1BHyxnGXI/J7TCv8qJDX8ONV0kafV
	/oTYngrl51yd4+2JLWgSIWZimpxmVICLF4ywhSoBccdegXNj9oUCL6KEM8u9EjzCr1hwBl
	XSRpNOjH2bVuSS97mwTvTqNqmTt5M6Sqje4TQ509NdhXRb5K+YU0+w+iLl89QNPbx/L+2r
	H464krih+lRXK5vM9oRqQIkEeS4LIGvRtVSkQoTtB8mDJg3+dAbTQdvfIBb1eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sc5fyr3HMc+zeHAFw4BFPB4A0O6NpID6M6nAA1K5AVg=;
	b=KbTMWEuZk5hlOrudCWOIKZewEhqjyYqari9zyS8yuMeugz2Vr0mT2i44djZE1N9HFgFHjO
	ZRXArQEatxrwE/U0lxHGlhLKs6R0aMHEZFns0f+ALKaiKfq1Y60gNknh9e5ix9LxuwH1dp
	Pet90yPs5hphfLbsD8jEtOw6fEcw1x2b3RsUnXmJbe3VigqSd59x+tX994/RNZRxHSdq8F
	b84WI9ZU/P47SdJiQUdE+G/8gD04HB4/YNpy3d+PDfoy066cYkcNq2SDcjEzonbZsdAj+q
	r9Iyts1kBFUfZqZVm1AyG3RMQx19Fj/U3yxYdDIFNc3C/iaYbSr1uyxAoSD/Pw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997962; a=rsa-sha256;
	cv=none;
	b=TDKSRlts/6GB/g6Ym1wPpFxtMuAW4u4iYZKcwRn/wB1nFAmVFd9A8EI7VbSpL4WG0PJg10
	f1FEB9neDJjCAOFzwOo6otdt26CyWAQ6rNVXSFPHLW9LS2AxPdn5k9Dd3YuAwSOEIuiAP8
	0bEkm6tXNz0oNF5598wXOgGPHE2p3oyMVhXTvlHsecbfiLKoAhDi8aOk+wjmYc4BIXSvBI
	HQukJeR65pWeqQaYRtf/qP6zPuVIQ/3cRj5oqJVpP/FGZob6CLmVt4BJxz7YK2VOaSaWEC
	LCxnl2+2ExNfian+wtJElyTAdBcDDgNnppDYB9mbAmT+pCfALTXNhkW+RBSgzA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Fri, 11 Dec 2026 15:05:52 +0100
Subject: [PATCH can-next v3 6/8] can: gs_usb: implement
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
Message-Id: <20261211-gs_usb-new-features-v3-6-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3158; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=x2Ze4Pyz3SnVzL2Nv7xrWFlv8IPsr/UNnRlovmfMaEA=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWYXYxi+e7MbVhTcbkFT0Lf5+NM5J6PdnMbVPOu1nP+
 HR5H8f2dZSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiedUM/8xnaec8nTd7g5F3
 XNlZye+/p8WJeJbN9yte1NH9X0foGD/D/8pra+VYptaJzLXwE7AvEXz1wfvWg7t9V6Wn5l3WN+N
 8zAsA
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
index 1a932658f845..11a7fb12dd5f 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -857,7 +857,8 @@ gs_usb_should_handle_can_error(const struct gs_can *dev, const struct gs_host_fr
 		return true;
 
 	/* handle CAN bus errors */
-	if (hf->can_id & cpu_to_le32(CAN_ERR_LOSTARB | CAN_ERR_PROT | CAN_ERR_TRX |
+	if (dev->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING &&
+	    hf->can_id & cpu_to_le32(CAN_ERR_LOSTARB | CAN_ERR_PROT | CAN_ERR_TRX |
 				     CAN_ERR_ACK | CAN_ERR_BUSERROR))
 		return true;
 
@@ -1309,7 +1310,7 @@ static int gs_can_open(struct net_device *netdev)
 	if (ctrlmode & CAN_CTRLMODE_ONE_SHOT)
 		flags |= GS_CAN_FEATURE_ONE_SHOT;
 
-	if (ctrlmode & CAN_CTRLMODE_BERR_REPORTING)
+	if (ctrlmode & CAN_CTRLMODE_BERR_REPORTING && dev->feature & GS_CAN_FEATURE_BERR_REPORTING)
 		flags |= GS_CAN_FEATURE_BERR_REPORTING;
 
 	if (ctrlmode & CAN_CTRLMODE_FD)
@@ -1648,7 +1649,8 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	dev->can.clock.freq = le32_to_cpu(bt_const.fclk_can);
 	dev->can.bittiming_const = &dev->bt_const;
 
-	dev->can.ctrlmode_supported = CAN_CTRLMODE_CC_LEN8_DLC;
+	dev->can.ctrlmode_supported = CAN_CTRLMODE_BERR_REPORTING |
+		CAN_CTRLMODE_CC_LEN8_DLC;
 
 	feature = le32_to_cpu(bt_const.feature);
 	dev->feature = FIELD_GET(GS_CAN_FEATURE_MASK, feature);
@@ -1750,9 +1752,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 		}
 	}
 
-	if (feature & GS_CAN_FEATURE_BERR_REPORTING)
-		dev->can.ctrlmode_supported |= CAN_CTRLMODE_BERR_REPORTING;
-
 	if (feature & GS_CAN_FEATURE_GET_STATE)
 		dev->can.do_get_berr_counter = gs_usb_can_get_berr_counter;
 

-- 
2.53.0

