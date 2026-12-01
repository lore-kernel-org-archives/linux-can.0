Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143893;
	b=jeeZ9uSm9shedlgE6o/KVTYje60FnAm1vfLUzA3VttwOVSqIRQHyDI21jlnzL7CzYjOo
	 Sx38zhznDSpHwG4bQLg1gTIpBLvb/1Red7KuQVpUVpZjdVsDdxHrBUbxVpz+oTLKDrsOs
	 XCU5lSEWT6Lxrd0BENIBZXtuuoYgQS8tOu2agb7ejSLVa1gwgAbIwa98Fpk4KoxzZt9/C
	 NQLn2DwFb/I1HCw83NKL+BjBX0gIWU++2BR0meKtANDX3G8Q4iPfGsEss1Q4i0wHwnPEQ
	 WczgTKivLHVwhofYMKUAiADzL33nxKSOqCCcvwDdvBdmQjZ41E+DzvOmaVUx0VQtG+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143893;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GEwURCUvSsAkKubclfUAz3FkkHo/gDUCXf0uW2nMwPY=;
	b=DdZjFcOWmcDeTbI6+cW88sHkauunk0oc8BovBp0wRc/Fx4Xg4OGtMg9R+QJgmte9cjHW
	 0/U8jJxJGVqsEUrhBfkSphjOLvH5g3+lgJSZJOShFBy1GwYTLsbDZ03UKoaDjW2QQ2TnU
	 s2ZjwQMDSMGgQO9eczRQ0+Few7Hs1ZEymTOigIwf+zJ7CEVy84C+KQ3EFM5aSq9qagDP5
	 dl/z02LYjInKBPgM4t3tX2FIdeW1tROuhLbv6AenebmBB/exnmUnQxnFHvHhi4E0i5Fl+
	 /WoD8uxgJZlxaXqq7hN/scKI3qE781MqDk2dpKkFGpGSiTTldwGQMFCDkUegIMP1x3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=SGKN3oVF;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=DrNOBp9x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C27606A68F
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C27606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=SGKN3oVF;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=DrNOBp9x
ARC-Seal: i=1; a=rsa-sha256; t=1796143880; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ATitsFYsogSsOJwVzWE1lx/JsRO0kwaQbCuyGaSgOLsrk1usNKD0TxEVJuEavMGFV5
    NfqOGb7tYjWf5B9EjiUh3+TE99cR9j3COFs6zuZLzqx9NI1JadQkAeQoxmuGqtqeDgo2
    dAUyFBwEkHxr/nEgwRz451f4+z/eL9Vj+RMMatxGamteOGSCBm0A+xjKc7UqDyCJq5sU
    NkVf0rqTyc2YLayKNOZ5FBJchEgLzO1lb0JGmirRSB5FZLg+Xq01q3vFQSuD1/Ey+MRQ
    9vb0FEMQPaK/9QhvdOjAMnApNlh1aol3hZoCDhYXbpB8vxLi5qVIOIisJiKMjvmfQyKE
    wa2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143880;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GEwURCUvSsAkKubclfUAz3FkkHo/gDUCXf0uW2nMwPY=;
    b=gdcr/FNu0Ri+xG+rLffCU9Nnj4EXiAzDG83+IxyXd75Oos7LweXjYsC6FXdAJTGP0y
    LkPre3e7DF+XYq/BJWinwdHQAniOaXQimKHeqS5Hb1eXTwxQZkn1JDhZoGc7dCb05wML
    t+1p4gxsVImMLffUusOfZdJ+mhMIjAD81siRphqDQI8gfUGJBHZnVCvX+pnr+FHsSwu3
    NaCq0nMUV8ybmvnIbPdENw6ZFZdnzWDmw2U/F6e5Km5dzaVE2GuCuHMkfVLOqccvl/6m
    EexcnMHm1QHRYMjTarCkLoT27IZ/2kqRR7vJPbXZgReGS8+LDYgbLrySPq+kVuj7vfmO
    fHQA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143880;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GEwURCUvSsAkKubclfUAz3FkkHo/gDUCXf0uW2nMwPY=;
    b=SGKN3oVF7w0evMqAwxzjOc4tZN4L+kv0WE8u3kNQq5kh5S6KPC7pdNdrEyyBY+O+gl
    CvOY6bEE/vBoN2SY7VA/2yUKDg8YUpt8CNC8jQULLlXZkNqGwMDSNfAIU0otUAuWxRjZ
    rIqWoGs8C98WsMmoxFRamgzLfooGOyx4QXGyLlPo8/ExWFbNRk8dLxTYdAkf22eRUoHJ
    O9KUYVOPNYBSzegOyhzu5vY9vg7wP2o9fJl/AdZaIDaoAxYEXrBiHln191TDkZSdYdAc
    RVzy8JXahUdeHySwUEWoBo4JxHhJK8oHf8+79haQte09CsXf1g8Sj09U0jujhQMjcMKQ
    gb8g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143880;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GEwURCUvSsAkKubclfUAz3FkkHo/gDUCXf0uW2nMwPY=;
    b=DrNOBp9xSr36t4S/u78WGtan51Y8BCldQNIubIJlyt6O5yvTLfTZArz5bdAQRsnV8l
    cN8P0UfggqZ0N3dmFwCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpKGh4
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:20 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:32 +0100
Subject: [PATCH can-next v4 23/23] can: isotp: introduce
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-23-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=2673;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=zOYvo30TYkeFr8M7+KKhWFq6JJmXWtdX/MLb8llJlcU=;
 b=EmX3jfp1mh6FyTmampPm63wCaYNtmrtX8CqzBeqlPaNyeh68GTLPdkmuZmV/ZGNrqy9TmoxlW
 +bFIpX58l0gAFkM98bq/tsAz4sk4d7kxbufQ01NWHi2nAN+nFPr8t3B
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

