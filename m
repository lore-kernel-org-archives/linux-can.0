Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=eL0pqfWBk7Xxlw0CIDOHInmSTgNyZZUa2hdVaUZY/WtMEWnzSyWC/QNzAYG6cmN9Xw/c
	 SFKeQ9rA6EBZIw3yszKmISIGpDOOJULBCKTy2DhTVavh0SE6QTAu4s2M27+TWwMLlfpHJ
	 nsTd3RJ8ODOqlNeXIt+5negMGxMl9KTEJcs8pAaazlrTz/jKqzSH+dc6+4eACqQICs0+K
	 7MaKEzKRYukPkoFskTgyEjcC5jl/QBXZ8ZmkUQDrGFWg5/8kJLspsiMRo5acPnsOG0/FC
	 MPSJOZ1qzyVVSPlVWz38fa+ahGPvAplul7tewRGE/jrloCPHAbQIk63KP0RccCyQi4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FmhcpN4EdJa9Y9nmVUctnZSmHvNSIfUtg5X9MHij6ZU=;
	b=opk/UhaQ2tSLpteG11o7kbrt5Eoxx6WksVLrvnLE4OTPnLd1YxeHnVeLYV4NZlSireAa
	 71WR8T71RuZb/9+AXo2Q4LW2/P6PWrzlBwuCDcLq3jjrmIC0bAAVk1yor4FuGKYhKoWpO
	 OnFdjKlBFy08OprqLu7udluHCYjwCy8uqOnIoST9jXpsSEM5p9xfEIPV2lJK/WcFwSTd8
	 u/Cko550PJ21RBjU60Ovn8yZ+TUP0n+9HSLPTmJ+3zbibjzpgN7APjExRSDHQUC8RI6yH
	 20PBPny2S8cjSeob7gy87/WvTyLcVjhwK9lhpD2hWyA2Wf6quJw0MZqUbP2j5lJwLZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="g/i34rS1";
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=mKfYYLEK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A79606A330
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A79606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=g/i34rS1;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=mKfYYLEK
ARC-Seal: i=1; a=rsa-sha256; t=1796737342; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=a61tDZyxeQO2d3cz6SyFbcVoCn3x+zhOTkFBro+ozMECU4p7aI/QhblcFHw7YluTWM
    4yeXEgmuow3Mip03eGunyWTi9Z5+FdEZ5IZD6s02qtzkCx6gbrYBVkoM28TL4iZd1FHT
    rpAkqcou1Vs5jJ3vQQ/pW98kbavajtwD5JxWVakJk2Xzy+A+9MEifjYJi9DYC+a/CwcY
    U9/aHblZQ5RmkuAAIU1oazu7WEKs+/Keg023LX4iTu2aerFVwGqJAK+AHy/iyJFFkOIq
    JTecM2rYdZktDiADlRGn2OC4w5wgy2sdUR41d/cWgzxy49+Cj1CvwmMwCXrzKdOfgJxB
    jdqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FmhcpN4EdJa9Y9nmVUctnZSmHvNSIfUtg5X9MHij6ZU=;
    b=AzGtyQpPwbjkkXaWIiKjrM8NAzWzuHu+Tf69NkPROIftfvLWKQMU33P6/WFFbXUlZY
    4XQ2hhLIJux56B7ByPdyyLRmT6kfT9TihFUY96wZPjdMlglCVlYVSSD7CM590qM9pKpl
    WEZjDl9EUtw2BlOYyw79Xo9lUeOvdTtKJKfgS/z3mBDmAZhpecgfGE0hCezRFfyTpzoA
    LdrpsE6zZsTnBZeHgb7AATIviAicIVz7rfRz7jWvwNJHYXbzrV6r95b+VuR+cZ7zG7Z2
    dcBo9rve7978ByUwiOdWP4pdT/869y0BL7vC99cb2SwuFMQoP1egibjYnRVtexQHlW1E
    405w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FmhcpN4EdJa9Y9nmVUctnZSmHvNSIfUtg5X9MHij6ZU=;
    b=g/i34rS1kzakVNrKDoMwvPV04NjNZh8/EmNVAYpD0O3GhyysWwQGbsDw32OhOqAzR3
    jIRKbplueH5AtAe57rGa9uSeaI7GAVm7/pGVm9QGgsz8YZZxM42YTuWK0INjTzofvMcr
    IWCBiG/XAB77zchsUMo+lb9OhbDA3rRHh9a9b0M0rXBVk5KCQf/OEDtkuwz4FITP+BsR
    ej4QBOdVGWWwb4VF61q8e+CIa2XnGeS05vuMlgUy9HdiZmnCnwA0pnBSeaaenekyLWFr
    Vs9OnP6yb+Da/x1iaTHbF7Zc6QrQ8XEsDW3dkDE7gTTGMpR7C4dbs/vq0vF4CtNeV2vl
    s56w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FmhcpN4EdJa9Y9nmVUctnZSmHvNSIfUtg5X9MHij6ZU=;
    b=mKfYYLEKvk5ZTpyIcE94EULW2z+oOA5BK/YMyn6/xaFGpnHzB34x/V/c8+kJQcmUM4
    V67wDm3ls1bUdV/ugWDA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgMwdP
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:22 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:10 +0100
Subject: [PATCH can-next v8 07/24] can: isotp: limit the frame transmission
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-7-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=4488;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=YlCcHaUdg7fH3uNKFkAx17SVOgDVB2+txpSgq97+QH4=;
 b=/wFarx58HiFUIj3VNwGrtqjM/bwmsB9/G5LR19bj5kQ93+XJoKta2GPDxwebkLUFm/TfmJUn5
 YtEhoF5EfXtAWSRYJl699IPvEpFWol5bGqhvf5c/DCQIgfs1M8pLPX/
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The frame_txtime element of struct can_isotp_options is documented as
the frame transmission time (N_As/N_Ar). It is added to the gap between
the consecutive frames in the tx path.

ISO 15765-2 defines a timeout of 1000 ms for N_As/N_Ar, i.e. for the
transmission of a CAN frame on the sender and the receiver side. So far
frame_txtime accepted any value up to 0xFFFFFFFE ns (about 4.3 s).

Reject frame_txtime values above the N_As/N_Ar timeout of 1 s with
-EINVAL before the options are applied. This intentionally tightens the
uAPI and is no bug fix. Document the limit and the unit in isotp.h and
iso15765-2.rst. Larger gaps between the consecutive frames can be
configured with the CAN_ISOTP_TX_STMIN socket option and the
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
index e10f4f7bf711..d327b56333a0 100644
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

