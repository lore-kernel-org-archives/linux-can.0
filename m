Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143891;
	b=OkitNBS3A1rksNFZJrdaQ/vLCOPOzjNLiskvmbTdrw8JSbMSUV3an0j5n0DQhlIr1fIn
	 r1mxA0+MCnmOdNrTTawe0FnriPQjR/q9Xju/Sg/M2XuSQZOgQ/wIjJXFLhdfjMzgeLykZ
	 aJk0eMoIGhFTvGTpGBTuHybaZUkvicir5M/fORx99ZzHG6W33luaiocpNI0c2DrjKfXmO
	 NW79QB2P/LuItjLqGFrrR8eQgNYN1bvDintgerW4YOEbr58cVng4fYs7W0SUCq77tCzjr
	 +1+dlcrSlvv7Z+da3lw1+tNfjFdx+P/BaHHyMc/VTOFsWm8l8IPWIm2tV5dvBlXdDZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143891;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fTJPkkQ6Lqk3boDW74WM+MyyM+XONpfT97iju3CFESE=;
	b=Fv1+1RFaIHDPm2mlMPyWZFZKezX2XYzRSBHomAPb9qJmP53AZCutRIansQio+9qBrVXO
	 L9QqJQhTPBug8BlLHC3aC5Az2G3xHYiK6+M5UV2s+AnG5zbE0ISqzPdgUQDkcCKxwyTee
	 eqRS8xHjrazh9R662TIauCnUE61WUHCfMKC/gUNrwLOI5A9hK8g5CU6ivsGl2SEun0fOf
	 LB25NY1BfhKx9ybtTNRwP7HaGF6IsDNKaazSX0YSBR3LKODeXuQA1ouOHsGuJ2bFwqfr6
	 VxPbyXHVRg3r90hkCyEhcEdY/StXrC9e1x/HK0+nUfet60nJu03XW8FZ5Wh6Ho0bGpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TNyj5vga;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ghpbK4fN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3488E606A686
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3488E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TNyj5vga;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ghpbK4fN
ARC-Seal: i=1; a=rsa-sha256; t=1796143878; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=hpPd2NprI5yrjErjfTISydjS7yXHpFdFIUzJQgzBrY4ROdYgeLf1U/CQFGf8A+lOW4
    rfxKuLm2jPyuxOIMwtVUPj8iist2qhKnhlmrSFdlginIEwYw5XD7wmbRaa4PEU+E/Dr0
    L20xuaSfMGdANd4oPHkSMp/Vg7Af8FOCXPnRdw8qyPV7QXXuj++kw0t6CwcxFm7nRbgl
    mIN7JNAm8gE2HJmbbQgaYfNIDoVdUcT2YtleeparDxC+mewZ3scopI4PU53rMoHYVAGF
    3mXamOvreuRMssTMWeqrihPOuyzb/TllTjNcfaZkzbsOGi97AyjhOzgRfRT9mjsSZCWG
    iNhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fTJPkkQ6Lqk3boDW74WM+MyyM+XONpfT97iju3CFESE=;
    b=MhdiZKLJaV0Qmkzty6hCpcZt/V/WQYHUD6GLZRuOdawbHTnwidq4MUdTJqpYRLt6We
    S/J106dJcwhuzo5AvnBF/SCeLAbzAUuxmzVXiJJYyAqV2AmTgzHRck/bHHXi/HXz92s0
    vWfE8FVWd7qffF0VF26z2nVQ0vYTeVb7BYqB02YDh45uqvdCnWGmlj2suKyKyF51GpJv
    +s8vPrhJJ0COE6DFygupH3eAUcUf8Zv5StYM7tH2bCb7FlBvG0T/v0vZumJOaJMWG3h9
    H/APdyQ8ZvKlzuyErffyf+MoIacnEep127xfbMOHV/yfvSVzppO6FWmbHN24/YRepT0m
    CIzA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fTJPkkQ6Lqk3boDW74WM+MyyM+XONpfT97iju3CFESE=;
    b=TNyj5vga+AQff+wIOJ5n73Z3VaipiNXPiJD5ZuG/eDrr5/vV+l564BHl9Eufq/MqTR
    ti4U0lgfo8xTAV/bU2zSfjT6eATGuMuSnd6pHq6Ny9WkPUat7wyyYGwHE7wT8OPaeqy1
    P1jR3tsaqyo0HAgjfvhrHA49hwnuzt5Ys+bLsPfZkD+ETwHqRC1YO9brfGNESWOZ6s/y
    JbYnKs6EKTjOuj5lvebQ0NolZOm1CBXWewwfogHzChtBVcZIh71TfPtl8zsUoSqM5VlZ
    UmQDLGZqCCN+Tt1d7s3iukNhuIeIgfLIm1+U9i0xpHYe7OQlofiRRgGa1UiuWZ/W5AcL
    5dsg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143878;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fTJPkkQ6Lqk3boDW74WM+MyyM+XONpfT97iju3CFESE=;
    b=ghpbK4fN3lV9BzBg9KsZxk5xtUsmGhnHd+aatBxE0ajUzxjt/wIrnC7GRUuqWmjyqZ
    uajt95ADOUwC+TfIieDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpIGgp
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:18 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:18 +0100
Subject: [PATCH can-next v4 09/23] can: isotp: check the CAN FD tx_flags in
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-9-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=4091;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=zFEeHZPRQhIuP4B3nrQphE1pVg8AtWmxuWaWmvjSoUE=;
 b=6WneZMxUtnaaUjXwmS5AbNpq61Ln8VsMCGraFUTlXGLQvoaSpwTTimwNjmv1NPPgnn+G+nQti
 Qr9Ycw/9fAzBjvatPVOxE+uydmJr9QlBlZJL2HUcCBixxIc0Mf8aFOx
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

