Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762100;
	b=QxC4Uu7bGSbgW85xLoe5q+jm0f+6GQIXwPoVpq5YTh+XrZ1hSa4fJdISKZfGvRdKhr5h
	 SelM52aWC5OX9OjQ1tvubchq6euw5XzULeiYjM9PaBLlUUCsM5PuCJb5+1AXCL3O6Dx7P
	 6hrNKwmdi6l/oeO2cEBafHKWbfQd/TILpS1YjC2NhQhfMxz+X3vXq1ZGGZUQsE6AEJxt/
	 vBdA1KkPcDvUeQgHnDzRyhK5jXbLceomAOgN/GpceZzyBw7lfjxcPt0FVcCle/ZJMBOD8
	 ViGHDhvbcR+xE/Bdtgc2LKgx+xGlYseMgzXZynjGr4KtHG6WHvwrcQWKe4swlaTguRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762100;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2iMT/wSyzyXfAZccQJUsELcC33DUvP81NpBGPknSP5w=;
	b=2Yj1xMq6UNc18/76fPGrGZxmTf1r4yaHQOQqEJAtEguYMzXA1SJAJNOHg8u/4o86zHAT
	 h2Dw103s2hdrSN1GMOfSDxI+9fUrk924OiVbJqU78ikv1KWH3MK0g8EYs+mpuTFpjSzG9
	 4C7NkHUY2GfFVvvzqgBXv5bNOQxj6d9Zh2vGbYCiFKSMQSqCjqGd38rfoLVr8AW5mOYXZ
	 9SADWjcpJtsMJeL+hw8bNUgzpUFBWhtYNBnDJIjebx/rVpyNmWOZa7voQhtQycSFLMrre
	 isj5Wwm3thoqJfAwVqrpmvLCuQjFN0y+13eDtl6aIyBPLauWoozP9NvkeO34YKYlKdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Z436mmrx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFE5606A6AE;
	Tue,  8 Dec 2026 20:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFE5606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Z436mmrx
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D248B2022EA;
	Tue, 08 Dec 2026 21:34:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762093;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2iMT/wSyzyXfAZccQJUsELcC33DUvP81NpBGPknSP5w=;
	b=Z436mmrxZWYaBu+z1aIP2BWJLjBD8xmzTIZCNXVUL9obhB7UuIRdVwKq5/QoO+oKUd7lnZ
	QDEs1X/zvUWv0hs9oKfWk4siuuJhpTIeRDE0x13eWqdV6wV/XvhNijdADAEGUL0+XsJB6I
	1HXlsYsn2Q7dCOfUMRww0lVUxqFaAA765vdvxr5XSfiYQN8Iczlw2nS9SwX+2LXODR8XCw
	vuUXKe6K1cGUUlYN3OUWcmb0xsbg8CkwskpRpRNNhEmkYslDMZG2q3B+tigXXrQXXp3mcP
	3fHaWC0ctw/ceLzaDeMYnKUgSXAseiYX33v+V2b3ierw7OaAhkLiEEY7bfaheQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762093;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2iMT/wSyzyXfAZccQJUsELcC33DUvP81NpBGPknSP5w=;
	b=NGbz7OotgYThCPffp2PX3dIIS2TX80AdS1jkHVJz98K/FPM/D7555PoXtX/yeG3MUyIQaY
	RXx6BSJOy8fW1aDRmCB1Qe2jvSYIEKVBl4gxm0hWi0YKfwvyz/PKYrmoQbOqRwgOY/HtyG
	QXPMvIyEYdpwjOvXucz6akuZBsJlLcAF1axwWmz8MCWHohQm5aM6EMVr2G5pRZmTezXMX/
	cJkS6sdWYlFLX+dMGbIftK+BBdsOzhvp6Oxp1SFpu5xgqU38QRCZVqT6Df/wcn5wXn43Ww
	GE2Yb4tEtqpcay8KJjBfMg+du01iRSa/aerDLE3fDsb52D+brSrCLvme2l9D2g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762093; a=rsa-sha256;
	cv=none;
	b=QepA5vcH4npjEP3WPNZKUSjlrV3FdSjXnExQMBrPuKVJ3vFkHj5M5swd/CRsRkjzVfX7h4
	YScYqi81B5E/ywlNIMcfpG7ahQuMLngD9eEROwIPFMv8JT1MeuBJ36LkbL45QRKD/7Yp43
	qj1InFOlCJQawauHi0EMxeYgpiW/1sXbhI0XTRqQltp6o/gS59l4gubRAglnoK4FHIE7VU
	YPAYicaj4O6ga0R1Bi8NTJUVLuKGgBydfTubeAfm4a6oJkNuE6sy4tN4CoN2hpPTmcuT5+
	bBtx37Y3j9jtwtWbCCTRhFQvIclP+27eoptBvFYUDslHd0t/MXpuU7HlSA3A/Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 25/33] can: isotp: check the data length of the last CF
Date: Tue,  8 Dec 2026 21:30:32 +0100
Message-ID: <20261208203310.3507667-26-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

A CF shorter than LL_DL is only allowed as last CF and therefore has to
carry all missing bytes of the PDU. But the missing bytes were compared
with the payload of a full CF. So a short CF without all missing bytes
was accepted and the reception continued with further CFs.

Drop a short CF when the missing PDU bytes exceed its possible payload
(cf->len - ae - N_PCI_SZ). Padding is still possible as it only
increases cf->len. isotp_rcv() ensures cf->len >= ae + N_PCI_SZ, so
the payload size can not underflow.

As only CFs that do not comply with ISO 15765-2 are affected and the
copied CF data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-16-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 3acbb806ebc5..66331b65819a 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -693,8 +693,10 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
 	/* CFs have usually the LL_DL length */
 	if (cf->len < so->rx.ll_dl) {
-		/* this is only allowed for the last CF */
-		if (so->rx.len - so->rx.idx > so->rx.ll_dl - ae - N_PCI_SZ)
+		/* only the last CF may be shorter: drop it when the
+		 * missing PDU bytes exceed its possible payload
+		 */
+		if (so->rx.len - so->rx.idx > cf->len - ae - N_PCI_SZ)
 			return 1;
 	}
 
-- 
2.53.0

