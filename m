Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972897;
	b=Bw6WiZS+6i7f4nEtKa49mWO1hMwxniklTjol9lj5Vmt/WCm7/bGJ/dbAsPw2nG4ZEKLW
	 42Jr+7XeCZuF+MioB6yR3ClPZhDnE8bXGo4pUxLtE5T9mp8N27MBXE9frmz9fz+635TlR
	 f7hYLy/M7nzlpCqpclyrujezJsIw2bRrYIhac/yI2o2HPQLBQIFNtajRf9LUqugmW31Jl
	 KARsFoucC4FmVIJQDPRP/5hKFP5ByiZyCjYiRu54WkQfMDSCh/7mAOnDqNCGsaoqw2ABJ
	 dsqTpDfnJo76P02TfVz8I5abF+CdQzWzNdYfOoOAOMtsvCTcb0Qyt+IZtw2J9rtvVnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=8PSB6n7hsCAbMKNwy5cIil2N1SAtYOc1rYJBN8NmWpg=;
	b=RckaqjACKCRMJJVrR6cEUAqWiGg+T7R7uK4ifex2dx4dLhMHFmBZ/l6Rgd1V15L8meHZ
	 0FOPfKvQ+gqEVP9Jw3jcT6FDDbgQVG7+YhY9a2Kumhlf6nRFr7EyJQ74ITKTzoXPFdzqT
	 HhEKF3I3RKMkNEcgSP0vHdFIlofUBWSbZF5lqRcdyFWpR26Wv2kJ3jUWUouVN+UsbajfQ
	 W87mDxe/pIkWwjI5ByddkDLiC27ndR3MnyLonISwsoLWPhK053qqkjzDuImqaduqC1Two
	 ZEOMlQzB9PjxkvM9RrGcaYLJhWCqKcG5cNFOcbZbIlQUvHYDXhAkipEg7b6ibQH4Xtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MpNTexYl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE563606A33B;
	Tue, 22 Dec 2026 20:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE563606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MpNTexYl
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 04C90201A2A;
	Tue, 22 Dec 2026 21:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8PSB6n7hsCAbMKNwy5cIil2N1SAtYOc1rYJBN8NmWpg=;
	b=MpNTexYloVIyITvGJxiZq2IJj7+4ZBnSdMeRFpkASnP9nQIZ8U/a+PMwskg8clhR7ll0P/
	uD/GGkNfTDp5hxTC3KmdPT/S6bcVXhq45vUqgBxMPvxzMwBVoNcGx7Q5IPejcxhALeQq0e
	/YyRM99/uJduhle5hvLYjxFQOKjE4WOE0S8FcGDPRqUotjvi8kyCi7n0IuDeHXU2IYG7Kz
	eHSu1LZbqIRBnMiqxUWnDkOx8KsLHCR/+KUhcbyEpWCMR8VFlExcSytvlXdgflTp9VGBOQ
	H0pDKbJ2HStquja6YVO78oXJsDteH71/G/N8KYLTLMPBt59ehn14XPaKl0p93Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972891; a=rsa-sha256;
	cv=none;
	b=f1hwnbdMdnZC5rwoNWE8gpy3R8xiBGB6XHwk5H+B4elb/M0haQGdUJqsFpszyl6PjAAXur
	1LMyYKiup7GaI8VrUtvRkja0uN3T52iyKGWkSfwZ5zwVdLC4kNNXuJXjeQsNEIU23WeTNB
	6od2c1n9BcTVMvAiES5O4TDFj733TCuez+0pTeT3OcXwGk0iv2dSkUXbwgEaZP+4Dv90G7
	dHbaLmTaXqGy16p6vXnjszPvrjvdT54jDkOpTfIIsHue+ko+H1qdOHgpviGQenhnwbNLRX
	TgOI8Gnepa+OYFNhky7ixaZjmsfQpeA+WQRrxnwIT1bHk1gtsqhyzF29Tsc2jQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8PSB6n7hsCAbMKNwy5cIil2N1SAtYOc1rYJBN8NmWpg=;
	b=N4XWtvytdv/4BPTN/wsMXZ9uYGLCYrtqZVDVOghqIHsbW+7GCljGGMzBPdTCs/Z7BiNAFR
	bmHDcf+pFfxuM1LADNMYeqTRTIn0ASSPiVuQL4Gr9WZTvLK8Qx4WnYfz9eLocU78NZsHyR
	cTiEIvksxNtliMcNpINlNkShbVQS3MTCsFhfHAjdVqJp6tWKHi+nWcoNbWVHGSgUK3uyP3
	nG7pA+sgvrswRtI1fOiA3wFPDGlONmT2wtEdUYak0fle+VZ9l7bip2tm7YDdEB8/kuRbi7
	DiLxtCKmIANQjA53Ia3CSKpneRAEGP5CVR9ma8Z7qOXzw7jLaKd55kQJe9XyQA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id B52CA381C69; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:49 +0100
Subject: [PATCH can-next v2 06/14] can: j1939: transport: do not complete a
 receive session before the data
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-6-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Ignore an EOMA while a receiving session has fewer packets than
announced.

j1939_xtp_rx_eoma_one() completes a receiving session on any EOMA, even
when no data packet has arrived. The kernel sends its EOMA only after
all packets have arrived (j1939_xtp_txnext_receiver()), and it receives
that EOMA back as a loopback frame. A bus frame with a local source
address takes the same path, because j1939_can_recv() sets
J1939_ECU_LOCAL_SRC for it.

A peer can send an ETP.CM_RTS and then an EOMA with a local source
address. A socket then receives a message of the announced size that no
node sent. The data is zeros, because commit eb96c5890792 ("can: j1939:
transport: j1939_session_fresh_new(): initialize receive buffer")
initializes the receive buffer.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- Check the packet count under the session lock from patch 1 (sashiko).
---
 net/can/j1939/transport.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index d8692756329a9c1781776ea6e4a6c133066b1265..f70f70a1e1f93133ec7e8933920a99f401246d92 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1518,6 +1518,18 @@ j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
+	/* The kernel sends its own EOMA only after every packet has
+	 * arrived (j1939_xtp_txnext_receiver()). A receiving session
+	 * completes on the loopback copy of it, but a bus frame with a
+	 * local source address also reaches this code.
+	 */
+	if (!session->transmission && session->pkt.rx < session->pkt.total) {
+		netdev_warn_once(session->priv->ndev, "%s: 0x%p: EOMA after %u of %u packets, ignored\n",
+				 __func__, session, session->pkt.rx,
+				 session->pkt.total);
+		goto out_unlock;
+	}
+
 	session->pkt.tx_acked = session->pkt.total;
 	j1939_session_timers_cancel_locked(session);
 	/* transmitted without problems */

-- 
2.47.3

