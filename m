Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298968;
	b=wm3z6j9qM0+4ryJyHS74Et1xPCpK2P7ElMSNCGDw1vFRm9tsDfH9r2/U53l+CXgja6z9
	 wbA/ylyeyBzil/ZEST1sJfPgKYjT6EHut8kv/5cVDt/TkcQQcON2j+oSD1NrHuvt5Wa7y
	 pS3fpuDBhlsvHd1pq8emRA5jnGYvsUEcqKAWv7zAcOqTyrFtXtfZD/rkJi0IRTeLfukQn
	 xDev2S/hAR7tb0bSf3PxRBh+zYqG0vN/MOJH8kvzoujOeqE6asnWF+jtYsyBYcULEAci6
	 fd3Nf77QokaBjs8MQ4USQHsBKedtfedHHfNTm24WYZbXYCWrkeyV2Xc2sC0ypIjvS0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298968;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/+U14obmBkNJRIrmGJu4NA3DZKMDA3DOprs8VNgd7bk=;
	b=Q/pvVNOvaUwy0QYWm42hhUFt/eTGDvJQrSijQwXJbsksrFrd+QnBNsw8KQA5xH8fmV/d
	 +UQxixBqHNOLfMkQpn3DbQeBxh0H/39NKIpVyseSxdDagOnnpt3CIZk162MZwokKWSZOS
	 xU6OEhTCI+B4IvXwy3S53wh4sVux/Y7Rp2kNYD8Wn8Xvu0RqE21yo/QTBgA3xgBvzThBf
	 3lvCyb9h66Hqf84wqA0i5pVUJWfU1vcp95Wy95Upa4B6AsrDBnDbwHlOHVMUi9JdCBwxT
	 F6cVH3QIHDufe6Ys75ZbH/fabXGAHQ6jIw20HgbANYaoH/73eFiJDCrJ29v3jBFu8wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=PunQ3X7F;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=W60gwMXD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B4F606A338
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B4F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=PunQ3X7F;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=W60gwMXD
ARC-Seal: i=1; a=rsa-sha256; t=1796298960; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=CJ+rC/+SnHHF3dkGgTo9xyXMFiHACqb0KEGX+YuFCY2PWePnLv4Gb32mkxcUocI1eE
    JtIupNLfy4oUIvsUM2XbSRCEot0Z1uIMwzlDef4g/l5RASJcL+QrENFVIv9s3tbSOsZb
    ckYDngXOQE4BPIcpFgWCgcBgPyhFRvB95aFml8SVMhqxy7OEMYyfEgSp8udXVU5wyw/y
    gw6bsFz5dyRyRlrX/mppL/jsm7kMsbr+NAdo6aOys9GaU7F1Z3d47U7y0WD6/uVicAyC
    hiyCF5jzoDUwB1ffxON6hFUH9p5NAgmjQ9/ulWqRRLCIsSWPqrgCGLdHD8rkFKLaN9BD
    375w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/+U14obmBkNJRIrmGJu4NA3DZKMDA3DOprs8VNgd7bk=;
    b=Bo5jNByV0gpsGzq/Bvno+HR/SCiCPyyI88aE0P2F63nyA/MRQVfw41/OqPuaviOw5G
    OpQCg7HdngG7/xAJXPMZR6lho0CjM8M6YbUQzoMag4eH7aAKCxFqjzqVuBRsl7VeaRw9
    D0KWUnB2NJIVNgPHk3CZboCY6WYWJe78QpUtnf352u7gE4x+vzWNzzia0iyqb+2WHIMY
    vdIQ6gVUURGkYv7ajgllQKD49r3J2RQd2QVOrgbTj3wk6LMU6xbOm3JJ0WTibS3SwmfE
    jHXXdPoZKFogFW40uIKlfXoYR80L4ihyR9Ka3wyzH7P0m4ulJTmp1SKzfc7x2oEVTkZQ
    aXQg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/+U14obmBkNJRIrmGJu4NA3DZKMDA3DOprs8VNgd7bk=;
    b=PunQ3X7Fh/hJ2XfG3/HwBlsxOux0wAjCr1QPcjhGR9pHxo8G3MR30zj75OaSVvkiPb
    +/sQ6drC7h95WrqMLnxDgXYZHFRUrhyBht4tDR+qZqZxM0wPIqPRcGroUidU2U3BfZ7r
    2IWGBbYRFifkCPTW5EPMBQSXwv+7eBnFEaNqeCh3vp5YkzvpRTMAVlIA1STjRdZ3WvqP
    v4JGobAxzISzttoabwaOmvIlxeCq9SzrgfrKwL+OKgdWpfbgL7aUQdN98irIrTaEOabE
    TrwYo0v3CwlDYd9s/2qz7LWaoh6ESoDiTdMtmUh776m8SpifhPhnmFIKgD7gEFjk5ONz
    FZWQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/+U14obmBkNJRIrmGJu4NA3DZKMDA3DOprs8VNgd7bk=;
    b=W60gwMXDI6kBPgVH/RavPerHvJAOsES460zUReNqtEUsB0WejykdT0OqIMEj5PqF1w
    FuHE9FHUjFzzm3XsjKCg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3Bu0SRD
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:56:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:14 +0100
Subject: [PATCH can-next v5 24/24] can: isotp: introduce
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-24-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298957; l=2673;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=ZJLLEgQq3oZUYaeGDyIDHzGZKlYEFTlBmjjMoakZkOg=;
 b=corLCSspiZknLwrarg3Wc02yqjbCjOqdiNyznfRA4HmiUiTDp6aawmaAm7DfxxwayD2dp9nuU
 MX2rmouvE7PDGLdSshhknMy3KOwFaHWv8bWAiSL9yPInkj0L486w+a/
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
index 2fc879fe5a75..c4080feda539 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -625,12 +625,12 @@ static void isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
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
@@ -1249,11 +1249,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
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

