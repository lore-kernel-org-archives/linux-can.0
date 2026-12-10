Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895142;
	b=cFNpOGxYR9YpFbOAj7XeLcOu690axXV8F2825NPPnxU0y7FebYA7598wVy32gwIG66OX
	 J7si1EXbpVW/3HDNWi9rvLPpOUCVHuRUzFD0KRHoxRjakbuirkPyZeIMqmnhzfXPy53rO
	 lp/fniNttWkOEwi7YrzH8IqDw6UGmxvMFtwjo+/T3NZe4kw96oaYCtSIhT43hX95U77ED
	 SU7+ZFqatM/ob7wRVfI7wprVNp4pijw6UbTdCBTONIDCEfFm1q5vziKeSeVkfkEwahbkg
	 xBORbvVCwgTctBU6nHuuqrdKU/GiO+EzaQD6UXeLmaeYBtNNAnDTjTj4Z23pR5P5KjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895142;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eeVWaNKwswZPSUmiRFJctDEBS7icuRVo61u+DNjq/Ow=;
	b=0LDJ2uiCo6AdpIoJBjEYAw9sp/h5Wwi7RUdxQHf3NZTfZEdzrlr4gfXY3L32fSI7izdu
	 tR2SBFrNrbdfYaSjN8WYj/Myou1Wbucj2Rqmfq9rDreRW41vN8vuTj4A4q0pjUgOtrdaG
	 z9bHbRvPwgjO41Ncl6bgaJ1CTOrY/3U76yXOr+Ui7hGGrfrGdw22GlyasxZR5uPuDOti3
	 LmaUxB/g+fw/GuyDA3AMilEAM40m0opGYhniFDGyERzZfFI9Ce4Pv9iXgVWIxxW6P2eNn
	 yrFuReddYEMoB43F2WlawSPzjn+Ai7Bd3giEPO32QZWLXIkjvcF4jLYGYb3vrtPNZdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="P0DrE/3d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D03160A2606;
	Thu, 10 Dec 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D03160A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=P0DrE/3d
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 63A4C205C72;
	Thu, 10 Dec 2026 10:32:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eeVWaNKwswZPSUmiRFJctDEBS7icuRVo61u+DNjq/Ow=;
	b=P0DrE/3d74PlhdBBzeYBnaoRJY66IoqS3Sz418vMiM5b7yqczLUKRpVzvWXkAiELDGOtpf
	TMzQ3u5POIzSvbQUrxpr7c3u9sf0vpsVw2fyJMHKYUrPhO12oDSfyjqMSQNUmzf+Hbxp00
	GdEPLsCipGECmCClvmASRwVu4EnE293BV4t/q219dSASXzMg/zmNRoQqmg+M6SoTFIODOX
	7d2Eg5nJINHap/JTzUE8EUBk0vCASVtKV9Th6yOYW/hfBWE/eO/Hfk8fghTly1aNBb0Hxs
	g0oY0uXmi9kn/TRlrI+a/TGWJLmzs6AMDbdILCJW3dM80T1h71HIHCic1+k15Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eeVWaNKwswZPSUmiRFJctDEBS7icuRVo61u+DNjq/Ow=;
	b=eGLUhgqN6cUF/nwFmbOqc9Y+dbRkzJ2u8/OhOLjia0Y1p0Mo5tMl/NHMT83bNCdVDxWJCq
	zbDO/S0GZnfndLT0DlLlzI07Tb6bBIJfKCO7xeDSJIKPtaC1nsGYEX5OcNWai9hskgqseE
	jKg+pM5v3UqM0+1ZGXWuoD8f7b/Np5FbE/W22Bvn6vqNI320u4Lw4lNjBZrSHZF1HxO68+
	pRC0TJqcbXh6QOeIBZnMhnX6tLnmeP+2bDGcl00i1r0bkoin3DvQe5LJozCT+8bsse/iGq
	EGsaYnBCEDBCkBw6Jz9/rpJt/vJ7j1q36+14BAXT8jkZA7osgo50ZM6Lz9178A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895137; a=rsa-sha256;
	cv=none;
	b=HyV8Y1+5Ut7mdY3RnrdM1xbVTgBe03p5hgQVpZCU+1kyn1UJLUsRV9LVgKtMltqJs5ZBp3
	QXBkdDMimyKrx3NX7zukNGDNxbgDARpTFOEdwJbzo/siDXFz84dCMe/XheELq7Z3XAJqPe
	jQ2ATaiuh8BoL7n6A724iws5EEeHRSxOt7UjPULExqWif83iemzISiIjSrfvaG2T+CZZex
	OhCqiv6QlPp8/k1kuRjDQRRXjS6DeFoIfhTwID5sE7/U4mxFFuIIF7eiVbn/QZXu1D/WLq
	4uIOWDttYj6f0d0DkO5c9DJfw1qtWNSdIzC0A1LPRtKOxpn56XQnExwxMobYrw==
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
Date: Thu, 10 Dec 2026 10:27:51 +0100
Message-ID: <20261210093211.3771009-20-mkl@pengutronix.de>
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

