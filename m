Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972897;
	b=kxndnV6yPUhZfi9MfYN5/D9toNGNUMMzMq8C/sfGtt8M+taBR7Q/5k/gvijOjFSdaX0a
	 1mvxVS6ZLrmhKHfyfKJI2gAZJm308fqHHG/tzcFz7AH1Goubwyr1exUNjQ6cjupzaPxr5
	 LjBqEYcOrbYjK+OeypWeHnLFj+fUwGg9aZ+ERa3mhSZFsz7kqrE66LL1jcAYbnS6PYZVF
	 S2kxzQ1/V0oYvnIPnsmkxjVWzFgAkBXC3Fs1s9+GSNDJeP7m1h1hj8xmIny8Dsr6WGaS9
	 +Kam8xH/u6FUswltiCtuATbutYFOiXh3MrfPSzd48z/QMg/omldYkmbRTpri+M55IIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=UVfZXV3BQtfa6SgtuvxtLBklklvGg9SbGEHAfOywh94=;
	b=keuhGHSHOdfKgXVu3JpLxIX416iG2mtw/G/8dxcN5v5AfHapAckUyfuYuIjX53y/9vXq
	 XshG/93IETWErabvQcHy7A+Knf6EgvoGJrtwQCXsYA0cgQF5z8q3P4rYhD6KWOuVZ59SI
	 cl9sp1y80mF73/R0FbgOyYEG3Cd/SVTxTMD39QABWgJsQDFBjUhReWV0w95RJhyGiozfA
	 HyqXsHiutFettF27dFY5O4CpP4lyLXsHXnn+wiZ5+uKdk0uzJRbHR6/tVg0Fl1oJgn7tV
	 BIVhOweDDlrTDw7YBhhVFovenEDKjBR1fKiiQOJj4ROHMEjl7zoMmmWOS3Y7SPqAoiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZYAEm1L7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE540606A339;
	Tue, 22 Dec 2026 20:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE540606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZYAEm1L7
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 009472018D4;
	Tue, 22 Dec 2026 21:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UVfZXV3BQtfa6SgtuvxtLBklklvGg9SbGEHAfOywh94=;
	b=ZYAEm1L7UR/ng1tA3pnBM2kMBI4GX5LWaV08hqXigsTFFiLzvwue5BgOl8yMM+rEp2E9kG
	WSQjMVw1hcOZ4xEM4G5ezdQAtBHmBNe1++m9sD0GLorVAJovCmLpQDIQy224sYlk7IpUij
	+zWygg9ByOpKnnSc85UJ5ll6RvjKHnCOYYNtF57MzgPROnOH6DIJ434iFViNDC2Ni9w3WH
	Qw7k/MUNCWvWIjbu/HGtjC8kuNzyHgkU2ZGe3NeDJ3KKw90R+T9h5jwPniQ2qw8ktpV9oo
	CnOM6MC0QZoxEiLMv7ToBsCXG6NHZkUfQCxG9ia5Az7jiez1KA2538qmWvKLkg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972891; a=rsa-sha256;
	cv=none;
	b=REagj8u11iHAbePWuq3K/zCSTI3S5qhappEgD9eMYVOy7Ooq6Vs2aR+g/dauSwfY1GkmR9
	/npf/wOCm6yH79+PGIfcxSsMSlU4D/MyUI/MDQK7hU8zIUjxXfdndeIL5KGuYUEe/i4E0b
	jYHy7aAB8tuQhKkI8mlGw4nu6EEaJ1+EP3+DGG5Og2DGnGr8BqS1wUuq9Pig6yZZOZLZvQ
	xOYj9Ytw8YDyrn8uHqCvBdSJW5yG64tM0lf/y88vqiXwtejNeXYAHFuKm59W3voe85+MpI
	LUmmitbrHBfsSVk+MhjFIKBBqnowbzUItlYqIAGNmNQ8QaNzyoeF4lm5jR1bIw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UVfZXV3BQtfa6SgtuvxtLBklklvGg9SbGEHAfOywh94=;
	b=VhJz6kPx8tPTOF8ahfoCoxB6I3E9wSMUXa9NugEjMI8cQ4GJVgkiRIjGHLEmjmMKlXE47Q
	6Bssq4ZkCpNX90cqWnSuXE7go8SBTmRYhbqYaOE49Gg9yhkylYnOkvQ3UsAunD/xuIyWrl
	3WF1BZH0EVnIwG9NI4E6phjelYtQeAbooAyTr8c1snQAR0eOXRODTWXNaVLXbG2DKOnIHl
	IZWBZn/2aTFwRofRH9N2khWWDq/rmbe2QHt/DfNVYX1efQPvfdpKkQh3OwMIq+/fsprMiA
	nt1nBmQ4OPLqyjTGTHzWep5q/4GkLQTphuzXIl2NJyjq+jSVIUihxEz6NAdtOA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id B35A038199E; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:48 +0100
Subject: [PATCH can-next v2 05/14] can: j1939: transport: abort a TP
 receive session with a wrong packet count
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-5-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Do not create a receive session when the total packet count of a
TP.CM_RTS or TP.CM_BAM does not fit the message size. Abort an RTS with
reason 250, which the kernel uses for a reason the standard does not
list.

Every DT packet but the last carries 7 bytes (ISO 11783-3:2014, 5.10.2),
so the size fixes the packet count. j1939_xtp_rx_rts_session_new() took
the count without checking it and only logged "strange total". A peer
that announces a 100 byte message in 2 packets ends the session after 2
DT frames. The socket then gets 100 bytes, but only 14 came from the
bus.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2. Addresses the TP packet count report on v1 patch 1 (sashiko).
---
 net/can/j1939/transport.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 92fbc2eebe9320277d957f3fb7fdd910ff78662b..d8692756329a9c1781776ea6e4a6c133066b1265 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1764,6 +1764,8 @@ j1939_session *j1939_xtp_rx_rts_session_new(struct j1939_priv *priv,
 			abort = J1939_XTP_ABORT_RESOURCE;
 		else if (len < J1939_MIN_TP_PACKET_SIZE)
 			abort = J1939_XTP_ABORT_FAULT;
+		else if (dat[3] != (len + 6) / 7)
+			abort = J1939_XTP_ABORT_OTHER;
 	}
 
 	if (abort != J1939_XTP_NO_ABORT) {
@@ -1781,14 +1783,8 @@ j1939_session *j1939_xtp_rx_rts_session_new(struct j1939_priv *priv,
 	/* initialize the control buffer: plain copy */
 	session->pkt.total = (len + 6) / 7;
 	session->pkt.block = 0xff;
-	if (skcb.addr.type != J1939_ETP) {
-		if (dat[3] != session->pkt.total)
-			netdev_alert(priv->ndev, "%s: 0x%p: strange total, %u != %u\n",
-				     __func__, session, session->pkt.total,
-				     dat[3]);
-		session->pkt.total = dat[3];
+	if (skcb.addr.type != J1939_ETP)
 		session->pkt.block = min(dat[3], dat[4]);
-	}
 
 	session->pkt.rx = 0;
 	session->pkt.tx = 0;

-- 
2.47.3

