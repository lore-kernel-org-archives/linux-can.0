Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044940;
	b=nZUiMvpF3Cvnaw2bNHMZnlGsYUkp7PbGFdgxfRr/rfTpnk7GNbmmq3vjcbgEsGvQw+XE
	 wiqkyV0bBVOvOFhtOvXbn2GECO7w95aYiDGndFOn3xJYnu+Zrk95WYPmktaU5QSIuK3MG
	 u8pkB/jwHefhbanbcOb0iFYX6ICdB3bBpmzYeCiJWgRQRy2oZGJA8SWHIVHpRKmanEDhc
	 B9oK5lLgskJMFF9qWiA9jq54hodcu8x1VlWXymXCnwWl+26NdgCAZsJw2zmc0ULjTYzc3
	 vQfOY2qnAJqTVpxaIcZQnjHIfz5Ld54f+VHqJt/u72jP3JZAzUGLxfV+vmA6sxjItJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044940;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Fb8YzvN+vL4xRCidx0+cwg5Ypy5PdEDt/U/JZucIRF8=;
	b=kqndCHzsfhsYWGVh0EiMCUETgztxR36BXC9aH2jk5t1mimcfAVh/0WQvNb8Y6LrkGhNm
	 +sHUwApGzn/s77TNiXraCV+rR0RL4a1mpVvKytWNev4tNuL7hk8SRRnY72ENhNZfXtatT
	 Q7JBOgVk5AkdyxD1xrotaWoln6LFPOWK2C3TZ/UYbi5p5ELlc9I31GiCmY8jZ8a6Xp+rA
	 gfsj3k+5hmIQLCK+C7UAk3GuhQn9J2D09DYHZYo8R8+UEoc58yvOEfTNXuBnrhkMeYHgy
	 WiaLJ20n7lC6ueGrvP1U8HVBP3Q9t3Vedtr15U6bry2VR0DfZhPyIRRAY1c1psNAJHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Yrp0wIuU;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=iS+qMSLE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69078606A688
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69078606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Yrp0wIuU;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=iS+qMSLE
ARC-Seal: i=1; a=rsa-sha256; t=1796044931; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=maP+0Wm75CHIy72CoQvajnQoogjm1Lpsq1d+DqdSvn1GyZLuQ3eDF3PSUU+0adCkTr
    kB2wxxwR5ZFhFv+bRiaGZlw+GdUKOkabRNeTvKYsR8Fud1qf5vjCkxeVEFpjOFNmOJYt
    hP5V7By76wsyKEuYaIJQMK9IT0EFd3/Q4vB3NvhAxcs/vE3nPISxx4OSgtL4cLqSnpL3
    yqzoWfaaKi9iV3bg+/6gCUi1EM+794dIbqfG3kpRu/MR3m1rCTsrfnkgTWgkgbyQ4Fcc
    nkPKonRgqUU/mu1RyWLUD1028sacjGL8d/i9Sp+LsYRFRD/M0sXciiaTPX5wdi7QOg/s
    7xEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Fb8YzvN+vL4xRCidx0+cwg5Ypy5PdEDt/U/JZucIRF8=;
    b=h5t5D0fsfJD75ZXdVVcK5Y9wFSBwBzlZ50DOox8Tk3VSnRuUy8L8Au2c+U3WYsmIvj
    hR7DwE932qhE7uaD/OMVSTQlX0o5ySaXieZHlyaEbjm704AdCd66QzYy+ovB+FLicLcn
    yJLiDkObiLzPIjyMz9BbhVAs08jW63mhy6NEHnZ0pmueckz5qv7IM092WGugeIfX8e8E
    4MuN5IysSZTb+cSkeV7s69oSef52vhHZda6Mb3QGDydcJhvHxzZ4NOiDOxJtYGwen1ff
    sXEAiuYuxyrSfpg1AVVBuw45GjnxzI6YNqLxMpX9v/dcNaB5/tR8Y9IPI7gVeaTiyDY4
    bG8Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Fb8YzvN+vL4xRCidx0+cwg5Ypy5PdEDt/U/JZucIRF8=;
    b=Yrp0wIuUwI6cRWPam99gEqcRB2WJfnxZc3hT3fvL6bQEoN89+2JVTbzY4nVIZ+2ojl
    NkZRCdFbuVjgRCqORQ0mjyYfEvHjVEYY9k5tXjKir4bmLzF1eRD+/qN7RIpPe8nQAKB9
    S/Nc5T/FIYG0yOkhEi442FeVoL80Pkr8YQan7vkjCKV3TzpYh57FmOWY28uZOfxMwbBD
    4OE/yukiRVEdXZbMZ5zbNcG+maLoVvh6jg5r2+CwwGcRoG93uOT5Z03lJeZ8FSPoKQAf
    Arh/KNwD+RdQDRt3cm3XJQ9iYxFaGMo7JLQt9opVHisiw83t8ySXkBNr5VwbTT5rsZSH
    FSSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Fb8YzvN+vL4xRCidx0+cwg5Ypy5PdEDt/U/JZucIRF8=;
    b=iS+qMSLEs7UT4MljmvUqCwfZ6vSov2fcSYlR4PHEPPBM6S/Yq+kh6Ep355QdG2hhWI
    QTA50HA9xZTbxF1zuKAQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMB7Ux
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:11 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:22 +0100
Subject: [PATCH can-next v3 19/23] can: isotp: rename variable for the
 required content length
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-19-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=1499;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=ismTPQ7kKk980kJenz4T1Qcrm00xfZgosbEFvdo/OE0=;
 b=oojqzU5SHEVkQyKsrIjCJSIwN+vVbmVhQzM5V8bKThdgWzFFMVZm/trXrrglEmCJlUJ5mYdt/
 57mPv2FRQYYCVBYl4lT7uKsWOv6pa1HAFIuXGHBvms10t61MClEY5Ft
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Rename the meaningless 'num' variable to 'reqlen' to simplify the review
for the CAN XL integration.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 200534879f46..f629a30d54f1 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -864,17 +864,17 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
 static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
 				 int ae, int off)
 {
 	int pcilen = N_PCI_SZ + ae + off;
 	int space = so->tx.ll_dl - pcilen;
-	int num = min_t(int, so->tx.len - so->tx.idx, space);
+	int reqlen = min_t(int, so->tx.len - so->tx.idx, space);
 	int i;
 
 	cf->can_id = so->txid;
-	cf->len = num + pcilen;
+	cf->len = reqlen + pcilen;
 
-	if (num < space) {
+	if (reqlen < space) {
 		if (so->opt.flags & CAN_ISOTP_TX_PADDING) {
 			/* user requested padding */
 			cf->len = padlen(cf->len);
 			memset(cf->data, so->opt.txpad_content, cf->len);
 		} else if (cf->len > CAN_MAX_DLEN) {
@@ -883,11 +883,11 @@ static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
 			memset(cf->data, CAN_ISOTP_DEFAULT_PAD_CONTENT,
 			       cf->len);
 		}
 	}
 
-	for (i = 0; i < num; i++)
+	for (i = 0; i < reqlen; i++)
 		cf->data[pcilen + i] = so->tx.buf[so->tx.idx++];
 
 	if (ae)
 		cf->data[0] = so->opt.ext_address;
 }

-- 
2.53.0

