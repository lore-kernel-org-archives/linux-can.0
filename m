Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644951;
	b=PDGczt7X7uyjoHehUGNwH/AXwOWb8sYl9KdRXLTa0E5Y8wW9tSQGqIDhN7fnOexTQPak
	 92UWfsm8rcBAEjDlldgqvA4g/mzLOf7Ogtz8L40/MlmVkmoSfhNRU7/D5diDP5Dfi2J9d
	 +LZPRYTZQ79cV4Oqmp6HvcU0ko6md8V3oUG06FjQ71XYJdL3vBzt7C9xWUxckQf8KxDyT
	 AuXIe9QKeHNu1QmeZT6jDM2p4Q7WS9JdHJy31eNwVaiBuP51ufb9X1ddrjsWPmrB7BWSA
	 MlIZhDHlF0POuwzzVTl/cKicjRJIw5IuRXw4+Lj5TR9INsYPLGu5IriR5Q+cHEvfQOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644951;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ij1/tcinVgb6GDSsnV7NsHnKxu5cyY7rnlm0ONeO1dM=;
	b=JNaayDodSK7nVEFQkj7IcKgg1HRS1RvYUPN6RdmEj4rWkes5DnHs8nSAZioGf51mwZfa
	 wIpN5wmBsBw+E3hrqAVU578tmm5xFZIwJt/vHY0WXaAuIYDtoSKMYsctWGt6MC2OQ3d3+
	 YxBizseVdVYxPBV1DU8AmDxq25WiYLZCILbBCGYOMqdXv6BmAfVCe/4vS/NEaEO5MJmts
	 S573Jj209tM156JsNO+nHMdyMhl1Y/I42ZEiXcAv9M4bgLdkFmQGWhjcYQOHH4kXxFfZB
	 zjhP69ImfBiV8yJWUrUpQDmdO+ErRyU3PfE+LZaQ1Ez337me/gbaKdcOhkvP7pY0Mvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=i1wQE60i;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=CirrJ8hb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F63F606A31D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F63F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=i1wQE60i;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=CirrJ8hb
ARC-Seal: i=1; a=rsa-sha256; t=1796644943; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=qvK6qt46MsET1kve0+0OKMYhYwp/e29eUaW19VRjzXLeerUpV5sOJ2DcmMFAgtcJJI
    qGkTB84Y28nifrs+Kn+ERwfRsvetOqnncrapJKyce/V/4du4Vyufdiupuu8lUlpz95kT
    c5FP5P9yK4LVrDlblKllzwr78NeD2zyvNXhXw623VlazMEsq28v2KvUQIkZ5iVmblyVT
    tDi+Crgv4D8K1ROcy99Xrhm+9Ir1r/pSGjqPM+p/gF/Q6eNINiJpw9sseAQDR+0PzE0M
    gkSSMobwy04U1vqZdkan7zCvbwlhFIzcW8zjaGYB5V4gGo9kWofUqrLOIaHTHGlOq4sj
    eHyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Ij1/tcinVgb6GDSsnV7NsHnKxu5cyY7rnlm0ONeO1dM=;
    b=Ln3EU1GYJ+b5RMsCWT13PmGPcdk00szYJ2fKK7vVA3cQ+AapEBGhIPWMD0Di3KdCm/
    YOq46k/Dx9PDEC1Ur5WLXXNV7Nu0HVvKFwIv9DeuCTHbGDoqb6jW4XwRUqi83Qk8xGTe
    7cmM/RCZl2Kx5EGJV59SEfo0sAxMVu1Hwk/HRiBt33lyHZrvA28JeW6MJOSEYCsGZyqk
    58fWfiFn9fuEN0/Cp6o+rVLUg5h3XxGqZMtCABbwIxbgXAVMMEkGM6TCwmeXQTQ+pUbj
    PXKOABUaGCrQyZL7lUumGkRGEpf/H1UwQ3aXJWmlcoOKrmdlEgM5ElrjbJV4lCFH22So
    0+1g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Ij1/tcinVgb6GDSsnV7NsHnKxu5cyY7rnlm0ONeO1dM=;
    b=i1wQE60i0iVPMBG3FsACYSPMMXP2rL64ML128Yp2yzkwxq8sV5PYuHFhGGFaChcQsZ
    gU1pnYPP51BscenRqDwdoutIaG/CTugFi/uHrdSlbhPOrg1FC5OzG4gW+1N2yp8hmFZ6
    0BqyD8B5ZKoFWvE/B/uVtmIqO8U6lzcivrOcNr4wvvLgcM3GWdWwQVfo/GSp60SRJjbD
    optWam+lYh/MV0XaK/M36D3rgP68r3lMrV7KRxW8nZDz3juuReS18E6W8AvNSuYo97U7
    MJaArKDd3f/Tj7uQfyJEbB5WsEA/UwFowUhMq+IzEID2/UMI86bN6GPkvJTPxaBC6ypi
    5FJA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Ij1/tcinVgb6GDSsnV7NsHnKxu5cyY7rnlm0ONeO1dM=;
    b=CirrJ8hbNtmp6eAjJNT17Iw+oJfrulQh07hK+SIbaE0S7fuWp5teW5orRPwLUmlb+W
    N4mTlbOFfxK+zvvlC8AQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2NoFU
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:23 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:26 +0100
Subject: [PATCH can-next v7 10/24] can: isotp: check the CAN FD tx_flags in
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-10-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=4628;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=CcSk72G7ynORt4Lhmg7m/hMcvIpLXFcOeNSBE/icKpY=;
 b=k9jLpy+nc3JD66qMUPmEGvjsmr3loXOL77p1MlV0QXd+gAEp6oVp/Q5meXTJ6ELn1/+AkQeR1
 fciu+Sf9azhCRSyXYJJad3stJ7D7zAZudCTMNeewnhbm46//DlEzKBZ
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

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
---
 Documentation/networking/iso15765-2.rst | 6 +++++-
 include/uapi/linux/can/isotp.h          | 9 ++++-----
 net/can/isotp.c                         | 9 +++++++++
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 1ab84754880c..7a0adbcc0969 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -286,11 +286,15 @@ where the ``can_isotp_ll_options`` structure has the following contents:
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
index a2e5aa6f9e82..7f9fb59bad71 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -107,22 +107,21 @@ struct can_isotp_fc_options {
 
 struct can_isotp_ll_options {
 
 	__u8  mtu;		/* generated & accepted CAN frame type	*/
 				/* __u8 value :				*/
-				/* CAN_MTU   (16) -> standard CAN 2.0	*/
+				/* CAN_MTU   (16) -> CAN CC frame	*/
 				/* CANFD_MTU (72) -> CAN FD frame	*/
 
 	__u8  tx_dl;		/* tx link layer data length in bytes	*/
 				/* (configured maximum payload length)	*/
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
 
 #define CAN_ISOTP_LISTEN_MODE	0x0001	/* listen only (do not send FC) */
diff --git a/net/can/isotp.c b/net/can/isotp.c
index ea572b58be50..fbb58beb0e93 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1834,12 +1834,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 
 		if (ll->mtu == CAN_MTU &&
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
 	}
 

-- 
2.53.0

