Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895143;
	b=J2Rg4pONTu3kWvQUkhrakrxV+3hLEuXi3SftdDtGTPaDGnYAi2UzNr9uXi19JBbNZXRf
	 wxGO8zNrPKZj0bct6ASAFOLF6cCbuW/z6cwZTK4B8rXw1MlFX6uXHQ+RhSHDf9TJHdeez
	 i5Ng4YRcvJ/vHsibUQIaezjrsUFeIq8LxS9Z2PhL6v3sQWLEOn6U7FZajW6g4LPABkRWW
	 BPIOf2tu9HGQ+7kJ6SKJv6XKb0kVR0SIuJ4g3pvHnCLzIImWB9fUZh2YpPd/0yAMZjlwb
	 wSiRoaMmnwbJWcq5sojKpYGjcGLI7vQqTSn6KXQiXbMTBtSThV1Hn4j8+QBkhZXh4JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895143;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cZZbo5CaNItJh/lPrEnU5ZUaRpwB2TEC/C+fwjYKECQ=;
	b=qD9vtDrmWw8JMmNKNMEny5H0viKg8SDM3TFw8Ngtk13GMGDuBU6ZBACNLDRFmbl1sIGT
	 aHUxi0NSyoUrkL8m/VolM30J4RGghOM7uFx3TVSCEbI2bvIJ3RNYM9FTmIt9pbcO1sTOi
	 CJLt6X8RkyHHXIF6VS7A8da5MQgnFHa3lCH97FZ/8WY4wSiEmbPe8BMfX6EqcmESMXJbP
	 4SV6U36AAGmpQjoEX9uGcI6uiwLxGd/n99B+n5+KW1rTFIU4P8DU/r9MeLFJfBAIVV1jx
	 Ick9HNnm9qfCOTWltt5BzRb4lN6jMdtOfJEYvzcUsOCorkfyN2zFhDMBfcDcelalYAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Cg6YiJr8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0077560A381A;
	Thu, 10 Dec 2026 09:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0077560A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Cg6YiJr8
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F0645205C91;
	Thu, 10 Dec 2026 10:32:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cZZbo5CaNItJh/lPrEnU5ZUaRpwB2TEC/C+fwjYKECQ=;
	b=Cg6YiJr81v3QWi7Rq8qrBvaXVAGq5oaiwzjiMVk34npGG0KylPRtVnsto/fE9Ppu1EGq8I
	to7h+SMexTR6SH2jD3YTq0aqJKBt3dg05AZcUEB1r+pzl1BGogt9fqEhIyNDmAk6mQdVFG
	XSkfprQRbbojdUhcta1GUdtAwMxSOJoi6+jGA99rlwglX4GUzk+tPUYoxYs9wpsMV9puqY
	DkXs5tsM0kTLGUu7ykguFqHLCPcm/sxjqRHI0fbs7SunNYbiHy7VNF0VUiAm+OoLFPhPlV
	i5GuJMhMNy1RwpWQuIWA7ePdwc1Iym1sKWJPX1P9bPVHo5IsTf652jGlTT5LQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cZZbo5CaNItJh/lPrEnU5ZUaRpwB2TEC/C+fwjYKECQ=;
	b=emGNQNY0f9k1brWCR78qXvog58/cpcyb2PsxWgooK3KbevUwrAzil62fnhclFtU0ULb3Xi
	UOIRYmlIYTGopzAdZatnGiWSpMK/ptkjLN6OLxCzWYRTGO/CBYnv5BPkEK2GiieftChEpl
	WTCryGGGZP50YLt+sVgwNcBHr4AFATASlD/qmBIpNHMUxOeZ9B9QOMIU1WlJnwqLM5e3xH
	/VIIjygrzNjDMPQgzAyrzVmANNd2oJFC8Ve+6KG5goObH1VWvs46o3QwFxGLoyY56JsXKY
	oFa/D1TscHRIr0ua5XTNj6nF6wJanadHKZ5Nf7oiIw0z8Sd8rdAnB5z6cV/sHg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895140; a=rsa-sha256;
	cv=none;
	b=cYJ8S6E6XV/O5pU4RjcnRy2vis/Qfvhl6O+Q/p9jr5M3S95fGm1L/iclqEPPrv23xL2wpE
	4tEKsKSUjGBOqBy7JBKnfZL9vrkzo+zo0rGef3+t2MLGw3eqYQLYsL8pgyFpWXHiVUeQOm
	CbZg93f8WEoyGOPgq1B0vsRrz9DCD7Y9yBXKmaLozcpBT3ehwC77R2PPoDQPeXKhNLFEBU
	3WqwxbmzYNM/DwHVD7XUFZbE0OqjlI4CKGkrGFibpnDYkOm1Ei5UyCVKWzD1KSGKVilBBw
	xpdd88AYTk4+bSgdLHX5U20zUFS/8LixZaE12l7vSKjSxSacGFnqdKsFg62xVw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 32/33] can: isotp: rename pointer in isotp_rcv() prototype
Date: Thu, 10 Dec 2026 10:28:04 +0100
Message-ID: <20261210093211.3771009-33-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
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

From: Oliver Hartkopp <socketcan@hartkopp.net>

Preparation for CAN XL support where a 'data' pointer is commonly used.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-23-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 06ff3a32f703..0dddc39f3ac2 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -778,9 +778,9 @@ static void isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 }
 
-static void isotp_rcv(struct sk_buff *skb, void *data)
+static void isotp_rcv(struct sk_buff *skb, void *skdata)
 {
-	struct sock *sk = (struct sock *)data;
+	struct sock *sk = (struct sock *)skdata;
 	struct isotp_sock *so = isotp_sk(sk);
 	struct canfd_frame *cf;
 	int ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
-- 
2.53.0

