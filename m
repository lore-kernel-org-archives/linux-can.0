Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762056;
	b=zF/LOlA5dlkk/+UQ1SiH9LaxaQ3BlQhZ+oHqgpY8zGcyTkbLbG+WTObiSetc3VidJ2Ji
	 LMHLyVu8D9SFXZGniqigpwAXTL14mwOmJhpDHDxBo0RUqbplYqF2XlOG5xmSqm2XKdUCM
	 /nOWCz8aNWms0mUh0m6VPw6mN7jDWxgl6Smc6sly8gLCxDyJDCBEM2q3OkyxsHp3fTit8
	 YAiC33SvoDP6S/c4EB/wnFiUAfduMisnkLS1eEP2f70WIaVX42wamUHyFRbGFN31tObMG
	 9SNmzgztS/QKF+/G+FT7eq4Gt8b5B0+W07MeO19iLPuUeA0q8cx8tBkI0LsG8fDl/Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762056;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LEG/rR+AHWW8mfMMlBGA19J9hubYR9xD8GecVHh4mpw=;
	b=CjVEhySLjcX/TstMpdmBiEbCuPQ0H4OIel2YwA1I8VU5eV0jcNy0AuD1nIzUOlIGvbud
	 L7MIMzqiVnml1IFKep/vMN42Cq+YY/dsN74GxprHrg04/eqxTvXkNxnbjVl6B0RHt/bIF
	 2enkpRQKz1e9ZmhyJqMimM81lZ9uCIDNmvxpYLo/SklexTfJMm1Bbw0CZ85+QAlGqNzH1
	 WdNhXLLhF0Q7Xo59Q5mRNdpwiFX6cQbgKntWJrKTihpBG1bt/ELv1g/M3EpKvxpIPpDcr
	 cugWooIm/2cD2MrKVklTYnju8vGiZaH8ANIC4ZS3J47tf1LSLmzvyeORNQ/IQ3oTi0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K7OcuqqQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E71606A32F;
	Tue,  8 Dec 2026 20:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E71606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K7OcuqqQ
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 45924202155;
	Tue, 08 Dec 2026 21:34:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LEG/rR+AHWW8mfMMlBGA19J9hubYR9xD8GecVHh4mpw=;
	b=K7OcuqqQ2WVXgmR5Y0gQmZzwZlH+i7aQxZoaHac8ITQ/uy1dBctoKV4MeqaPjP09GjIpg5
	07oI3ucAdaWNm2p05leqaxTUSpWxRQ6dvlGFxYWLUqaqpTqKII9vR7QgeHw0AVKDpE/+cl
	ASf1OiyugqObkQz3qRT/q8mk8ByoFS8EZ6VFtj8KTY72MYVCAJILqyAUQ3IzpSNXad6mOm
	+WcKGq/vYBQgJSkZ3EegbDJXz/j+ice/B1wP3oH+chfn+vl8mgAJTyV646CYZ4g30qjZof
	oSBx7fyTfSVDhmK/IhXNzliLsk3rEp9NXdBHqX72Tlaua6ok4PJx6lNi0PCwlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LEG/rR+AHWW8mfMMlBGA19J9hubYR9xD8GecVHh4mpw=;
	b=SPqcR5K3lU9nZWOafi7p9zq9hSD4YszN9vhhJxL/9Mc+5kXmgzwY6Nbj8bzQcDEIeRvU4j
	FMaIVm6MDjwaazmpLwmija99v1CquGMr6G4KVPrZk0wHRL+q8YPBKKzIeRjkzCogTxxwYn
	gTfPfDRBcfUYROMhIgMRO+SHKOYSD312+gmV16AGtHljqGgpOZ8pgdzxd2ZJeZERa8CgjA
	pgJ444WaaAfBq7e4tuP9wg3tKOVmRXLq5t9jbuhlOYJkZbZsW7NphRr3BkZpFmW2HGhGPb
	TZsWK78srzSRF2FNIlJT2bu1ZEly97QORJftmo9pyg4oeTDjqngxSQcOTaZNGw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762050; a=rsa-sha256;
	cv=none;
	b=R9unk+H77ZBLh8x6gvohAvO7h25097Abst8AWExw0AZUoIjxBTqeAEBolSjuKTplJIllOI
	qxHT0Z2CdDniphuY4Lu/s6yCIWAFnBRJCwG6FSn8cF/OzIs35X6c4nHsc2zNn6ZLbsDiNV
	7hOFdsw6fi9MdyQnZRWworV5ofCM5K/0yt5lp7qMmzfTRThVz3wgcilxDIuN6nAZ3eRwHb
	CeHi2TaqK3hVcDeBgYTaF794+r0iYEFQ+YnOpghzPd6zggaHeZptZEpO/AxmTlLB271UZP
	qmZ0mPi3hRP/94hJ8wgIqLp812+bH+811bY2T4FLlt59vXLXhNYVAgCF0/mbwA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 15/33] can: isotp: add the frame transmission time to the CF broadcast gap
Date: Tue,  8 Dec 2026 21:30:22 +0100
Message-ID: <20261208203310.3507667-16-mkl@pengutronix.de>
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

With flow control the gap between the consecutive frames is the frame
transmission time (N_As) plus the minimum separation time (N_Cs). N_Cs is
the STmin value from the received FC or the value of the
CAN_ISOTP_TX_STMIN socket option when the CAN_ISOTP_FORCE_TXSTMIN flag is
set.

In CAN_ISOTP_CF_BROADCAST mode there is no FC and the gap is set in
isotp_sendmsg(). With the CAN_ISOTP_FORCE_TXSTMIN flag only the value of
the CAN_ISOTP_TX_STMIN socket option is used and the frame transmission
time is missing.

Add the frame transmission time to the CF broadcast gap in both cases
like in the flow control mode and document the gap in iso15765-2.rst.

This aligns the CF gap of the CAN_ISOTP_CF_BROADCAST mode with the
ISO 15765-2 behaviour and is no bug fix.

Additionally fix the unit of the values of the CAN_ISOTP_TX_STMIN and
CAN_ISOTP_RX_STMIN socket options in iso15765-2.rst. Both values are
handled in nanoseconds by the implementation, as documented in isotp.h.
As the uAPI header isotp.h has always documented the stmin values in
nanoseconds, there is no Fixes tag for the documentation.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Fixes: 9f39d36530e5 ("can: isotp: add support for transmission without flow control")
Fixes: 67711e04254c ("Documentation: networking: document ISO 15765-2")
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-6-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 Documentation/networking/iso15765-2.rst | 9 ++++++---
 net/can/isotp.c                         | 8 ++++----
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 37ebb2c417cb..badcd16c070b 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -199,7 +199,10 @@ where the ``can_isotp_options`` structure has the following contents:
     specified alongside ``CAN_ISOTP_CF_BROADCAST``).
 
   * ``CAN_ISOTP_CF_BROADCAST``: use 1-to-N transmission without flow control
-    (cannot be specified alongside ``CAN_ISOTP_SF_BROADCAST``).
+    (cannot be specified alongside ``CAN_ISOTP_SF_BROADCAST``). The gap
+    between the consecutive frames is ``frame_txtime`` plus the value of the
+    ``CAN_ISOTP_TX_STMIN`` socket option when the ``CAN_ISOTP_FORCE_TXSTMIN``
+    flag is set.
     NOTE: this is not covered by the ISO 15765-2 standard.
 
   * ``CAN_ISOTP_DYN_FC_PARMS``: enable dynamic update of flow control
@@ -286,7 +289,7 @@ Transmission stmin
 ~~~~~~~~~~~~~~~~~~
 
 The transmission minimum separation time (stmin) can be forced using the
-``CAN_ISOTP_TX_STMIN`` optname and providing an stmin value in microseconds as
+``CAN_ISOTP_TX_STMIN`` optname and providing an stmin value in nanoseconds as
 a 32bit unsigned integer; this will overwrite the value sent by the receiver in
 flow control frames:
 
@@ -299,7 +302,7 @@ Reception stmin
 ~~~~~~~~~~~~~~~
 
 The reception minimum separation time (stmin) can be forced using the
-``CAN_ISOTP_RX_STMIN`` optname and providing an stmin value in microseconds as
+``CAN_ISOTP_RX_STMIN`` optname and providing an stmin value in nanoseconds as
 a 32bit unsigned integer; received Consecutive Frames (CF) which timestamps
 differ less than this value will be ignored:
 
diff --git a/net/can/isotp.c b/net/can/isotp.c
index b81a795524e7..e10f4f7bf711 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1292,11 +1292,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		isotp_create_fframe(cf, so, ae);
 
 		if (isotp_bc_flags(so) == CAN_ISOTP_CF_BROADCAST) {
-			/* set timer for FC-less operation (STmin = 0) */
+			/* set timer for FC-less operation (N_As + N_Cs) */
+			so->tx_gap = ktime_set(0, so->frame_txtime);
 			if (so->opt.flags & CAN_ISOTP_FORCE_TXSTMIN)
-				so->tx_gap = ktime_set(0, so->force_tx_stmin);
-			else
-				so->tx_gap = ktime_set(0, so->frame_txtime);
+				so->tx_gap = ktime_add_ns(so->tx_gap,
+							  so->force_tx_stmin);
 
 			/* disable wait for FCs due to activated block size */
 			so->txfc.bs = 0;
-- 
2.53.0

