Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476808;
	b=NGSgsa/M1WipBEugLhkwQF6xY/q3IpjTTSYsnUYtJyPI1TOhQanWfS01IaHl5ok7VKa4
	 FWN2LQr1sRrd19NV4/MIaX5gRwFuGleX+z8YHkUxIScLGaP8wsH+ewaeFLOMheH58zdT8
	 0wfQdnbkOKAwlgQME2i0RamDB1QBMNEX9BERBOYLFQsyWs8JzK4FAJCBKI3FJVwQ5laob
	 L3f4RQpobw8iNcNlkz41PDj7lzLZMzL6wgzomItSPyo8y9m7Dd8Jl46j5G6rKpbf6BSbK
	 7/z2iaCmMC4Jiyr+3aJJjvjDRLAa0ksvPikhsdbBWzuHHTv4/JR7cgq42oWhOfTf1UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476808;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iiAYPk+0PyDewv50ZnemfuLQkMitf3PoKZjHpx6oa4g=;
	b=ZP+FQMEujv9xCbj1yR0XdY7cclh4XVb/GGZVidLSk3lppyLRKoFwLGKILKpGsaktAhvd
	 n47q1bTucTmF+rd+6hUpjoepJsWSIWNp3DuyBAgf7FyMLsoldyTe8gw5/6Ma1npxy9TTn
	 CXH/pRnxUQB/tvejdRpHijm6lTORsPoCYh5MTY34flp2WHBvTQO370hobKpeloGvQUhks
	 Ohxi0FAPsHI38PyPWsEzjSxO405fJMR0HmQle0v3tdckxHQc/8kB13yMZy5jTJwlGZrsF
	 TuifykExXw8NYzVEgV5qQpouqBGoUAyPcEd2ltC/KBzsrTYbH5d8RED9LRe2txtpkSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=DlaU14R+;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=QDKE0SIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31C8606A33B
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F31C8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=DlaU14R+;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=QDKE0SIg
ARC-Seal: i=1; a=rsa-sha256; t=1796476800; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=prlLcQh3dPrlXfnpI/YS+p33ryUxM79G9ZaQgW3U4kG6Pddn7eybpB8vKPjeArg1cr
    Qxq0DT3ZNtKmV6pf/hhfgtAe840G8WN+uXpHVmMeqqowtZoEV0MvwDbGptxtk5EhCWFY
    ImzHBoLzR3PK6ObB1d/maeVAznYQPX3Y8IuLk/naFXpDPZSdgiu/4AfguNJ+cuZCTNh5
    1jIo4qdiVafquxgv5YkSHTkKYoYsKLgm6rIMwYp9yQuiMmB9hHyD7PHv9uub8wbiuZAG
    tpcDR7J7Er6hICUL1wTIZejJVEQdv/5ekO+rB4Ht5bGAUxrQgzxcYQmnMsKou9DPLRIe
    QW8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iiAYPk+0PyDewv50ZnemfuLQkMitf3PoKZjHpx6oa4g=;
    b=mOeXbaZ42ctgkPrXh8KfJ0aVPQV2JfMUk+oQL7utxVwRcoQNTgUxXG0Kx+3lKG76/G
    DExB/cPFlUhoiCk/k2lu4DP3PvLY4djGRt4EUu7hEdL0qOxfgUOTKFjH6Mh70ldEk0Jo
    tp2LMYGtu+I3TpXIHi/gn54DhUQ5mMipl5aSzqGmwDYiefpY9jEBDCmb0Zune5xs65M/
    LrFG5wp1oyrKDaqghFjPwKef6WCJ3SnEjRePj2bewiSB2E2SAlsLBTsJPdp82BFI5Ukx
    mfYRWHa9nUDM7OSJg7P6QQmIz5S/fo+Rs3DFXwIGeINSqzt73lmL6K21FhLLVAkuUVlA
    kRUQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iiAYPk+0PyDewv50ZnemfuLQkMitf3PoKZjHpx6oa4g=;
    b=DlaU14R+jhzJ5IBvVL0Yl6po4R0TogxrFT6QqmTjwmaQ0f/J93u+7SKZyuOunI/eW9
    ON15Y2rvw5WsHaERqfqlAvgGeVHX3iq8qNV4uoiHEzEknc+Mz7iOdKSbhSnjDjTUP+3Q
    1nIofO3tCy8PKOj4YGAOTYb+oeZ9O1y/oMbzvwEKBiKpt6L0GDa49UUSqslHGHzPF8II
    9djp5YTgkpfHBLR+gXJZUyET4/ehsGuSGYIwryJuY/o3/EtEFQRr04zUMkRzgdVH8D+r
    vMRRI2/ADQuiAi02orEm0MMGaXW4mcwCZSsaR35QXZ5AmCuQL3m7+YyjsVljnzXV35xc
    +Kzw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iiAYPk+0PyDewv50ZnemfuLQkMitf3PoKZjHpx6oa4g=;
    b=QDKE0SIgsod7HvneiHITZzs+orwN9iFnUp2txCKIuJNAx0rkdGfKyWryZcxM57VaBs
    iXKzOILFOg8i92OZWnBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK0boH
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:03 +0100
Subject: [PATCH can-next v6 11/24] can: isotp: reject reserved STmin values
 in CAN_ISOTP_RECV_FC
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-11-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=4049;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=RfGAajSTFidLUMunAMcM3ll726Nl9tKmrY9j8no9AHg=;
 b=C5xwTL8lLJY5JM3iRUJ6SnthMkQMtNQWHo8dEfyqyKl7xnbPbFWuCF/he7R6D6OsZwPjCcvUj
 Nv89Jhz4hU8DTlJhdcpHuEhsPDnWLrFMu1KRqQfloCKqO924UrY91RY
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The STmin value of struct can_isotp_fc_options is sent in the flow
control frames of the receiver. ISO 15765-2 reserves the values 0x80 -
0xF0 and 0xFA - 0xFF, but CAN_ISOTP_RECV_FC accepted any value and the
reserved values were sent on the bus. The sender side replaces received
reserved values with 0x7F already.

So far the STmin value was intentionally not checked, as stated in the
remark on the CAN_ISOTP_DEFAULT_RECV_* values in isotp.h, so that a
CAN_ISOTP socket could also act like a non-compliant ECU for testing
purposes. But a CAN_ISOTP socket should only send flow control frames
that comply with ISO 15765-2. Flow control frames with reserved STmin
values to test other ISO-TP implementations can be sent with CAN_RAW
sockets.

This is an intentional tightening of the uAPI and no bug fix: reject
the reserved STmin values with -EINVAL before the options are applied.

Update the remark in isotp.h and document the rejected values in
iso15765-2.rst. Additionally fix the name of struct
can_isotp_fc_options in iso15765-2.rst.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst |  5 +++--
 include/uapi/linux/can/isotp.h          |  7 +++----
 net/can/isotp.c                         | 12 ++++++++++--
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 7a0adbcc0969..e0f7df0a6043 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -241,20 +241,21 @@ to provide the communication parameters for receiving ISO-TP PDUs.
 
 where the ``can_isotp_fc_options`` structure has the following contents:
 
 .. code-block:: C
 
-    struct can_isotp_options {
+    struct can_isotp_fc_options {
         u8 bs;
         u8 stmin;
         u8 wftmax;
     };
 
 * ``bs``: blocksize provided in flow control frames.
 
 * ``stmin``: minimum separation time provided in flow control frames; can
-  have the following values (others are reserved):
+  have the following values (others are reserved and rejected with
+  ``-EINVAL``):
 
   * 0x00 - 0x7F : 0 - 127 ms
 
   * 0xF1 - 0xF9 : 100 us - 900 us
 
diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index 7f9fb59bad71..8b1cf7cc68ca 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -152,14 +152,13 @@ struct can_isotp_ll_options {
 /*
  * Remark on CAN_ISOTP_DEFAULT_RECV_* values:
  *
  * We can strongly assume, that the Linux Kernel implementation of
  * CAN_ISOTP is capable to run with BS=0, STmin=0 and WFTmax=0.
- * But as we like to be able to behave as a commonly available ECU,
- * these default settings can be changed via sockopts.
- * For that reason the STmin value is intentionally _not_ checked for
- * consistency and copied directly into the flow control (FC) frame.
+ * These default settings can be changed with the CAN_ISOTP_RECV_FC
+ * sockopt to behave like other ECUs. The reserved STmin values are
+ * rejected with -EINVAL.
  */
 
 /* link layer default values => make use of Classical CAN frames */
 
 #define CAN_ISOTP_DEFAULT_LL_MTU	CAN_MTU
diff --git a/net/can/isotp.c b/net/can/isotp.c
index cea50bd78632..01079ce4fa45 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1806,13 +1806,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 				so->frame_txtime = so->opt.frame_txtime;
 		}
 		break;
 	}
 
-	case CAN_ISOTP_RECV_FC:
-		memcpy(&so->rxfc, val, sizeof(so->rxfc));
+	case CAN_ISOTP_RECV_FC: {
+		const struct can_isotp_fc_options *fc = val;
+
+		/* reject the reserved STmin values 0x80 - 0xF0, 0xFA - 0xFF */
+		if (fc->stmin > 0x7F &&
+		    (fc->stmin < 0xF1 || fc->stmin > 0xF9))
+			return -EINVAL;
+
+		memcpy(&so->rxfc, fc, sizeof(*fc));
 		break;
+	}
 
 	case CAN_ISOTP_TX_STMIN:
 		so->force_tx_stmin = *(const u32 *)val;
 		break;
 

-- 
2.53.0

