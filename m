Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762074;
	b=g0l5D42altysejgEKzIYDU3xGpSKaR72yPZ74b0L5TNz/UrBQhsg6SdOqhLBUjTs1kWg
	 XFU2J4Ps6dbGrhCrvAFL01/P2BgGO4c8l674AOh4PNMN9TMXB40sdW6SOWOHt1T05jQ6B
	 VcgZhaQdm+cO1NlgwwpTfmchX0+Ip/hXah8HbPv8f4pw9454xENSKo3a9wtop20TQrjAb
	 q+0qHzOVHgwNUV/HaF90oA6MmsakSOb2NWCCcuVkocJcp0oum0DhPBMymmjEzMuGJvCY+
	 NgH/P01DYfryX/5ZW2Rf8xbOeIffik3jB4A74yEmved8BIsWE6drjdSAIZW+UOk+6EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762074;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eeVWaNKwswZPSUmiRFJctDEBS7icuRVo61u+DNjq/Ow=;
	b=njCO6hWv5refI1gBHEkZSrgToJoOnfw6LtFielFdM3a2Nb2sLawhvQbq71ND7ETtxuN2
	 K85gh5boY4IhuGyrekJXvHzOkI8F1CZIs9Bro7b0W3hG9w0Xmfzo30rVFh+zTnxGBKWaP
	 AF65fD4UQc+2P1lhW8ssXt1skVuT1saNQPehCYDe7FlddNVoyPYEB48dNPwb0nPXb92E/
	 9n6EkB6IQqnQTvOLQMg8jQRL5Fob9v7KzB0JwPKaIpyNQuWMC0Z3/SruJR7EiWigvIfuD
	 0ziEce9+d3P6yaa3Z+PAUXsUdZ56G+6HEPa2eq/VeR84+NA0icNUv+LRT4c9Yb0mNNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=g5CTdXGQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B2B606A31D;
	Tue,  8 Dec 2026 20:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=g5CTdXGQ
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C1BEE2021DB;
	Tue, 08 Dec 2026 21:34:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762067;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eeVWaNKwswZPSUmiRFJctDEBS7icuRVo61u+DNjq/Ow=;
	b=g5CTdXGQhqGtcNZWF1NBmwwcmMhRM9Ti/8X6H2Nd5b4nUqtiHzEPAeyDczLeOaZl4htE8B
	6aC2slVo1NJWLMwW3bX/m2vDqIreGHxM5RdqyIMuPIYPMa/V1cwdqAC3QZiNjOUQPoi7H4
	D/AFFSWb8DM2BDqjoGlX8bKs1gO1Vc8NpVsf7kUAvetT2/pQ9+O89wwB6fqMNbc4khvN3P
	7vsvMPu+6qbMqaL24dhKHWAn7MpdmtKOrxVO7962kpf0mCM11Xk2qvSiZR96F9jKS/FV1L
	J6TI2xmFKT8xXKGCwqN91pB/EU9Qo7Gv9OEK92pr5RyQeBXefMX9yu5H9SE4rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762067;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eeVWaNKwswZPSUmiRFJctDEBS7icuRVo61u+DNjq/Ow=;
	b=MNPcVF7WWgMPjxOn1Y/x2FFLTW5qyNBBGA3oc2+VWjYmLco9aSQZSQSGPJlgs9BKLe79Nn
	j4eIVSZdUyZyTZ9sCqtWqAz/DmRgmkL/xb0biMZOKwiQeo4GMJAqXH976f2+O2GU4rM96D
	8Zot49ZaRe8VXfBh9GFXycC1KMhsv/iJ/N6YQ2wgOcICXDLjYgSCiBjDxid1VcwMgv8a63
	TPwHtUBJ37bHnXcJfwavzBr+jYXd+ehiYGRkfcegUvh/o3NUGBaKdEAiNc3YuQ0X6Q7xXV
	sXJ/rRkuvzn7dU+rbMfLMzCSJm9FEtYJPiEbwLbDNWqZhjINS5usk65Kx05lCg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762067; a=rsa-sha256;
	cv=none;
	b=gCEvaSXkbdzgW5hzfLARj+u1Y5iQpKH3dU8HvPtb+WuYfCfdDIPuvV17B6tLppUwic7SpD
	UXvY8m2MjYKCrA+ecUiRHauv3MSgnPt5pnpekMqL//BGgbkgog0Gj/+rfE2piuGWixGoBb
	ddy2DL+2OHHWwmKTeJd3msFfvFouXoQCMfqyD2p0Mrf0Vv7VJDWVzm6FqfRghC9zq4AvnO
	SG00bB/smfWlTMkZ7hiCLeSxGp0rP8KelWjbyZE2vnHPhzr6HeLaLBf/Jm6ZjnD9C5Wphm
	jcU3JT8NKLupW43YlY72JA7VNWWpfrHIf91HIu3KeVrWdnYziU6vKk0eA7CvkA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 19/33] can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS
Date: Tue,  8 Dec 2026 21:30:26 +0100
Message-ID: <20261208203310.3507667-20-mkl@pengutronix.de>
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

The tx_flags of struct can_isotp_ll_options are set into the flags of
the created CAN FD frames. For CAN CC they have to be zero but for CAN
FD any value was accepted and copied into the CAN FD frames, including
CANFD_ESI and undefined flags.

CANFD_FDF is set by the kernel for compatibility reasons, as existing
applications only provide CANFD_BRS (or no flags) for CAN FD. A
read-modify-write of the socket options, e.g. to switch from CAN FD to
CAN CC with the tx_flags from getsockopt(), is no use case for CAN_ISOTP
sockets: the written options have to match the selected mtu.

Document the accepted tx_flags in isotp.h and iso15765-2.rst. Remove the
remark that the tx_flags become obsolete when the BRS flag is fixed by
the CAN driver configuration, as the bit rate switch is always selected
per CAN FD frame. Use the term CAN CC for CAN_MTU frames in isotp.h.

This is an intentional tightening of the uAPI and no bug fix: accept
CANFD_BRS and the CANFD_FDF marker (which is set by the CAN core anyway)
and reject other tx_flags with -EINVAL. CAN FD frames with CANFD_ESI
can still be sent with CAN_RAW sockets, e.g. for testing purposes.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-10-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 Documentation/networking/iso15765-2.rst | 6 +++++-
 include/uapi/linux/can/isotp.h          | 9 ++++-----
 net/can/isotp.c                         | 9 +++++++++
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 1ab84754880c..7a0adbcc0969 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -288,7 +288,11 @@ where the ``can_isotp_ll_options`` structure has the following contents:
   traffic (i.e.: ``mtu = CANFD_MTU``).
 
 * ``tx_flags``: flags set into ``struct canfd_frame.flags`` at frame creation.
-  Only applies to CAN FD traffic (i.e.: ``mtu = CANFD_MTU``).
+  Only applies to CAN FD traffic (i.e.: ``mtu = CANFD_MTU``) and has to be
+  ``0`` for classical CAN frames. Only the ``CANFD_BRS`` flag (and the
+  ``CANFD_FDF`` marker) can be set, other flags are rejected with ``-EINVAL``.
+  The ``CANFD_FDF`` marker is always added for CAN FD traffic, so that
+  ``getsockopt()`` returns the flags of the created CAN FD frames.
 
 Transmission stmin
 ~~~~~~~~~~~~~~~~~~
diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index a2e5aa6f9e82..7f9fb59bad71 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -109,7 +109,7 @@ struct can_isotp_ll_options {
 
 	__u8  mtu;		/* generated & accepted CAN frame type	*/
 				/* __u8 value :				*/
-				/* CAN_MTU   (16) -> standard CAN 2.0	*/
+				/* CAN_MTU   (16) -> CAN CC frame	*/
 				/* CANFD_MTU (72) -> CAN FD frame	*/
 
 	__u8  tx_dl;		/* tx link layer data length in bytes	*/
@@ -117,10 +117,9 @@ struct can_isotp_ll_options {
 				/* __u8 value : 8,12,16,20,24,32,48,64	*/
 				/* => rx path supports all LL_DL values */
 
-	__u8  tx_flags;		/* set into struct canfd_frame.flags	*/
-				/* at frame creation: e.g. CANFD_BRS	*/
-				/* Obsolete when the BRS flag is fixed	*/
-				/* by the CAN netdriver configuration	*/
+	__u8  tx_flags;		/* set into canfd_frame.flags at frame	*/
+				/* creation: CANFD_FDF and (optionally)	*/
+				/* CANFD_BRS are allowed in CAN FD mode	*/
 };
 
 /* flags for isotp behaviour */
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 523f0412ce48..4352cf3e7e0b 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1820,8 +1820,17 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 		    (ll->tx_dl > CAN_MAX_DLEN || ll->tx_flags != 0))
 			return -EINVAL;
 
+		/* allow only CANFD_FDF and CANFD_BRS for CAN FD frames */
+		if (ll->mtu == CANFD_MTU &&
+		    (ll->tx_flags & ~(CANFD_BRS | CANFD_FDF)))
+			return -EINVAL;
+
 		memcpy(&so->ll, ll, sizeof(*ll));
 
+		/* compat: CAN FD frames are always marked with CANFD_FDF */
+		if (so->ll.mtu == CANFD_MTU)
+			so->ll.tx_flags |= CANFD_FDF;
+
 		/* set ll_dl for tx path to similar place as for rx */
 		so->tx.ll_dl = ll->tx_dl;
 		break;
-- 
2.53.0

