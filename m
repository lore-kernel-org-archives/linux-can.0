Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044938;
	b=Me9QXLQQrbFgMTqZZsmoq6q7Kq1RLHh5im+z/G9ubb5sLKNRAimDg48KmDJBPgQ/A8iM
	 p2v9QeoFgJvW5n2qc+ZpHZlRO+2GesmUAZfB++Q9x3/1R4v1aTWBHsXipRHJYvysHDNla
	 Fjdmp0Ms/Z/M/cury9SwjDQjs76T/A9PW1+0gGXO+BzwgylqIQl6fw413nkQ8RmmHnVQF
	 Q3Tt8fdOZgeqa+bEA0PuHXlU2lQUFglVfbqyIorNzc1Yo4/Ev5ptqQe0B11MtihS6kEI4
	 vdJ4XyhENbGmI5tYgnD5Up8vVymSWu4GzNqmjDYCJICy6GYoGicGUO4rf5t0plKRYQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044938;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
	b=zuh9yg+gGja+pp9YM6LPY/bpAnK0lG58hnnc9sLOzQJlfMpYyBLpJlbeDMcks7QB8ecm
	 ycvNlcn+6zO8z05ZwlyevEIRFezcwtU6JDRlCQqx5kndpRg512RQymQFRatsNu8mYgETd
	 RSY3F7hXFBvsZC3pukm1j+lHGCTUaPJjDlOh+cdtE9gfT9+XATnc/Kv/+Jpusi45cEQCc
	 jI6sDfExq4OIT3dhzeus3OARMLI+B1KtTDkMjHWy+Lb8V55BM6y+T8Phhcr52waox8pqa
	 mQwaZkbT52xX1FliSzX3huMWN2sj2P1xBAV8W4cmZsPWj3/bzRQV6bKAcNFAscV2k+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=s8z27YrS;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lePnBlVs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC380606A6A8
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC380606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=s8z27YrS;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lePnBlVs
ARC-Seal: i=1; a=rsa-sha256; t=1796044929; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=r//JN99BnvZBGdR94OhtbWondFIn8IeKMgpcMl4TTRCbAK/9ojBLBMgnxp26YjLBre
    5Qz7KLPeaTk9B0wS5KBX3D8sEBY6E0jrhkcdtjYFNzjYjQotjZ/uCj6MzcQ7/5ZOLoFV
    +EqGTu6+VUiCWMEJZpleSOhGASmdZfuEbYMPtjoMcSoJm2MKRVxJbNZrZ7e8l44kxXPn
    tG3xSn3PyTiT4uwv/cjoiznflqI3V9azJl7i802We1jJeE38Q5LQBhJ0FkQva6/XJr2i
    LFJWp7olaAq/q7CWIE4DAUP9rcdzBZzJYhY38jTrmOSw7nNvG8je0wpIp0uWHi/BPj5C
    UY+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
    b=TlwW6nyK6E/Vyrf4HtkheekdtyDQiHu4Nq/PxGOoJwc/ECLksnNi5+2yCJRaCBvetj
    qypg02S+LYVX6W5OMO97qap9OLpWUgBX8mMeM9Tz1jXN/4yGhSmz4Pe4nEetHoRA9fa+
    qeO/O+aew132HNjybT0NLsMPR68qRLVkVITPQw3AE+lS6PWV+V5VOPRVsoiP9j4RGX50
    5Yvq3i3M1fC+PhyGv6qo5MjG/tSfFXLDo9BJeuakEbJUQXddx5rsKSXVTMB0Agvu8vCW
    gwaBZqM131os3tW6Dd8VKcXa9xvs62hltCNAaine1m+5I8kqYcPnBU6BYtM2rAERXsOy
    AH6A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
    b=s8z27YrSGqxo4nK4isx8LGBuRpw+ZwVKnH2UAOpqvju9FWptLOZ/BcntLHeiJomIes
    EJwDEAfgBkM9IEGF2Kuw70YWcjy+28n/REBdfYLbccLAzACWMQB83+EVKUO3u+UQuThR
    AEgRWx0yRXN2Pubrqex0svP5TMOHT69BmVZ0x9wEZ95Rea9t6wozB4Dr+rqlnT79coW0
    m3Cc4VgWzLEI0n4bko2l9f+S9fGuibm8N+i4GQ5bPAkbT5y9bcUnzO1OAI8cA11ezjYd
    vcLB7PoJwZDTMtUQ3fIZPPlQYvYJowib4uFBNsJxk/Wy5GnfD57vtRJnqFqZmgYaKmAb
    PzWg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
    b=lePnBlVsmdzrvgZPWRwa92HK676TUVbP2X4UFFs8QK/z4c8UAvVaMkAs+yKfhudlR0
    HlXN3MdR67QYlp7a9ABg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDM97Uj
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:09 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:09 +0100
Subject: [PATCH can-next v3 06/23] can: isotp: add the frame transmission
 time to the CF broadcast gap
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-6-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=4165;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=Z1aAA8jio2+xHwM5WVfi2ozzZHxBy9dFExmXoZt/6JE=;
 b=KwyU3PnqynaBVifVbT5Kr9tCZwpUsU5Rb3nkLRMnvrJXE7zioQnzGEUv6LrCKHPe7aYnpU4oM
 V35WDNqtCR3B4Cxtv0LpyrZz5AEsQXmrNK/mo+fG8p0qV4eHIRMXt+6
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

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

Additionally fix the unit of the values of the CAN_ISOTP_TX_STMIN and
CAN_ISOTP_RX_STMIN socket options in iso15765-2.rst. Both values are
handled in nanoseconds by the implementation, as documented in isotp.h.
As the uAPI header isotp.h has always documented the stmin values in
nanoseconds, there is no Fixes tag for the documentation.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst | 9 ++++++---
 net/can/isotp.c                         | 8 ++++----
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 37ebb2c417cb..badcd16c070b 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -197,11 +197,14 @@ where the ``can_isotp_options`` structure has the following contents:
 
   * ``CAN_ISOTP_SF_BROADCAST``: use 1-to-N functional addressing (cannot be
     specified alongside ``CAN_ISOTP_CF_BROADCAST``).
 
   * ``CAN_ISOTP_CF_BROADCAST``: use 1-to-N transmission without flow control
-    (cannot be specified alongside ``CAN_ISOTP_SF_BROADCAST``).
+    (cannot be specified alongside ``CAN_ISOTP_SF_BROADCAST``). The gap
+    between the consecutive frames is ``frame_txtime`` plus the value of the
+    ``CAN_ISOTP_TX_STMIN`` socket option when the ``CAN_ISOTP_FORCE_TXSTMIN``
+    flag is set.
     NOTE: this is not covered by the ISO 15765-2 standard.
 
   * ``CAN_ISOTP_DYN_FC_PARMS``: enable dynamic update of flow control
     parameters.
 
@@ -284,11 +287,11 @@ where the ``can_isotp_ll_options`` structure has the following contents:
 
 Transmission stmin
 ~~~~~~~~~~~~~~~~~~
 
 The transmission minimum separation time (stmin) can be forced using the
-``CAN_ISOTP_TX_STMIN`` optname and providing an stmin value in microseconds as
+``CAN_ISOTP_TX_STMIN`` optname and providing an stmin value in nanoseconds as
 a 32bit unsigned integer; this will overwrite the value sent by the receiver in
 flow control frames:
 
 .. code-block:: C
 
@@ -297,11 +300,11 @@ flow control frames:
 
 Reception stmin
 ~~~~~~~~~~~~~~~
 
 The reception minimum separation time (stmin) can be forced using the
-``CAN_ISOTP_RX_STMIN`` optname and providing an stmin value in microseconds as
+``CAN_ISOTP_RX_STMIN`` optname and providing an stmin value in nanoseconds as
 a 32bit unsigned integer; received Consecutive Frames (CF) which timestamps
 differ less than this value will be ignored:
 
 .. code-block:: C
 
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 8817f0ef7fd9..7b88b3ace919 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1290,15 +1290,15 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		/* send first frame */
 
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
 
 			/* set CF echo tag for isotp_rcv_echo() (CF-mode) */

-- 
2.53.0

