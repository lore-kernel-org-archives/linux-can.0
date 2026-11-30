Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044940;
	b=NJragbxduUZobWezVrIuodFqYKkd911+bBBj1Svk8hS5HuG5AimPlSsIdzIitd1KMMX1
	 Te5/FQCZYHfoPnkXcfB+Vvvn6NgaJdcqpKujxHbSyVSA1+V9knb2oMmE9f0tAlxoIN1aJ
	 mlPBy5F6d9ETNkcExu+F+idbUz7IeU1N0fg7LPxGEXlt+ctNIY03UrqBsXdfsFSGtQYry
	 c1AkY5mK+/eaZI3Q/WWS+EatOOW8+AkZ+W3wcJ+53cC7Vv1K8iRNPkP4EGIKdAgv9tC7c
	 vymmi0Zzf8Qvfj+E6mBu65eb/952DnDjEVvulzxr6YVh/a8qCEVgaotx/3LHC6mPOwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044940;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GEwURCUvSsAkKubclfUAz3FkkHo/gDUCXf0uW2nMwPY=;
	b=pp1bisY3tprrkQiRkuoqsPVARvw8vp6vFCADvTtuU+BV/Z0EI5Yre9NzUMKh+Pvwt3Yw
	 OMUb5Kmm/qhpqiK40LOD3PSbIqbhst2+jghG28HyUOGexy+q+vuMB7i5vORBeUo+qZ72k
	 0i4FCfEkiSPJCARLRR7vluniwIVyCzxjwF8bKfwt9+CClyq06hNjT8jqOpGgUMIaUpJnJ
	 GPFDBZjUcn+eDSvGKXEkO1hvZiaGfioxrza+qGBvM6VAQxRuWdqf6alDGvpWEGgX/ijff
	 cuKDDsrVBsGEKtvJUuIJo8uEm3U45h/2aLlUiQ8fRH3KsEFAkZqW1T/rS3VWVio+xIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=k+kDRZab;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LSPrONCw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE76606A6AD
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FE76606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=k+kDRZab;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LSPrONCw
ARC-Seal: i=1; a=rsa-sha256; t=1796044932; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=akn9qLdTq2ktRPKkYkniPenBN5FkVa1ALwL9AjbKP7n7nJvvdBYld6zh5X5GG5/NT3
    viCavKQF0bwGGPTfwzSl+/FvlF3cl758XnyieEn8IIUPyGB8eSrZowCho0ufjkljTpPw
    JcCGdEpUhjeo3rmHobE8s+6Igh2rB6yEs1m7r+sXtuDEGZudNb3B69wP9qW5xdeLtaoh
    lhnAWilPmJ5QLMDdXnmP90wndsBqj1x7nGQXnNamCPtLwhkzaBl1/BKs8CaziYLFf8os
    KmKQDUCX4p9KeB8bF0MqyMddJre5nQ+XtZuX+LTYt8bgzDlP3aajBGqmGRoAfboSd73+
    U/8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044932;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GEwURCUvSsAkKubclfUAz3FkkHo/gDUCXf0uW2nMwPY=;
    b=HMrxvs7EGd70joMJc8paPjI61Agdshnf5wMctNcbPqwkqq0yEGWwZZ1/8ZghqXk4P+
    /AFjOC2DmCM+TY48pBf1s2/lmSx24nLBW/4t/heVFrhKkxtnzYPCAl8CgcxIsgJjO8rn
    asxTIpH4FVZJLS6L1UKS+ynzwyGrkwM4zGs6zYJeN76X0oAbszQMxxklbFfNvo24caaM
    jiuzR/dzPbwQ/PvlpG4LHrbPJ2xifzflUWkva8O3ic4i+/jwBE8atVwD15TPMQ6X3Nxq
    UNQe2EAvZWy7mogiEiA6U4lDS934dWjrQMurHs4Ytgua4jMMJie8/vfRZ8pPvfZDG3Xz
    PvMg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044932;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GEwURCUvSsAkKubclfUAz3FkkHo/gDUCXf0uW2nMwPY=;
    b=k+kDRZabjL/ZwWSZ23MrafCst1sujeVHJWMR9tYunJoXB3l4WOgigA0xNN41Zlj75I
    NOgfKRfvAwCMqysqdFLuVTZ9Z1z/CweEiW/278kHWRpMXJ9R7s23Nic6WoO73GWphB8K
    oRAQtJ1FcV4rs7+PgVIJcw5dzAsAnp3A8st+ML8n99Jnbq6BYwM1EoI1PMwelKPGx1l+
    L/4Yg7Jlzpi9YcPkM6g9eBPBq3/ffjyNjUQ0+j6g/Uhw70s+DF2GN9Dbt6z8FMRR47aL
    myJ+3njuqbcHSUtG4m6EW3Uya2Od4o6FYBuexZIGZLBaYZB/W+w/OOwswJawM3t+ros1
    yg2A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044932;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GEwURCUvSsAkKubclfUAz3FkkHo/gDUCXf0uW2nMwPY=;
    b=LSPrONCwGdd5Cowl2rxf423k18DF6o3n893e2hkRdTMcCW3iQJQzAnsMF6maWdI2wQ
    halilLglACjoIGHzknBA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMC7V1
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:12 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:26 +0100
Subject: [PATCH can-next v3 23/23] can: isotp: introduce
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-23-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=2673;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=zOYvo30TYkeFr8M7+KKhWFq6JJmXWtdX/MLb8llJlcU=;
 b=9ps5o/dB9B0QanSO4CgCDDzsxxFa11s6YIgr7vwpvxT2Wh7oJKNDXXBocKTqNXPBGTji7eNJF
 YIQ22+gdc5XAaFhKfG3d/6whjgtgCJOP6rEbqf7SGLalFlpAF0grtLA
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
index 2970570e0b63..4c5d129cfdcb 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -160,14 +160,18 @@ struct can_isotp_ll_options {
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
index 25f37bb3587b..58807dd16b6a 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -610,12 +610,12 @@ static void isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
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
@@ -1220,11 +1220,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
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

