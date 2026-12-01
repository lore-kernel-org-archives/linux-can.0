Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143891;
	b=IoivvAySx+fGe6waTl+kmQ2P35427V1mtIVZXwaT2kKJLQsVBg/VHKZORBJvXdSNIFka
	 7QSVdeYStEtS0eJEiVvwRNB0OwFGPOQoqv2gl5yXkeMJ+49So2BQppt/RSPacPW1K5X/i
	 qUPXjVq9UMD9eSujIVKnCXu/fK/2YOzJlk3Uxf9nhoTaJ6s9IJiqyElwL3y1Wfniw9ITz
	 MzIQ2SCJX+OR2WntFBnmPp2Ywq7oOdj0FAjhZcUiFhTUFZ+oE8yEygmMePGMFeQy+JZBb
	 mP9DEB50q4pxzoZAdUb4LdaQ/JUN1jiVVDxwGZZ9yoJPB+s5CIUH/4bRml/+AXaCoCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143891;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
	b=XyMALkgC2BVH2/tYUF/3iDbRJ7vTSJXnGIXig0+6PZOaRbfYwOIRoKyowhoKa/+Bru1i
	 kKwvUNMPh9OgHKh1aYFm01SMrP8pkf0gHjnPS1Z83v2UGWeWxp3BEmez437BY7vQV3BrI
	 pSP18w11px6jgRWirkp5TmU0rREsFR00ksPfMspVxx/01MR13ePXnneaTKSN7L8HfhDSE
	 GrQIoXhGsP8JQvcNwS2PenMRHfn2MaBFw6mz1JSczWQ9YrQStaNfpIiZ2jDIXm2yt0D+u
	 47wmA8MeXAeLdmxkOclDtb21O6nrgizslI/ppeyKdPRgTCljJZB1doy1UpHwRqLTimw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=DYX2bn1d;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GxNK7h4M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C667A606A331
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C667A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=DYX2bn1d;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GxNK7h4M
ARC-Seal: i=1; a=rsa-sha256; t=1796143878; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=X5RAJHXCcbiRQRc7y6Pi8q6uXyjvDSnJVIRhtuaV522ZecjQ6K/nC/OTbdjMJUASiI
    wJT25I+7tsKjA1+LyxlSY57u01wH7EVF+GDNCAumKP5gVKeRO+1isyCH/hS3WTDAgqSg
    p8bYvlv0kzc8cwyi2QiAaJ4UKiguAVJphKanpwPA+OABY8srqcZUFo2CyejRTlwcgv7k
    0Z+vT9qsIg/6HqkXyh6y4bHoxUqH60aFRXewg5Tot7u3KE8/ExhYcVI9JngVht8heFBm
    trcU24+rlx28ase0ragJVbA/bSkNWJT/fCvejPABCwrfgdh8C7PArb6HMA+h2hE4b1W+
    HKlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
    b=hUxpMcbehff1KuAxRJU81y/UmbISA700Exm4GnWcqCMWmp79U5GisRDw7Mr+I0qky2
    YDCMb5C5wtuPr8pMmelQ6bxqMQtz+Ut3k1qUvgjgWh+LxRO9pz6WP7Hy/EGUQWtBo4o9
    quYMiRr2Zh3C5ZR3aYEP6JyTH8FQh84IwZuB242C+7SHPvpedyL+2K5Q27sLmwd36I+2
    cN+rh5K39hGu0Qn12I9h7HGk12WqYThOZdm2fTduiOReIDYSLiloqK8E8XIOqcigCZh8
    UdNytMGJ970PG2L3MorCnoy8pEcXZleO5F9lHKlgYC12WHKbELwO1bWka1RuiwQioclB
    zqNA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
    b=DYX2bn1d5Ve7aVhFOe/1IXyEEpTEUvdQtgF+97KX5tO8wlojh2PvWLrwQpGZYk9vcj
    l4BbMuKNcVPk8vfJeHveou9kY0hYTZ0Gs+Ba/gUjeQWrL6YEnAH9OkZm8iA07X81QPYQ
    SWtT5b3vonZ3iqjZ/wvylXxTWWrnDcXTl53VVb/Fg6C6O4sR+7CPZYS0d8K2kIDRWN/3
    UrjwcPritVQE+5cGAAVGzZA9vpkmvsKN0OOFV0CZwAROdMa0uWDQedMgECcx0y3SGk1M
    HnUYWmDfs1DkpYWpKk9fnXbKDDRc3lluTSA3XPm9TwAEOVZ8HFvD3iAosBjLYV8JzPca
    CLqw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7RxcRfFVAwLZrSpuwR0ktOPUdszP9mi/yvxZRm7Ec/8=;
    b=GxNK7h4M+8uLW2PQmCDH0iVzp9lUsvu6IHDvRHs0niq9xvrzgQfLmOS6y716tUYmQJ
    XAYPRaHeM7WEh13K6SBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpHGgm
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:17 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:15 +0100
Subject: [PATCH can-next v4 06/23] can: isotp: add the frame transmission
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-6-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=4165;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=Z1aAA8jio2+xHwM5WVfi2ozzZHxBy9dFExmXoZt/6JE=;
 b=OJQUwN8w/s8LlMFKGmENOAqu7iwgpztNLK/4FRax2ciyVIt9YJAENxFljaixM34KOPryxqdRW
 feQgG+KkWNmAy2PQ8qbxLCNbkjPH37sE9tG4t+jpFPIXp4tIJUYAEIx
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

