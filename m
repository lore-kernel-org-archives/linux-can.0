Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476808;
	b=ugaBTGchvjRAuIsAI5SRz2xYl2GkVO17nP9B3vt4FRKpnmcKwUs2orIiotXyTIeQ62xZ
	 95rfOQA18VZ9mM+RiIJaSsDPuXdLPhvJehS+e7lUZUoL70Pv/EG3Ge9fvfDeB6QHVDsFo
	 DXnRMvIlXdVSYwHAoOvlM3k0zO6K8W44XLyWMa1OqesvVzytU9ptNmUWYzJsC0W3pIwle
	 70vCQqrJ7ngcRfWGphFNdmmSh4OzYz9uqW05oOLltH/Z+ErSjgFO0EaxFTq9MKY0CYSvH
	 /lQaYTUDizSUjmxkaPSZ8hO5+4Y9ub8LPQkoDTuNrdzKUmdPH2FwYJ0e7Pqu/s2Rz5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476808;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1JyNXez3p11GfxSfFftATLbi6boPVc1XPRZBS7TgL3w=;
	b=QV45zYsXnjfzJTxG0f4tURVxm2pzL9yvFM+E0zXjJvyJw8FtPfaZrX7LdwwAZ8/VXaYd
	 JgbedWTE/SQ43Zjw42Wch1ugiJ5Omw81+VoHTo4SeuceFk/tdAdRSLPOPd7iC3d1zkuKF
	 Y3N55HITTefNzCyfO3k4d+dzW7IJ7/ujEUe+GEQ9OauOfLijX4nyYUD3kcUYK5Y5imOhb
	 OCginYT6c/FhUdxBBJhmZHSsK9HNdmkdd1wCbZwEhImM7f4p8fponWXGrnwukfmmBlpFY
	 AVY2/ZmMQA3dtJKOPCA41wrru0DT4zSfRYKi09my3shxnZVrcu9VzYl4U+yP2/gs8mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mr4Mbufi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="IGzI2a/J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007CA606A33C
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 007CA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mr4Mbufi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=IGzI2a/J
ARC-Seal: i=1; a=rsa-sha256; t=1796476800; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=YAnO3s24Cuv6/Kc1H0u+5CRl2iZtWtjH8uNQ8AfwtoHHc1cWAZEWUnOcC1NmkyszmW
    NOwV5vn86pCj0vOZxlmgmsiftugeD7vhFmNa4WKAjcTeGvPSOayt6YEncAOTi1Wxpna7
    TJeEwiqOZAfxvO/ligsXhPO3wVRvdhKaiCFgOatbPpyvV8Z4gy8oTGRAZsKY5hyxAesE
    sps0pg3C1FrqneE5HBxO1OU95URUSXlw37Xqpp0xszxc+TCtQEUIT0imblzZzn591AKk
    Vs8DBLCc6kL6KIJadB4G62cKcKGY+qerN/BbSXBU3Cc6T7fOrflQrKHe2HmB2cfwRxYh
    DzmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=1JyNXez3p11GfxSfFftATLbi6boPVc1XPRZBS7TgL3w=;
    b=YrXsHMN7G0bocLOF5a6v4Hd9zU164rPHqaLuGawTwB/wI8ghku6Kx+xb9JDkVu9XsW
    iBnmb/JjstyjauUFHRc/QTeI3SIc8Sw0hz9MPu0Ep+AFA3SCAkl8urqat0UvLPjywO4a
    21xe5cKPt+XgE4EuyvhfI+JhWgnDR6gxifghGckIuwAcsu02LKSeKiKxkOUf5fltNCMW
    uNC6/CtVKUMvE2SU4gaduPbZjqEuwBznLXj307q93blRBkSOom07lLkU5XHqJ7OTfdTz
    NcZbZISgTodDDNhhbDYHi4ypsYYlhAmGKMQX7poH1aNBSjzmwPqB7L7NUh6GyxY8M1U9
    ZOqQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=1JyNXez3p11GfxSfFftATLbi6boPVc1XPRZBS7TgL3w=;
    b=mr4Mbufi5fmUAIuoT3ZzTHhZXGA5nDmfs2B1WNtx9ZnpXYgVyOQU/+fNU3cxCzf+lf
    5Z3c8CFIU5z2ftyBS9N9JUQSaWa7EzRdQFoqQlvwwqOkNm3Lo9l9b0CRN7USkoxW+4qE
    ijSowr+3P91VFIUnR2N4SyRZGdUULKmApWL1JPssvDaJQICAwaglb35fGRzkEEM+qz3+
    DPg5iJ5lQlV6j1xR6qw1eLGpmeHflLzEFoTokShqmfHHVtYWhJZwMSm5Lq3o1YuQwmL0
    He/HshJwTocbXniws7rh82x7KL7snQfwf77gOofEQN4wIuiVqwdWYrobPDz8VQM63bIL
    HGfQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=1JyNXez3p11GfxSfFftATLbi6boPVc1XPRZBS7TgL3w=;
    b=IGzI2a/JXTMzd1xvl24+1JSwlF1DgI040PEIiNKbjQjXJUnastwDfo7lRRqTz/3eqJ
    eqhl9ob7BfdOeM7j/WAA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DJxboG
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:19:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:02 +0100
Subject: [PATCH can-next v6 10/24] can: isotp: check the CAN FD tx_flags in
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-10-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=4628;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=sKkvcET8Oq/Q4SeU9YT1468IAqajQy5kBFSx4iZ1ZLw=;
 b=C0Qc0LzpAmwWrS1FcsLZOq6VdQ4vFB8IuJlv79uu2r+2bEdwm5oUziGl1VCBg/hb3NEHtLv+v
 QIVNG/jskMTDUXsOd2PxkZfk/v3k616aOWYrL+yoXWhAikbeEesYhd5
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
index a2817cf21cf0..cea50bd78632 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1832,12 +1832,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 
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

