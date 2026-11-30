Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044938;
	b=4A/BjSAawjCWlhoXjNpAhnyo0eARX83DzLEHXlb296kHEZHGV01SBffA+rrg32RVMOqu
	 sFydEZISvLIDmr6FsWpGRiz3G0kjbWeNVfOMZSbZk+IYneiFoy6RrHFzxzcHtWVlX8hWh
	 X7GM90KKqp4/tgWgKqms+Ms6Qj8a6RPl44qyspWLSSa3vkrcolRnawxuoN1DvPOrCVTx5
	 EqCkk+7Zv9wT+CkQyuUQCc08nqv4iPX/b6s2sm8wFdjxB9+7SKKcxpnl12RKN+xQKdh2a
	 Cpn1TwD8MAEqBg7voe54SH8lSqV19ZDDD4zs21DkUJZ1CODqtcxvKeMJwONiAXPsLjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044938;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fTJPkkQ6Lqk3boDW74WM+MyyM+XONpfT97iju3CFESE=;
	b=dA9YWVzjSswgvY/WkHsi2QsMoONk4E7HhHHizB3SKgShyua1WmwxvEt/a231z/rTCeoI
	 xuCKK4xdGf5vaV/CrSdlWZIqciWZv7PvbNY1Xuq1Jb3HLBGcn8JnrLwMb7i/Z4/IzLZqc
	 VqQoORTpUekNIqQjPQCnSLplvfhNmlVUgSyIvGbmP76q62zg1D5NFDRcbNy+2i+cNWPcS
	 S75XxVc+/REk3c2qdBBG1aLT6VVdg83RkqD5hST2Msx9FxRJeIGzWb1S96kIQ2H5jTTgh
	 RN8OLFAZ5Dl0IjFfqqCyIOgnAfoio2bd09r7cvfY206gw2luz0sp4rla82t+9K5F24g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bIeoRIlT;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=l5TcKAwW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6983606A6A6
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6983606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bIeoRIlT;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=l5TcKAwW
ARC-Seal: i=1; a=rsa-sha256; t=1796044930; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=SKjNokkjWjpI3gDBXHMt82n5g0tBaAnYjufg1dBMIYsCHnmnUAem9JHMy/uQpOFaOp
    RrfgG2VPHYBZb/IU1/Y1IKe6cRrXBSK5+VRDQvV3o90FmVPTttK8oZ6p1YPuuLWk9Zp0
    zZWY9mqm4V9LjOKzQ63cCNk9vPWQsFjCSM+bgLIrOy43NKzX36a15QNQcHaQiUk3KRn+
    NlGKavjcbxWm3NJwBPIXnopc8vKdlINwiNH6d06MZEkc/KVue1BQ7+jZNIbBn+svSquC
    RhFPRcyDwe/vfla+dLkDs2Ep6RtYOaOLFRrx/jeHASdb+0oyWhnUZZ0HDI+/NW5MZU/F
    StgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fTJPkkQ6Lqk3boDW74WM+MyyM+XONpfT97iju3CFESE=;
    b=V77+o0LqSPPds6veU/I+2AezpGoKWWRJ4Tbl6LgTmMeSTR2wrRav46QsxVe7FCjFGC
    0aGGfbf52teDtFDj3b/6zxerehX/Hh0dtKwRm4RIpkMT4Og9wYNs15gZtSSCk8Ih9xvR
    sk/gP7b39ViqDGulFQCXPnyAbevRhIQBggn8WWFL8solec9YLfq38RgbPSFWmb1gbI3k
    MZtsLl6nGVOmeB18WiQVEkNgRpP7+UsGCseZbH68DZriG3UwNRosTQFNdos2yBc3O/er
    5ld94KWGXJAvOxWomTRTUBfLPiEGBxTZ2bCdiSamCrurHdiYpL/OSQ/tkPb1rvuAul0+
    snow==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fTJPkkQ6Lqk3boDW74WM+MyyM+XONpfT97iju3CFESE=;
    b=bIeoRIlT2MtnaAZWiIPCFOdshGoUQ0qADhROO8VCkpBhQmfcFSXz+j0goeyCyUI8Zm
    7Zy7xTqfdGqIUuTLGExXJWAtbJYbaDa7JrDnoPHkEKT2kfPE6Mn5PNjjK4AuN1q2emw7
    1mXoV3wKnsfbioYb5V5lqcDS18l5elaN4dx/qz7PsYeFue33h0hHPEcB0U3U4N9BX53D
    Yo5Wj6+B2xmN9ON7Pd350vKUH/G4cVOlgTe4J+Jb0MjqjQjamjT3gyUQlS679pvFDaSt
    qaixtjSUHE1w2UFWQHcSkLu4mhJ3YuFbfhvq2x5TCcZVbAtKzQsEqjqaaSZ1VVGGHjuW
    HnBQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fTJPkkQ6Lqk3boDW74WM+MyyM+XONpfT97iju3CFESE=;
    b=l5TcKAwWuBs+aTZnScA2w7ZjlQK4WIxqnTpDfkZ9jqyHcrLnnuXIXwnigRyg65g8bR
    58SBHhj66IqGa1x64iDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMA7Um
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:10 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:12 +0100
Subject: [PATCH can-next v3 09/23] can: isotp: check the CAN FD tx_flags in
 CAN_ISOTP_LL_OPTS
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-9-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=4091;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=zFEeHZPRQhIuP4B3nrQphE1pVg8AtWmxuWaWmvjSoUE=;
 b=F+FAo4MSn+7hzftdhgZmezDxuSrXMw9DmHZDfraf/evWIBdrPFvGxkmRc3TdIn02PZE/752me
 oe5UbsNB/EbAoqw4As01ggsGO+J4HyFhrUob8F/L9XKR294+zEHdWh+
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The tx_flags of struct can_isotp_ll_options are set into the flags of
the created CAN FD frames. For CAN CC they have to be zero but for CAN
FD any value was accepted and copied into the CAN FD frames, including
CANFD_ESI and undefined flags.

For the ISO-TP transmission only the bit rate switch (CANFD_BRS) is a
relevant property of the CAN FD frames. The error state indicator
(CANFD_ESI) reflects the error state of the transmitting CAN controller
and is no transmission parameter of the ISO-TP protocol.

This is an intentional tightening of the uAPI and no bug fix: accept
CANFD_BRS and the CANFD_FDF marker (which is set by the CAN core anyway)
and reject other tx_flags with -EINVAL. CAN FD frames with CANFD_ESI
can still be sent with CAN_RAW sockets, e.g. for testing purposes.

The CAN core sets the CANFD_FDF marker in the CAN FD frames when they
are sent. Add CANFD_FDF to the stored tx_flags for CAN FD already in
setsockopt(), so that getsockopt() returns the flags of the created CAN
FD frames. The CAN frames on the bus are not changed by this.

Document the accepted tx_flags in isotp.h and iso15765-2.rst.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst | 6 +++++-
 include/uapi/linux/can/isotp.h          | 2 ++
 net/can/isotp.c                         | 9 +++++++++
 3 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 9d758b6e95e3..e8288afe9a01 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -285,11 +285,15 @@ where the ``can_isotp_ll_options`` structure has the following contents:
 * ``tx_dl``: maximum payload length for transmitted frames, can have one value
   among: 8, 12, 16, 20, 24, 32, 48, 64. Values above 8 only apply to CAN FD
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
 
 The transmission minimum separation time (stmin) can be forced using the
diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index a2e5aa6f9e82..eb8b5298f7a5 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -117,10 +117,12 @@ struct can_isotp_ll_options {
 				/* __u8 value : 8,12,16,20,24,32,48,64	*/
 				/* => rx path supports all LL_DL values */
 
 	__u8  tx_flags;		/* set into struct canfd_frame.flags	*/
 				/* at frame creation: e.g. CANFD_BRS	*/
+				/* only CANFD_BRS and CANFD_FDF allowed */
+				/* CANFD_FDF is always set for CAN FD	*/
 				/* Obsolete when the BRS flag is fixed	*/
 				/* by the CAN netdriver configuration	*/
 };
 
 /* flags for isotp behaviour */
diff --git a/net/can/isotp.c b/net/can/isotp.c
index aa7bfed15500..992e8d016e9d 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1794,12 +1794,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 
 		if (ll->mtu == CAN_MTU &&
 		    (ll->tx_dl > CAN_MAX_DLEN || ll->tx_flags != 0))
 			return -EINVAL;
 
+		/* only CANFD_BRS (and the CANFD_FDF marker) for CAN FD frames */
+		if (ll->mtu == CANFD_MTU &&
+		    (ll->tx_flags & ~(CANFD_BRS | CANFD_FDF)))
+			return -EINVAL;
+
 		memcpy(&so->ll, ll, sizeof(*ll));
 
+		/* CAN FD frames are always marked with CANFD_FDF */
+		if (so->ll.mtu == CANFD_MTU)
+			so->ll.tx_flags |= CANFD_FDF;
+
 		/* set ll_dl for tx path to similar place as for rx */
 		so->tx.ll_dl = ll->tx_dl;
 		break;
 	}
 

-- 
2.53.0

