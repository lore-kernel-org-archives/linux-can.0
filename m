Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298966;
	b=cfK4hDQt38RzUSaOIxj/xVFyGpIekx5WGVmXy14iOUgNdZ8mv3t4YX8xfGqoDcssHYOo
	 9t2WgoL36anTkXs4fgJ7Eml3xgkZVHM2JDR5mLOKQ69zNj81WFMmHcPwpwrHV4FUNO/kf
	 iuJK+ji+j8vAJQzPAC8HX/UW19SueK/nykTNB0bRvhEwlRp9XfrKqpFc5H2czN78eRD7R
	 wOR7FLu4cxjW5kVEDGFvcpzPMuTiF+pUDtWj8nsr/WLTT2j85MCJJRolgIY7IWEziOx/5
	 14y/32v9vY9mG8zVi+tTeFArJMl1CxMxCWRUhINIkDaFK8mCynXrcuNMRXlExffFm5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298966;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GyONmqtaK507iCSnnFVlQBaiqck9N/TFTunJshForEo=;
	b=oj/0N+A7rxE+GyhPwp2RUcjXrEj9/C1WcQJ0oVEaUY45jkSaMSI4V8lo/wfdtUEW2Mgd
	 oZlVNmiZA2iLcosT2h9+ZLgGqVo8A2xJpkZhDPC2hIoDXiUol+CrLX7nsTnhAgtWSLEdI
	 pDWshjv3hdbTn7LsZfo9fB7dvxSn8OdQc1NO1VPcHFaUvuYB2D6P33UOcePxi2/E2c4zN
	 +GT6BcD8U9+hxYDar8/9UFc9qpBMukCNAKIJDyqU+dKhKP0M0ReInn2K4r4CZAeia+VQB
	 NF6p/6Px6qC8PC33qhHtxffnYlHvKKwedVsrbCS3LWWE3j3fTMIbcCcXwQ6FY+HoTqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=E7rTxvvz;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=iIVe9+da;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946D5606A334
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946D5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=E7rTxvvz;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=iIVe9+da
ARC-Seal: i=1; a=rsa-sha256; t=1796298958; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=gnd3R+5vhjJqnaV0N8kgaze2IkIL2PJ64kiveJSlbFB0/OdGhMzoP7om8l+0ggQRgS
    Zd+5i2E0GfQc7wq1+yRbVHQm+VIDewmW52AtReI2W8Ot5pSF1HBFgRlGzGL8Cu179K8u
    RwG7Cxcq2t+jabzddMbmJ2hrpoHjbKGS/8H1uvTWx0xx6MZU/EgkjCda0XllwYwP7Nkk
    f8dyUkesT1UYJd1HG7p5TzrHYOlwSauIF1D/0YmuHSEwcz3wYbUbKn7UIA7YDIcMe3ty
    vjFFx8xDJJzHFGJGYeiZrr6q2YhkoPkkl+ttAAKYUJGKoMrEsCRTfPzArWfThb2mowS3
    KdVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GyONmqtaK507iCSnnFVlQBaiqck9N/TFTunJshForEo=;
    b=hsxHqScQOwiD3KpiG+7FVX+dpkvoskxnXYlIJkkIPnKAlAzlMkmtF8jvUduJnuuRgY
    N3yER2SemUu1LAX2oRKfeCgsm7cfI0JuI4HMFwlGdW5c5l6b44nRoajY8+mj923dJA5j
    BfsmoHmUXWSt5CXZTLF2l9Dx/p/3ChRheijuoxGJ5ODwChUE5mNpprSHlHgNSwmFfdPf
    LwC5BzuZieWf0K8tIsLnvod3jgXgwe1C98HEkUDK2yCp9xWMzIoG+H5i8idWFx7q++7E
    jPWlWFzwaL7YJqHRPV3A0F87wZLjZOsdiN9JjKOMDzXX33i0E/ax/Eoq5z9GewlYLz+e
    0MAg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GyONmqtaK507iCSnnFVlQBaiqck9N/TFTunJshForEo=;
    b=E7rTxvvzf//KGDzvBCCmhWHmo8vvsfI199iUF1sLX+UOVayWzkiDNbbe1ZixYXMQGf
    8vWuEo49NAwxYT+NQUMPQrfsA57H0XpgMe/WHvHbmKiv9FdHKjrVfRU7JjuvHm4KIi3O
    IJew2ijk0V1V3EQAXf01tFVYZfmHcNwkViJS2obGsYWGSlqDS0cwQ7gqMWk7mGJrtS8H
    Tq3RM/Wxa2CqjmX3k+C1e4CZ6mhKjHXaXOtkb84/vaZHIckbXO3tUzPZwSh3BUyjxT3P
    jUzK26+LkidDmJIT1PQkTD0VTwWap3i2uMZLRBmAld2sNZMuVmOXj/Pkts/Lp5XV88Xg
    G98w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GyONmqtaK507iCSnnFVlQBaiqck9N/TFTunJshForEo=;
    b=iIVe9+daNT8EwBczzuK9GOSchAhDA3hWlZWbU3UhsuJVMtV9JWcia+gIAsutGfESED
    H+YqkjJLrOcOpPsws3Bg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtwSQw
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:58 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:55:57 +0100
Subject: [PATCH can-next v5 07/24] can: isotp: limit the frame transmission
 time to the N_As/N_Ar timeout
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-7-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=4497;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=5XXm37Bj/SlYwyDxlS1CSVRGtenQ/X+P60QCJ+Q0iSY=;
 b=TcM4G40SaI8bQDWf3KeShCs1lB/posgX9yjEW3B8or0ICxDCnxfrxXGrWV0ui6F1mUYcUz8E2
 QgnLWJHI66iCShAdcHRbrgSrax41ymP/8awTCGodepiwVppWHEGuNNQ
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The frame_txtime element of struct can_isotp_options is documented as
the frame transmission time (N_As/N_Ar). It is added to the gap between
the consecutive frames in the tx path.

ISO 15765-2 defines a timeout of 1000 ms for N_As/N_Ar, i.e. for the
transmission of a CAN frame on the sender and the receiver side. So far
frame_txtime accepted any value up to 0xFFFFFFFE ns (about 4.3 s).

This is an intentional tightening of the uAPI and no bug fix: reject
frame_txtime values above the N_As/N_Ar timeout of 1 s with -EINVAL
before the options are applied and document the limit and the unit in
isotp.h and iso15765-2.rst. Larger gaps between the consecutive frames
can be configured with the CAN_ISOTP_TX_STMIN socket option and the
CAN_ISOTP_FORCE_TXSTMIN flag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst | 11 +++++++----
 include/uapi/linux/can/isotp.h          |  1 +
 net/can/isotp.c                         |  6 ++++++
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index badcd16c070b..32d324543d65 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -206,14 +206,17 @@ where the ``can_isotp_options`` structure has the following contents:
     NOTE: this is not covered by the ISO 15765-2 standard.
 
   * ``CAN_ISOTP_DYN_FC_PARMS``: enable dynamic update of flow control
     parameters.
 
-* ``frame_txtime``: frame transmission time (defined as N_As/N_Ar inside the
-  ISO standard); if ``0``, the default (or the last set value) is used.
-  To set the transmission time to ``0``, the ``CAN_ISOTP_FRAME_TXTIME_ZERO``
-  macro (equal to 0xFFFFFFFF) shall be used.
+* ``frame_txtime``: frame transmission time in nanoseconds (defined as
+  N_As/N_Ar inside the ISO standard); if ``0``, the default (or the last set
+  value) is used. To set the transmission time to ``0``, the
+  ``CAN_ISOTP_FRAME_TXTIME_ZERO`` macro (equal to 0xFFFFFFFF) shall be used.
+  The frame transmission time is limited to the N_As/N_Ar timeout of 1 s
+  (1000000000 ns) defined in the ISO standard. It is added to the gap between
+  the consecutive frames.
 
 * ``ext_address``: extended addressing byte, used if the
   ``CAN_ISOTP_EXTEND_ADDR`` flag is specified.
 
 * ``txpad_content``: byte used as padding value for transmitted frames.
diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index bd990917f7c4..a2e5aa6f9e82 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -72,10 +72,11 @@ struct can_isotp_options {
 	__u32 flags;		/* set flags for isotp behaviour.	*/
 				/* __u32 value : flags see below	*/
 
 	__u32 frame_txtime;	/* frame transmission time (N_As/N_Ar)	*/
 				/* __u32 value : time in nano secs	*/
+				/* max. 1 s (N_As/N_Ar timeout)		*/
 
 	__u8  ext_address;	/* set address for extended addressing	*/
 				/* __u8 value : extended address	*/
 
 	__u8  txpad_content;	/* set content of padding byte (tx)	*/
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 7b88b3ace919..2ef4cbc9962e 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -125,10 +125,11 @@ MODULE_PARM_DESC(max_pdu_size, "maximum isotp pdu size (default "
 #define ISOTP_FC_WT 1		/* wait */
 #define ISOTP_FC_OVFLW 2	/* overflow */
 
 #define ISOTP_FC_TIMEOUT 1	/* 1 sec */
 #define ISOTP_ECHO_TIMEOUT 2	/* 2 secs */
+#define ISOTP_MAX_FRAME_TXTIME_NS NSEC_PER_SEC /* N_As/N_Ar timeout */
 
 /* so->tx_result[so->tx_gen % ISOTP_TX_RESULT_SLOTS] holds the packed value
  * (err << ISOTP_TX_RESULT_GEN_BITS | gen) for each tx generation slot, so it
  * can be handled with a single READ_ONCE()/WRITE_ONCE() access.
  */
@@ -1745,10 +1746,15 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 
 		/* only one broadcast flag at a time */
 		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
 			return -EINVAL;
 
+		/* frame_txtime must not exceed the N_As/N_Ar timeout */
+		if (opt->frame_txtime != CAN_ISOTP_FRAME_TXTIME_ZERO &&
+		    opt->frame_txtime > ISOTP_MAX_FRAME_TXTIME_NS)
+			return -EINVAL;
+
 		memcpy(&so->opt, opt, sizeof(*opt));
 
 		/* no separate rx_ext_address is given => use ext_address */
 		if (!(so->opt.flags & CAN_ISOTP_RX_EXT_ADDR))
 			so->opt.rx_ext_address = so->opt.ext_address;

-- 
2.53.0

