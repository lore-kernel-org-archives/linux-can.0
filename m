Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604345;
	b=K/79jQJXCGD9jcimr2awUPo1XyWF+/QzLPqSv5tL+MvWfNlzb07PmOl4lPgr3w/+DNri
	 Eq8ujKOIB+Q1Ptitx003XMs+IN9Hegpnq7JAGASwY/IAHbZgotZEycx1DECAwGtS9MwRs
	 E7W3Ir/9IxIY7xcbHxIkL2Q5qo4msXnDYTmtCxkDxxFnQH74daag+UPOmOaUmvRQdRUdr
	 lz3TbSNlaIIcQYuOQp+d+n16rHCJZhslTFSNC2IoRGaLJyypB+df8MxfPKIe7clAcziO6
	 YkshROIkd41/L9Cp4NvQrN//qfchOeDVfw705yU8azWnEeMOkjiatPICQjwzuVlEdZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604345;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EG/5CbAkbO7PkB+46rjcZJX3+ottrFw4plJMKws+W7s=;
	b=Ir9Geyf2JAcvSPWaRQ8z3nX5z3yviiat+hJCDKjQFmfpol9OSodhniuGM5BTYwvUof46
	 zLuud/a/DAFBAhwYsGZHQGLq8kvLhxVNdadlXnqW8JFnh44N+1vPx7L++maj7MMnskNcd
	 oLcUQbmLJMBLCueQZpW1CUnHrTqrJVk1rYQRpM2e9bR+HSHOQuhjXjlUJYg4wqK3HRiJj
	 JUQ2StUU08Ln4FgdumZ7HmpJXfyeqS66O3BC7y3HMflQJbs2QjrbJ4a4FdeTaupKg/+fn
	 6fMm2pflmr+EBd89TzI6w5ewHkGTgUkiHf88LNTGe/VSB9T1DhQISKKboaXA6ynsTaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aqHRRsiY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CA4606A689;
	Fri, 18 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CA4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aqHRRsiY
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CC557201223;
	Fri, 18 Dec 2026 15:32:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604338;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EG/5CbAkbO7PkB+46rjcZJX3+ottrFw4plJMKws+W7s=;
	b=aqHRRsiYCfpO9Yo6v0AydpGqV/enc8wrmlp7V4xIOX51AoJYsk4SDgwWKjzjjbS3IAsXdL
	yzOry6CsddnbRFTeknUXTmL3MUBrR0qNqGSpCn5Ry0oobyjkq9sV+D+Vt231zvWjWkM0Fn
	MMbR9eL5uU3Az+9SuiD7h8EzootDDfbgiGh7tLBkqxNgJUqU2yqqcLAThVW5MtOtonUmsp
	rD4CMahYZicTPoKTuvNQl1ldNhnHd3cpAX2f1U2zQcSCGcRZd53BmTb9JHaJVZKOsJYQHY
	99yUoCZtzLMXPekvc/4dG1Y1CYtdprZs6wsswHyJhYRIsGpDceGiuvdNrJZ/vA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604338; a=rsa-sha256;
	cv=none;
	b=Qr/qBpk0T3XcXZJ1ci0/pR4a+I9oXTdTtUcmzfHBCfptF7yyxML8bgOJFAB9nPTHW3aPLl
	uRXf2GanIDG8IfO8erVERtXIfei1skex0lhQ1x8zZBTVdNoblrgYtMTaliZSW2d9ZkwUMk
	yw9/TiJVcZ/ORh60qc6NrdMschSPD1kzSoI0jhkR2ac9eQrykFERAaOfaXhbU7GwPpdyuA
	hgdf4Pb5i4bTjWIvgw/U88h3HmURY+stJyJnpHH22hipzai9fhNps8dWfLyTUlypkEIdHQ
	TmEMgl3YWj1SoY7dDbki/wAzYHTG8VLIxSq9f8wA3jvJyxy6/+75DRHwqsNoeA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604338;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EG/5CbAkbO7PkB+46rjcZJX3+ottrFw4plJMKws+W7s=;
	b=FAz8wgTzqKwfKpRUaxZCFpcYEilGKfxARYbamA64e0qVyIp+mOKBcGBM1iG7BcY5+DDe0O
	CCCWQ1M4qkGnkQaQur5/UHFUzvdcWQ6WyN14RN6C2w7wZ4URXfdpsoDBzuM0I2niowECBr
	T69P1oU9tHj9Mi9vEWIsejiB300yWlovEUVKmqwHcGLXdN2An/7B0m/abEESH1cDSAsvHQ
	snuHIOIy8HzBdFNEn5pINMyCIYh8xBoGs3k9MRp8P1e60T0ScEGoMrE45uTirsXTB5Ee8v
	SJV/h5Gkr+vIWUTLN3gB/6LOnT3AQhbV4HdyGbnR0/pw7sZed5CJfh6+wfHYMg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Xu Rao <raoxu@uniontech.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 6/8] can: bcm: Document cyclic transmission failures
Date: Fri, 18 Dec 2026 15:19:11 +0100
Message-ID: <20261218143146.824403-7-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218143146.824403-1-mkl@pengutronix.de>
References: <20261218143146.824403-1-mkl@pengutronix.de>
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

From: Xu Rao <raoxu@uniontech.com>

The CAN broadcast manager continues its configured cyclic transmission
schedule even when a CAN frame cannot be passed to the configured
network interface.

Such failures are not reported to user space. The failed transmission
is not retried by the broadcast manager, the timing remains unchanged,
and a non-zero count is decremented.

As a result, a TX_EXPIRED notification requested with TX_COUNTEVT
indicates that the configured transmissions at ival1 have been
processed, not that they were successfully sent.

Document this behavior to prevent applications from treating TX_EXPIRED
as confirmation of successful transmission.

Suggested-by: Oliver Hartkopp <socketcan@hartkopp.net>
Signed-off-by: Xu Rao <raoxu@uniontech.com>
Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/75785AF83A9D9B09+20261118091938.3365557-1-raoxu@uniontech.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 Documentation/networking/can.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/networking/can.rst b/Documentation/networking/can.rst
index 51bc70748f75..d6289851fc4a 100644
--- a/Documentation/networking/can.rst
+++ b/Documentation/networking/can.rst
@@ -892,6 +892,15 @@ only one timer is needed 'count' is set to zero and only 'ival2' is used.
 When SET_TIMER and START_TIMER flag were set the timers are activated.
 The timer values can be altered at runtime when only SET_TIMER is set.
 
+If a CAN frame cannot be passed to the configured CAN network interface
+(e.g. due to a full transmit queue or the interface being down), this
+failure is not reported to user space. The transmission sequence
+continues as configured: the frame is not retried by the broadcast
+manager, the timing remains unchanged, and a non-zero ``count`` is
+decremented anyway. Therefore, a ``TX_EXPIRED`` notification (requested
+with ``TX_COUNTEVT``) only indicates that the ``count`` transmissions
+at ``ival1`` have been processed, not that they were successfully sent.
+
 
 Broadcast Manager message sequence transmission
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-- 
2.53.0

