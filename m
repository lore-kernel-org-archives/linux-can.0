Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972897;
	b=gqDIBftinVT3tcoWdo+0VrdxIFRYzFqK+MlIN8JnwIq2JUbDwTj8R4w9goHGGshxOzkT
	 Y2bk6SrsClfK+xZa57wrsIFyrvy6ax59PNbRI9q6iAVgIh18IvmqWrYaBaIH3vyzGRYkN
	 CSPqRhiCpEkuqS1OeOYvvryyI506e2M8WwTtQ0vFxHOAP8xs0ZOXaTqVZoR2lhBDV2EVE
	 KX8yKDz9kxF1AySX73IT1kRHpxqUfGtNE1vQqgXYP7eW7Pt4r67H+Zq5mjUAT7q2kNmwY
	 LZ89/jS/118CQRattqfgy3RUu8XXtuQax6hsgrOxoVHCIaR9UmUp+FijNv5FShCth1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=6DZM/8HW+fUGaCuWzSAxAj/r19Q2Lxci88ArwqNo91o=;
	b=qCjpeniMXlSeYGFMkm/EBEDz/0I1BlgSjqQE01DwOueOvyu5xFtpn0m9S3BcKG0omPnU
	 TVL/N0ZQxyj1ApwGzExnIuxVCy8Etbg6PmdXWUqM845Xzho/8UuVXmZsjIE3NdWWTLMze
	 cJ7ineTstZyDnMuiAXGQERPzevz4hGT5yrsv+W8pISN1pC5HAU/poRl3JT7MNslH2mn51
	 TCWCGfPyahEGV6GSaaaN7ufv56t5FBGVlII03ISDqEMQmiMcbSHdr26hA9DtZ/lUu3+Qc
	 /qs1pDkeyNV/MczCroTAeS59baM2pM+vptECrFphPnxCaYlXt1F1dBJ4BS8yaYl37ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fhFT7jX8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FAC606A31A;
	Tue, 22 Dec 2026 20:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fhFT7jX8
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 18F45205C91;
	Tue, 22 Dec 2026 21:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6DZM/8HW+fUGaCuWzSAxAj/r19Q2Lxci88ArwqNo91o=;
	b=fhFT7jX8uqLKK3P8z59EvogkwfecE7coJn0OuZF4Vl37HO+l2j3rKhf3m9Z97JxIsd1YUa
	2ssZsCBm58lE1Zkfx0c4/OTVZcBXAhQvT4PYu6JVipmSgd5P8mz6ctN+VpQvAme+rCKaBe
	P+AOZtAA92ujWZDGQUxx/QY/cpSIbtk/DQmHNFh7Faq06Z1oBx8Abq1/SAVxa2AESOuj7y
	idV2kj8DxwdNuLlU5ihqp9vdIJfHu8Nd9oU0Mk2kgJ4SqL+XswA12C6QZco6VBooWVwbCq
	i4/Jac+bgnbVKQ8wSMmH7hn/OkRJbh6JC47JclrkBlA+YZvJni6R8RllmdnQyg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972891; a=rsa-sha256;
	cv=none;
	b=YT+a+IdNiRNMRbJkgOZoxOYj/qEwvjxF0S1dQWMsJJG60Sp4gh9m0+SZn/pM/Ie8nvu883
	LSV1s4h3FQ/7VCYDV3cXJRlE+aLzokWP2xn6IVOmmDvLcn1qzDlXBR8wfCWTr5idrYdIWc
	zytMJjMKEp9JaQ6INXGXgTwfUmUTB8m2BkW++btFS8FHYeyomAununIk0mlKaZLoahX/cg
	4w3txnOLA0L78jpy9N5xgLZcT4bHLRW2a5SohvuKpSCUXnFO+AiZIXKx78q67XEHoKTnJq
	srlICQsCCT3q082fQ34Li+m1Tc3Y8cZ01sFvGFIKIflz9xET4Y0pEdYRrnSJ8A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6DZM/8HW+fUGaCuWzSAxAj/r19Q2Lxci88ArwqNo91o=;
	b=AUWuueqRD/xKb/e1IzoQdaNieKFdVYC0jS4nv8yeZp1sN901Je+c5KJC8uczoCcZpLM72x
	ZKh/QbVhnGjcGL3UXRycCDiZCk7pMC1qCwg7kpJJHtjjcVE3qMkcNmKBLRRVM/ncrTi6C1
	quOfoD9SayaDMpWElASe3+Vu4UB00bIMJOhJmNsk2O45G6JQRL3XfxshEswyQT/s+lRRSH
	v7w4kyeS2C+wbdy6x5NC83hFgXfC4MbsT+pGX20/8ko1tZFpl5ffup8fFVCpFq5kTzDEy7
	5v+CUMSF57+KTa1Iu0k39mevErkpaq97t2zUnRiVIzoW1Ia5n3SGp2btxXUAfQ==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id BA9E5381F8F; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:52 +0100
Subject: [PATCH can-next v2 09/14] can: j1939: transport: set up the
 receive block when the CTS is sent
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-9-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Set up the next receive block when the CTS is sent, not when its echo
comes back. The echo then only restarts the T2 timer, which runs from
the time the CTS was on the bus (ISO 11783-3:2014, 5.10.3.6).

A CAN controller can deliver the echo of a CTS after frames that arrived
later. The first DT of the block then found the session still waiting
for the CTS, or the late echo undid an ETP.CM_DPO, and the next DT made
the kernel abort the session.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2.
---
 net/can/j1939/transport.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index c220f27a97637a4378ad5c51d07f0cb460a39126..abf01db7a7da1fab91351ac1a75cd65d6337db00 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1037,6 +1037,11 @@ static int j1939_session_tx_cts(struct j1939_session *session)
 	if (ret < 0)
 		return ret;
 
+	session->pkt.tx_acked = session->pkt.rx;
+	session->pkt.last = session->pkt.rx + len;
+	session->pkt.tx = session->pkt.tx_acked;
+	session->last_cmd = dat[0];
+
 	if (len)
 		/* only mark cts done when len is set */
 		session->last_txcmd = dat[0];
@@ -1576,6 +1581,13 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
 	if (j1939_session_aborted(session))
 		goto out_unlock;
 
+	if (!session->transmission) {
+		/* T2 runs from the time our CTS was on the bus */
+		if (session->last_cmd == dat[0])
+			j1939_tp_set_rxtimeout(session, 1250);
+		goto out_unlock;
+	}
+
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
 	if (session->last_cmd == dat[0]) {
@@ -1606,13 +1618,10 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
 	session->last_cmd = dat[0];
 	if (dat[1]) {
 		j1939_tp_set_rxtimeout(session, 1250);
-		if (session->transmission) {
-			if (session->pkt.tx_acked)
-				j1939_sk_errqueue(session,
-						  J1939_ERRQUEUE_TX_SCHED);
-			j1939_session_txtimer_cancel(session);
-			j1939_session_txtimer_start(session, 0);
-		}
+		if (session->pkt.tx_acked)
+			j1939_sk_errqueue(session, J1939_ERRQUEUE_TX_SCHED);
+		j1939_session_txtimer_cancel(session);
+		j1939_session_txtimer_start(session, 0);
 	} else {
 		/* CTS(0) */
 		j1939_tp_set_rxtimeout(session, 550);

-- 
2.47.3

