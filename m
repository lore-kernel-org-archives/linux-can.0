Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644953;
	b=VIf26D0sGg4xUzuEjFdoXaYLuJQAE36VA3u/+CY3UXrd9j2Dj7IHjqOdMPDS/PC1bu59
	 O0cZi00YRzOWt+c0Ie16fP9pXFWBkOp3726hqa2mi36782V665/fUdb9Mhj+1Nezytszr
	 /wRJHqcLFsCPhqt6/vUyXOz2m6VaphPzOz3D2PuDVbHX7gfPNiULwvb4GaMUxDzajYIYB
	 URSjF64RW+D0+0MhNeXQJMoq4RG2tUTQLx3DLxDJnuP5mk4dvwqKKCtUkDreq4Kb/NtKg
	 x/vlBrzo/8LXaWm+OqKn4+dJnALLUKU4MxQpV80cYRaNJb0SLR43hEzcQGGHdp6e9Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644953;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AE5rOnoVeQsbaP16DufY2TKdPz7m00xmJot3ALxvIQ8=;
	b=t34atiQsde3mH9eetAyAMGQTpglhoCVyoQtnapIame4W+uUkiXz0GoM4CJQRnI3mxRsv
	 X5pBKBUZMpA2Xe8abyBR12djvKMhgql3uXj/rM+H5+5uxGTb+TVMev99OJLiHinPDMY/5
	 NJCJDirZBTCBvlfosZ9PabeSkN0ZFTN7Tu8kB+DHM8sLOWuhcn/ciMOACpQxF+hebE07+
	 IdyXrfoknifth+Vhb5dVQeDq70DhsiNWIezRIT2EZchsQgZTvftt+J6d7SLMXMrPIs92S
	 pJQ+nY0M4WBX2hhOvw6BQqDlSVZpI8sio3BzBgUyFgd6Dt697yP6vIKKXRtzY84sD1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bHQJIkm7;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=9tdV3kKG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C5A606A335
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C5A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bHQJIkm7;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=9tdV3kKG
ARC-Seal: i=1; a=rsa-sha256; t=1796644944; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=QFNti7pK5lj21CLi7pPOUF5QwO5lkUxaKVFv2Dj6bgLxoYQRbkPzxOUjln0Hoq4n0v
    CDnfbW03GFc1chxvqvZA3/fc6tk+c6Gbf3S15qlDlPG6iq3P1BtreMMTWH5QDN8OB4UK
    1kX7AZ4BRecTxscNJRl/CAcK9owI5IbArk83PA4n+A9IApNirzIY56dkaTQKp9LmB20p
    BIHAlaCKGdvZqIxSvZd4aT4c9/Cufk8Sku9zYulaYHM7v06v/bdqcx3AlxsCptQ73izq
    U99GvFpzlXwdV8KwNOsD623bZjkkgcVemJA2FIq8RVJIoqhf0U8B5ZYrX7qJZNPtPtjr
    PZCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=AE5rOnoVeQsbaP16DufY2TKdPz7m00xmJot3ALxvIQ8=;
    b=DdulF6oNKi/AJZMTQIa4Q/xQjMR08kFvNrKiujXV/5MefIk4Rgf0NUqaQHr146HlA4
    VkEwwhXKYWqXWlY0XVPwPd3o1WxzxpeNR4by58MxPlDMSk5BiaVblKHKTuR9Cl0gFiS6
    zUbMsBBEU6vfPWP9Uz2aO9AnTcRNdDaD66fIJWNLddhxpHRqGCA2hR4CIQqICLq9EIwi
    v6cpd9kh/4hdgbw0YqlEVWRoQlOgXgBp+nM/21J9oCDoyt26GO4DlHJcThgZwrgKBHvb
    d7Oxo8xRNqUQn7szri4R+dzvkGM+qQOBNLe4ejta8Ox6UTjZpMRTiNwi48XSaH2ttJeU
    gKVw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=AE5rOnoVeQsbaP16DufY2TKdPz7m00xmJot3ALxvIQ8=;
    b=bHQJIkm7DXv9y7c/Gvx2DQBkAT1y9v+y0U0sVXdEqBh6E43OHlvEiCkwZkQL/RQnV3
    FkQXrbRi5vkijk+4ykbsQ9CjHG5bZGXt5plI3uK85VsOEMOhMYM1CQM1H2A6vq71y0go
    yixInrqOi37P/6EG8us/3QpoVeu9l0967K+/RYtXB8v2PY8uCF1xK4d4E6mXQqCuiUv6
    vUTDiOIBBuzOsfkhahR6Bm+MVhtYjKtcZhMO9kYpHZCqNy65q53pcHahprQodahbvYi4
    a8ckhDMm/d8ll1INVC1QWpFd9vkIqlqzNYHorUHZM3BBho45vXGT72bIzNh+wNJv6btz
    WtvA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=AE5rOnoVeQsbaP16DufY2TKdPz7m00xmJot3ALxvIQ8=;
    b=9tdV3kKGvF4u0gYtbD2Y/0liBfSO3oqCBsa0kgDX3knNMNFnFA8zKgebvmcAfLOFMC
    T0YD9Yhu/aK9vPdLkIBg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2OoFa
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:32 +0100
Subject: [PATCH can-next v7 16/24] can: isotp: check the data length of the
 last CF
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-16-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=1558;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=AJSEVwxx5Ys7s0OLCaZryNv3tmkver6j9jfvcHfnUoI=;
 b=cvJWW3ioOnHjl5MbJtHNANPNJPooQ12uhbL0hghOLLKduege0hspgW+M4fbEDlHvRUJtfRFWG
 bzOuA8xP3btBXm16hleJQcN3AKvDNZPiA00+O8GPuiEsyll1OJJf13U
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

A CF shorter than LL_DL is only allowed as last CF and therefore has to
carry all missing bytes of the PDU. But the missing bytes were compared
with the payload of a full CF. So a short CF without all missing bytes
was accepted and the reception continued with further CFs.

Drop a short CF when the missing PDU bytes exceed its possible payload
(cf->len - ae - N_PCI_SZ). Padding is still possible as it only
increases cf->len. isotp_rcv() ensures cf->len >= ae + N_PCI_SZ, so
the payload size can not underflow.

As only CFs that do not comply with ISO 15765-2 are affected and the
copied CF data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index a9fc1de3500b..bc753b4364e7 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -690,12 +690,14 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	if (cf->len > so->rx.ll_dl)
 		return 1;
 
 	/* CFs have usually the LL_DL length */
 	if (cf->len < so->rx.ll_dl) {
-		/* this is only allowed for the last CF */
-		if (so->rx.len - so->rx.idx > so->rx.ll_dl - ae - N_PCI_SZ)
+		/* only the last CF may be shorter: drop it when the
+		 * missing PDU bytes exceed its possible payload
+		 */
+		if (so->rx.len - so->rx.idx > cf->len - ae - N_PCI_SZ)
 			return 1;
 	}
 
 	if (READ_ONCE(so->rx.state) != ISOTP_WAIT_DATA)
 		return 0;

-- 
2.53.0

