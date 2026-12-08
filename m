Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737352;
	b=c7QnafG9Aw51PIvDYqKYdhCqjYNgeYrTKi/csGaVM6J8Z40rZkzlpvTXZHkxBBMD5s+r
	 NAGN2dmYhwyXSDoDQQ1v9GaYAeEfRiL8KarRQkTmZcx5tSXMHBEuwRD7ONSdXqG0rw1SH
	 eUSsLyBwfnZcR7eLMQ+1RrgrYcm0lmZIu2EzOxQskEPVF7Ato0RcogJuIVOR9D/01KNRf
	 jpeB7mRMKSbL5LOmaigjlfeCsNt05onTG3BSxsfruho1aV077jDPpO5FQbaeGGal6wzMc
	 YbADCpQmotQbrg2oil6RVo6I7V7bwlxUD03QOHTaXQPmReltBSOrt8I8PKki1ehIezA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737352;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lOg1DIURVt2+IdMfVt4LhLMr3BeS9ahH7Nfaf5GOT18=;
	b=ArQK9fU4j1CciDc255xB79or4K4RydsNCJKsnK298u+zo9jzHTzRBo9qiYsv6+oD1NfE
	 JTFRVjxiL3DHXYwIq+I03W+Pj1SvhIGv+rm4cWz2toa6CNDcxLBX7JULeQ0Dngsbs/S7H
	 DMkL8lrDJLWXP06Gf+DooZEnKiGuw4MEbz8gzcf4OlT/2cLpFOW58LMWvvIHyaHfN9o1m
	 oelHqbJHRWOrWSIvt5bvrPGZB3mG/TTOdwIfQ3VenmX+74OLn8LGchmrPHlZOZbODdJAw
	 GycXjnROt8oM9Ck294FfxvheqERGVuwuZySpGaJ1iA6jP8G6J8cqjJ+H7kUrijsOX0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=YtV6Q9YW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="/Q+qsOmD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C253B606A338
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C253B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=YtV6Q9YW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=/Q+qsOmD
ARC-Seal: i=1; a=rsa-sha256; t=1796737343; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=i5pcfWssd1BVLcsxnqCTFmiri8rVkqUknWZQvMHKFaOnqUUkmr58YsQY1LeTFuSL7Q
    /X2Gf7IF+u+08rBZrRrIkD8c46MW59CV9AnL5R3pvWJwLfHZDCqp5eU/d1bI2+XYXveU
    RmQ48ESLWTiCd2gqP5Xh785HTGAO+LRnB10smWRc0rkluXmy0iPwQV/ghuyZX8FdUG9d
    jlCWclSmqQ6m+BTen08rFp7OTh2nRKIwiJ8SqYAPBYN1UzfsOgH75oYrzhD+vH3kEraM
    OopMlfFTjn/6i29OzHB+9VSPRLNUIRRnawxXyjRMVhtr1kG9Hts7Y3parXYBWCKZXe1+
    YvkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lOg1DIURVt2+IdMfVt4LhLMr3BeS9ahH7Nfaf5GOT18=;
    b=J63YKgY8TsyX1XtszIBQA3x6k63f/48kuxvEgTeNmF2XRmnf9heOLdAYQ28haxOIGw
    eZerj/mn+YrmwikqX/eeBH4Z1FHH31e7Z3FitrNwK0AYbyKd+MjfBJ1LwJSGCOtqBOHV
    3RxeY5k4DDec+I6P3AiOb5SM/1k4DOdiEH78nb6GBaJ1pbW+TTAOtdZtxqN2S/+bx6Qs
    RYo4m9DGjNoCoffjuq6MoW8i4rL9Dbtw6pI9KSwFZpRKvaR0e6DoJ9VGaVyYgqGMo11C
    eZZLfFeKlm1+FrADpNZ9OGLPls5jQQR8xtWCiQzbgH7g4HdBZtvXrmSQsVuOU4pq/c3d
    5kyg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lOg1DIURVt2+IdMfVt4LhLMr3BeS9ahH7Nfaf5GOT18=;
    b=YtV6Q9YWKQs5lxYvRDwhXsiT9ivX7U7Pque0uz0caD+vlGxR3Yzm8eFWKW7fApAIys
    GP4jGL1AZoeDjtit3snx+nf6E9S/JPmPfEHAG5OnencJJAn2/J4iNbkEmrQ/gRegTOAQ
    m+tcEsyBreuUgtmByxEvUh8ww2utgMBpN483DOn3GJakcHGip1Sn35dc1U5DFKQJMChJ
    eFJGvHS8LnGXtWqPmm0U64/eD4dwBBELFOMbpN1q8w54uEul5UgRGs+/D1oz8AYqTHjE
    mmn4LFk8cz8Opx+RIDU6TpeDjzdDSzKHYbO9I46PeOPGd2zsH3orvKXtNY+MA4oR00RS
    KX1Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lOg1DIURVt2+IdMfVt4LhLMr3BeS9ahH7Nfaf5GOT18=;
    b=/Q+qsOmD976z+enrWo6UJiiCfBppea83aip6yZQKZeVto8QM9kHk0EjOlxjrENOpcn
    f7nH0VJMpi5M1fbLfQCA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgNwdS
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:23 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:13 +0100
Subject: [PATCH can-next v8 10/24] can: isotp: check the CAN FD tx_flags in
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-10-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=4628;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=QncuwYdxRAauotv5TCYZ1H7mH7n7N9Y8c6WKA1kFSJs=;
 b=vNegCH0lR42Tm2xuWi0uolI6J3LsMBjz10D7BoEgHqULAsdS1SAVNUbh5kGy3cS1qn6zq2y9t
 DJODGBMnlHvCV1A8QDa1DZ6dUBIPdW233I33yAt7Jb+YUh0uvUcbePF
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
index 523f0412ce48..4352cf3e7e0b 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1818,12 +1818,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 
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

