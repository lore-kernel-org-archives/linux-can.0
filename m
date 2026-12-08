Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737355;
	b=5a7gUDNmZdihvAVn/y4jOu+ygpjoelSL39xYhmvemu5MmBpYlyFbF6L8+R9pWj9MlvcF
	 JKv9LsQ2J1LpKiXohIL44ZxgcKGDZMlQorXQBwGNi7eUvAI9XMdW5Jwwo+J6jNV32Gxm+
	 3GvUC/o0uENrRpesgmNNfxytxuKr0N2oY5BjyCD4uWg0j2vwrDoPCsSuzv+qjcY3XpT8o
	 hKkFdKjlrYd6K/XqnB04Bgb+1rGf+sX/Ll+SFvbXIiFWkG7DHFr1lqe3dzr7xtymHQyNl
	 qa8N7xAsKk6DCtaLd++/S5Ob6UY0k/pk3LxzOipxrPSfqErlTTKRwIP0OVk+rp2S3Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737355;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CBT8xE8++rMHXn7mT6K1UEATnWnLVt4cGfCxLqGFoaw=;
	b=jPleXxaIgtpcX+L4b7tfZ+YwurL6LHN/K17GKLVb5dX+ejJEGtiMwBt/FDi734m0pkAE
	 sx6iPPItMXNkNHajobV/3tm/g/WJwVCENQI9i1WnMICoMGwW3604CPPLuB49+bYhtaQe0
	 53rdSDeMgSGXUzQomkx8d/IntsRYHvpdhLenDMNaHUxwib93yIcmqKjDmnJgv5STMcKDl
	 iJ7Z4RWxIOj5xOOcOqDfuFXzXK/vLbGGAFjUsCoLx30yjsZSE/4mI7bXiYHE5WVmQ4410
	 o2xNpvauTD2WOwpPRy+9N29Hm2HFGd3GK0Jckffgl8tNgmHSIn4JPisnh8mYQr+zcyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=J53KzvW+;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="/ClQsgtR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A1A606A33E
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A1A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=J53KzvW+;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=/ClQsgtR
ARC-Seal: i=1; a=rsa-sha256; t=1796737345; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=lh6mrtS3Hf8Rpb72zADGAG5njfnguC3mf6VhJIyoTZoQugF/cSqRMyXYCPj5RfHinO
    N5s2dSPJYhaOLptsDYzaAn6mASwg/7oZTiQoPIXRuCFi6JU8ZPdPGFdr1TzJzxqZ/BGA
    2tuK4AF98xcfvAdtUY8d0vstD8qSBlN/vg3/8kM5OG8L4awc9crpOEFj4yEH2nW5yBA/
    cbFpT4w0v3G1QLUb+Ut0IuhtBAzkaviaxnERpFMjlDvSJXiFTxkj3lWJzLbRe2F9ZUDh
    ST2pSZCjBIUZO2eo71JARAwbon49huKFGpeNaBTlBxJfkm2sfgoqat1MHHObVKnVIYNZ
    x6UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=CBT8xE8++rMHXn7mT6K1UEATnWnLVt4cGfCxLqGFoaw=;
    b=YYOdDSxNgN6lfJKMOLC7Zheg0CpVZWlaA413yV1HMW7yiKlGkZmZ5b3SyYUdTVVC3Q
    tPti/YcecLeqhqxoiSjkGb93iZfpfn7pzZkqiafHv5Vxqu17gWJbV1oAgG2a3wyImBh3
    DFzBRp5/owJuC6JqC9fNUssvRoEkTg/FwOxZ/EEMeH+2Bq3iFI2IFgchmWcl0qboWJnX
    tlnHD5DXFGaTMq9WQDkDoMhH6Em+Ste89tHVHgVawK4VtYmpJ7v6NeDtfwb05RG5D71P
    BXnITnojyRJGNNCMPxHfpoUTQSRYiqsW5lZGl5u4mbckYWSFvP+yV9Tf7EeLYawq3xqk
    VCIQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=CBT8xE8++rMHXn7mT6K1UEATnWnLVt4cGfCxLqGFoaw=;
    b=J53KzvW+qdJ243zpf+89Yi7IVSKqH2ruIfWXc/VSP9JnX60tGKn7O2/Jff5heWfgDM
    Gvr1bYynVczhjDNwqF1Jq2EGWRC3maXPKqOtWIKh53/ieRDePH7+0Mu+KVH4e9wGzcy0
    MYEXuXgKa+4mIi212/oY9gdh7nOcGU4Ia3neNGFgoz9xesDSitOsVyRxeQDv09Kc+yqq
    45zvX1P/aifaa8JplL3S+lzNAS9gC8Cf1pVqKq07a1nc7xOALCW9E1TCApjrDWcAgPIq
    hP3j7NmKbwJdZVaYrHPqz48lM+3SzKR15MFodwl9g1OjEzyD/kpFqBME6GYVlbiXuB9M
    OuGw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=CBT8xE8++rMHXn7mT6K1UEATnWnLVt4cGfCxLqGFoaw=;
    b=/ClQsgtRcmFp1OvnNKyUf8VPSfOO3qEWIW1u/DJKUyjvkI7AwGyMhI2q00FDzFtDDi
    yRbiGDRqobf7N50eaODw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgPwdg
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:25 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:27 +0100
Subject: [PATCH can-next v8 24/24] can: isotp: introduce
 CAN_ISOTP_MIN_TX_DL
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-24-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=2673;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=qNZDHCx8hz7njUaeoxBQ91EcNYXG6xOq7HqchM3qwss=;
 b=mYjbtNNumDU/0oOWFqNB6WgSO8WfstBvzSqjecB3CEcZc+T0BuNXZ4reL/C00pZR3j95Y5uOz
 ApvnQgEt9DhB5S1Qlb5PfXiCd09jSYmbpLlx2Ovh6iPmRDeXpL7ulmP
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The minimum TX_DL value is 8 and the CAN_MAX_DLEN is also 8.
To not mix the intention and context of the defines introduce a separate
CAN_ISOTP_MIN_TX_DL definition to perform TX_DL related checks.

Use CAN_ISOTP_MIN_TX_DL where a TX_DL or LL_DL value is checked and keep
CAN_MAX_DLEN for the checks of the CAN_DL of a CAN frame.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 include/uapi/linux/can/isotp.h | 6 +++++-
 net/can/isotp.c                | 6 +++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index 8b1cf7cc68ca..a4a325f0053e 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -157,14 +157,18 @@ struct can_isotp_ll_options {
  * These default settings can be changed with the CAN_ISOTP_RECV_FC
  * sockopt to behave like other ECUs. The reserved STmin values are
  * rejected with -EINVAL.
  */
 
+/* minimum TX_DL value (link layer data length of a Classical CAN frame) */
+
+#define CAN_ISOTP_MIN_TX_DL		CAN_MAX_DLEN
+
 /* link layer default values => make use of Classical CAN frames */
 
 #define CAN_ISOTP_DEFAULT_LL_MTU	CAN_MTU
-#define CAN_ISOTP_DEFAULT_LL_TX_DL	CAN_MAX_DLEN
+#define CAN_ISOTP_DEFAULT_LL_TX_DL	CAN_ISOTP_MIN_TX_DL
 #define CAN_ISOTP_DEFAULT_LL_TX_FLAGS	0
 
 /*
  * The CAN_ISOTP_DEFAULT_FRAME_TXTIME has become a non-zero value as
  * it only makes sense for isotp implementation tests to run without
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 0dddc39f3ac2..4032f83bf36a 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -629,12 +629,12 @@ static void isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
 			return;
 	}
 
 	/* the PDU must not fit into a SF (FF_DLmin) */
-	if (so->rx.ll_dl == CAN_MAX_DLEN)
-		sf_max = CAN_MAX_DLEN - SF_PCI_SZ4 - ae;
+	if (so->rx.ll_dl == CAN_ISOTP_MIN_TX_DL)
+		sf_max = CAN_ISOTP_MIN_TX_DL - SF_PCI_SZ4 - ae;
 	else
 		sf_max = so->rx.ll_dl - SF_PCI_SZ8 - ae;
 
 	if (so->rx.len <= sf_max)
 		return;
@@ -1259,11 +1259,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		err = -EINVAL;
 		goto err_out_drop;
 	}
 
 	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
-	off = (so->tx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
+	off = (so->tx.ll_dl > CAN_ISOTP_MIN_TX_DL) ? 1 : 0;
 
 	/* does the given data fit into a single frame for SF_BROADCAST? */
 	if ((isotp_bc_flags(so) == CAN_ISOTP_SF_BROADCAST) &&
 	    (size > so->tx.ll_dl - SF_PCI_SZ4 - ae - off)) {
 		err = -EINVAL;

-- 
2.53.0

