Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888153;
	b=HZjJwPaBu1gegZJORm+F0jsQcyXKFRRlKaY5tOprfsXK8TTXGRpSO4yydB0yXAcGCDo0
	 PaY/CHJb8UURrJxkExFuxisrQCn4D/6nYnTkVDSiDP2cA5KMkNaFpZVgEKziSLh7eZnFT
	 ldPiPNBNot7IQSTX7xAdnAgroQfCEcUmHERLypRdGH66dpzH/oGiZGRxNRhB1x84yFjbt
	 TheEnZ76C5bmOl7rsNXKYxI8O7yXHtITZ7W6e0GWVQONd25YoxuMsaHlVqln8f73KQWKh
	 dSxT0oiNM1+WmUGQCNa4UNjSuHLulpfzZBzqE16gxo/FLnuljBkwyiUtlnuYit5KQ2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888153;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7R5ld4Oo2PpQ0yBPsdy37wbPtEn2sTdmFHAQgMgvHtk=;
	b=MZb6NFNeHs/YWdGBqG+vfUVsdZq2j/zBGahXcKzkh5Cu8Kn122rU3VISUq0jpa9JmVvW
	 uNT6kMq0KK+Yr/KZQs/itzUJ+E+ASKQiOy9pjeX6m+nzPdvbRNlPckFId3FQnum+SLMsK
	 6SD3mcqq82ithlTgwGh6XBZ4pKcelE+calML1hzCxrEkMwPfJ/3vhJPsrZT2aNipxY2yQ
	 cZe125NEXsaoag3WJXc3z8v9Vn/CIhvCOtKnIG9lJgDQcoMMoOcZzeRNhwAbmzFmmU22A
	 C7JLzNcP4lBB8tOuFYlVYGWBm8C7bxskGuyF+GQNn5rrkyLOMQiUoiwZcDJmRrN+mxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=PjTHN+fH;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VCP2NiCA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4DB606A31C
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4DB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=PjTHN+fH;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VCP2NiCA
ARC-Seal: i=1; a=rsa-sha256; t=1795888143; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=LQ/TMPgtQf7tuwhvEHGR/ZiBbCLym57zmTULKjtfaj8caIObKAcr821/mRS7yIldYb
    4zm6kHLMoReqOFnryCVYSW6IKYzef3JDzZRzJtld5UKp2erK0S8qLdJs7QJer4zOYHvt
    46k29d6QpNw0L7zslFxFiIKZvQAPK0d0HwmszA9EN/y/qdXtagWvU7Ur9KyylVQoUV7c
    rxiWuxVBkuy4zhBNhyPValOD6LwSba9hPFYPF4vLBEHoEnlFKd5F82nZkDIGNlaO8CvS
    kN7h7lYBcqw/+KPMtdgYJYi2uJ4+ZcQr2E5FamUiZc1Cn13I2ZD2dkViOuoCFlVcClEI
    94ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7R5ld4Oo2PpQ0yBPsdy37wbPtEn2sTdmFHAQgMgvHtk=;
    b=owpS1SEQvTJXBa12iFkDUzhVLzFAXYpWqO/5qx4yuvO9eEPU1ddU2fzC+chPQ8Lvro
    58PSk2pE0lDhM86M6bsof6BdlfLV5WwSQmL+vbzDDJG8a1kPu3wOLbA1cdwGWrybH5C0
    O2PynUDmc+sCACLL8wvzncVnq5K7ClFMO/QriTXPcFCC8tNUXvDXW0fR5uOwbLkK0JLU
    EIaN2I+vWDodNYA3BxnteP9uojEKb45gzOtkZLv2541Yhl19rTW86jT83+ZNhnbvBOzB
    azV5skF896Biq0DcJ9sIgicjOa+JyIWCvtDfCsxqAmDtkfbtHhN4VhEgkbzpXmkwSnbv
    ShTQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7R5ld4Oo2PpQ0yBPsdy37wbPtEn2sTdmFHAQgMgvHtk=;
    b=PjTHN+fH2AK482NNOuTYAPmpO21Wr+C+Cpm7I51136yDoJg0ntGv39P/8EUIPoRZno
    oiBHwMHUTZ2asU/HdIlAcUGxYQngBwwWX3YRv69LVH5Raded21alluB31FeCYgADJIRi
    95GAr38xmteBY4RV20e/dtA/bn2Y5Aru6Z7qwgdlY2n0ra0sXA6OTz0+2bKzN88DOkB0
    xFlwBbD0opPgU6YSC4mYSV0onWbLnsQKhubjOWXV6Vaxfopnx1+cYiFS8afiw2RSTioX
    izW1PK663T7L7iyskpUA1CPOR0DAa03TeH36B/8HMLssgnOckWx2Yj4jx/hX0pxifoK9
    6g4g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=7R5ld4Oo2PpQ0yBPsdy37wbPtEn2sTdmFHAQgMgvHtk=;
    b=VCP2NiCARzGE2bTf8YlJEvrJiVlvIsPVyvsfUQ+9YJuqjlSfcCyQx0ghYhbGvXQnjn
    J+QBE1q6ySn2lJNqKkAw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn31VD
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:03 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:00 +0100
Subject: [PATCH can-next v2 08/22] can: isotp: check the CAN FD tx_flags in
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-8-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=4091;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=BQTXYZWk0R+sV5QW4DInMG0xShp+xT4F4FnrQMM0g20=;
 b=SLRUM2Oo/SBfj1aM17QYXmzhJT1rIXMHaMarSSL1mx4UB8TSxIJBpc7AGyaI7MT5NEhidwU/8
 uI0K5jnPhOBAS+IlDdCMpb0WyTTgFgPrYE6xt9reIR9mR2uoN4IeviD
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
index 1962209f2db5..1cbe488b6f28 100644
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
index ce541e57d197..ea3790a85582 100644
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

