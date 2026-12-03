Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298967;
	b=nf7PQzcCB55lq42VuwF6M7imWfOJgOXQfyE4QfB4QY2LfYoJj6Hx3w2tCGyt11gaWa+J
	 iY/1HndapmiFGAdBcXTmkNqYTyOjzabPVLUvZ0Oii6EumOTf675WWqKhRLIhlxuktkHST
	 FBKSSP4vt0WmTFkJHPelKkbmAMDV3vVVsMTCez6iHPsQM4E/BuhUZmhC3rY/czCn7fpLM
	 ORNGoGuGywvXliLagIRshUDTyJmdHcdrg3z/B3CtqZQifz4IHSMkqZymbjbt2DOkDKjFw
	 kUB6uud6tIdYEhDH1ewvNaRmjHgcjVBdDf3dMMyhL+7PpoQZq42X016hJiq2UN23aEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298967;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qgOe2NHKzE4OEmOzoN31hOidxMQfhMmoaxabYLY9Grg=;
	b=wGbVqSh2JHaNITlskZzkssahJUlm7mIznx0HmL5qrd/CouOe5Do4PyZ6+yf6Uaq+PLHb
	 c17JtnS/3fSW41CTe8i54dltQ0Nm8LIAmlb0+SvVIPoSb5t9/eEz/ZB4q+dzexV8GgqEE
	 4e9njTDq5NaTdSxyPTrPM4R21OxaL4s93+7SscOgh9SFgDfq0BjfNMy+8tD9TEtIQYgNb
	 GJgvxeO28JUMhCxHmmfQZq5In7cLyVky1G0cyRRS9kg7OpJhtMVpcPb63UZ5hNZzfnkut
	 iXWuFs+cDrd2ENpqEf08/6FhCJYLh4P/THuBtpuEKZIcZKUquA6Ke9WO36zsxAgrQzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fl4AKiMs;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=dRTuIBs7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6DE606A686
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA6DE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fl4AKiMs;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=dRTuIBs7
ARC-Seal: i=1; a=rsa-sha256; t=1796298958; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Jd7JwcZIQjjtLzQt/nmhyKM7BWTOJi4S54p4g8wp+VKwZu3/kCWoXdmfwQGHDf1gWw
    eNyyng5OO/xZJFuYTaQr6zJQ1uMRs0Uv8sSHexsdZmd7W8jnLELDE0s/CLLz9BA8XLy5
    dzR4p/MKIi5TufzrQTCJMHcTjKadyOR0/iPx6Nl55ghWMgkdGLgW/5B6ePVY6YnMa1zW
    KjYr1QiY/Z/jeejLsqKSNNPpllHV26RoBIPdZFDnE6K+bWtL1+Bp+6R/h6C1U/5RS/Ak
    zDXvv4fI0wGSWVvsPardQcGtJtt6sxNKopOQ3qe/aKtB6zSYbQ5Acvl9PgPd+idJ4ntd
    VFfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qgOe2NHKzE4OEmOzoN31hOidxMQfhMmoaxabYLY9Grg=;
    b=HhFqJqx6T0Y41fGmIFA+wh2nQDI0e5CD+ppKHzoZCmI05O8AtVC6McmYXf5y/MuZN+
    E+HQ0dnPiUp0z/CUnLeim7BdoNtMLZoAyaNdasIol8FhfQYFCbPyL0s5f7V0MfUq7Ksk
    Jl6f4d0Gki0cjwvgyVjkMeEbDHh8atL7QrXk0tjQjqeZqBcR7fSTPSZynsbLyHprFjKV
    Hl6s5r1sfwTMEuZdCusA7cuLU8Z87vVzUPQghJ5G6bjpl/c5TiWmhwah6PySHiAR5QkR
    4QH4M8Dhi5tT81Ff0aNTTXi9u8DEDDsvdnSkGu0gYqeWwYVDBIEVg6SO0hSGFd8FESbH
    kUXA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qgOe2NHKzE4OEmOzoN31hOidxMQfhMmoaxabYLY9Grg=;
    b=fl4AKiMs78vxewbblKwADup5wZfVqgYmNMxf1Cf3nbO3a9PSGqpN+tsE+hBm6kvNXe
    fjj//biqh7oZ47beAzPYbNU51/UuWam2f59ydsk2RPDTOhszK/NedZexLmgsSDfr507p
    Crt/KeJ95ISI1gFTlQTUh7vYfXAgWaaC/j+GTgKqN92OhdEjjsjLWTuPtTjZI922IVZ1
    adwRwmXeffFK2uEke9qrzIP4LXQWHIocvdK01htpqiEXDGGFGeTtGF0BV0z7oAsSdg95
    LKYXb+/yXGEu/jWgcmDENAXF8aLWnNskD/UALZN0SW06ohoB+6Fcj92EkO6iN4EGKgoY
    cigA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qgOe2NHKzE4OEmOzoN31hOidxMQfhMmoaxabYLY9Grg=;
    b=dRTuIBs7UwGG8wzTSlwjz9GPlhcspWbRBolyfCEamJh5yUl0hFEAuRQdvfaTXxisrW
    DP00kx38zqauvpzSOdDQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtwSQz
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:58 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:00 +0100
Subject: [PATCH can-next v5 10/24] can: isotp: check the CAN FD tx_flags in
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-10-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=4091;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=hi45E3xd/c8XyEV29uAwdxjs9lmUPmuI27J97Db7XiU=;
 b=eX7hPRySyEZcocpNrxdK+2NWHJ5u43ne3uWwsAM07cgH5sVL1U5fE/kMer7TpxwqZDGU0B3a9
 eNJqDTu9J49DdmiwUQpvWysvV2o3M4m4df3Y8TJoQmB6uzo9iUbH93K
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
index 139bca8cdaa7..bac298ebe6bb 100644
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
index d1f98c8d5c85..811cbe8dd781 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1820,12 +1820,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 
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

