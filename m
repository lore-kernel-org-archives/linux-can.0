Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644953;
	b=g2+2pXUGtAzgVM6JOgatQShsvi07Hr7C8CklxB87FtQw321yCVDwHjy9X0+u6my88xu7
	 ztmJi/MxBYtkaq3PWMVelU/src4OBjnnEw/uKkCjxzCRuENXxputx/IVCfyZsL4AADZ1N
	 u2auSs7ib7Yi/wRgkAjESklKbBBh/uqK+c8QSbKPFbbqihauZrP8V+a/h4vgLovxjIPNe
	 rrTM3VKfJABeSJq9V6O/+tKKgTodSQ8CZoCf/QpQnirxJTR+TgFkIzEpPk4Dk2fTg9Qmi
	 J1fu/5Svm9Cd6YKYb9RXdHWu+QGPKXHDDAiEYQBBKh3kHR4T254uJ8PbAEVQW7QBS3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644953;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=i2WkT04W5eO/2QYmpKorb0EkRtuqKP9A1ukZRmzgVFM=;
	b=hH8Iy8y5UzZyugtKbkRVGYhvMHfUiAIh4ZUkfKljJ/xhPP2gic/FjmgcVLuhMmhihtJc
	 dyFB4xFQoi9NiVL2C1ApUbcYuQNjGjOivMd2Zb0Sa8I616dSmLJPaUxedNwT+d8XJdUK+
	 Z32768FGgs0rWVqVeyHXTJ7i49sVY35s5oWGnLGnQSi3/i4fFPFRf7THE5Q5QuPhss4QL
	 z8xQDudg4gntfG1t82QQ9WU4bDupwZbkQXoZPeyaImd61KNppTNMnshogx2+Mn3lZoI/j
	 UNXVeyYOTn5uldGf1ilDieYl6EBOBOqWtTeOXjvqgiv6+oEs4HvzEyyy4BFy68rryCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=k5TgDZfW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=WHEw0t1u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A4B606A32D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A4B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=k5TgDZfW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=WHEw0t1u
ARC-Seal: i=1; a=rsa-sha256; t=1796644944; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=hnSn8wFUQPA0rHxIJblL25tfHvB+sqABGxv+R64YZLxSZgls1VD3CN5mAkwniF1VOR
    nujqToGq7BJksfOPZ9gZPqP8eP3qEOcoCOVs17qCxv4T2aYTZbTpd+yEi2LceAaFAIha
    uFv61s04gUU1p5AkgDfjFr3lB7odxQyNSwf8v6kITApoprm9kcosDusCC+aymtRB5kdu
    8AlOiE1Xc3tih74IESa0Ntw9QjSTb6CAlbsQoLA9V08dW+/m1Uip1tVBvnya6WiB7sQ+
    QvLkJ0UeNbDuGXhnxv35A4ZseAFm+IvPT/IIuOjCXH27uROHUtt6UmMQbHQ3PrXWrOo1
    4uzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=i2WkT04W5eO/2QYmpKorb0EkRtuqKP9A1ukZRmzgVFM=;
    b=hDIF7wvhl5MapxT7BDLuxwgb2poJdOmL8MZmkgA2Db06LZsE5TI9iMnxiA7myAMoKX
    r1u6vI+1AYTk3sd6DihvyTYjaNu2w/wqFtop4usa+HurHEn1IUc/lSGUs0euMhiElDCg
    2j7m84LMWC08FgJw8U5RF7VIryokp5CVBGmYXuXCOFSAMLVkP8TuEwftCL9nYBTIdZRE
    Y4+H/1kYX/bC8J3UIc1FsmG5BB5/Lsznp3o2feS+xVyAtUp7KFhSOL4p7YF38YV63rxO
    BeEjQHDpinY7/Lc4Dev0lrbQoQD34FdQk1jWYlldIaP5D3iCLub2wmQOXUgwJheEu7Yk
    5cLQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=i2WkT04W5eO/2QYmpKorb0EkRtuqKP9A1ukZRmzgVFM=;
    b=k5TgDZfWjkZ95TWx3I8tbAGim8C8FxK0KFol1Ry77+UJxBY25jXjY91lkUhUONAOm4
    0Y11PR7N0KXCLPwvAy57FwCVxMQ2xXJSL6o4RNOsAEMnRh3wzKDiVSElkFsmrrDluE29
    8ial4UnanAYIlPP3XcbCufs1uqc9VPtWRV4CFhH10PLUIpN+hIaOaRgHi5rtCGwDWXZp
    C/3Y/1heFTBo7uYDczvUb/JZTt5WAa7SSyaUz4on4goO5vTB+aVFatR2AYsAuTml2SpY
    pwrIDlildvd46v77hbWWU953Mx7ahsr5GvuCkMHUue6VeX1MtBIVQ+dRpezDYIGDO8TR
    FyPg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=i2WkT04W5eO/2QYmpKorb0EkRtuqKP9A1ukZRmzgVFM=;
    b=WHEw0t1uXU89JH9S5Lc4sLmhbJapby0QtqUpyRz2LNP3rlVQQiXFcPdIkZRjSd+XrN
    N42PSiPo8pWSNO7Un3Bg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2OoFe
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:36 +0100
Subject: [PATCH can-next v7 20/24] can: isotp: rename variable for the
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-20-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=1499;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=LxCxHsS/Brf20A2AXeOnSGNx+wmvo2/6KnfWB5qKEAM=;
 b=Mu9ydYvWIyLRi1V8u+QurPOwx/KPZY1DWUU+QNisSVHU8x0al8SoCF5Y1iL7vjtyzGEc6kM/s
 cra6QIw83Q5DiX437fM6T4jHipOckAK6iOiGFDl5bYIbr7P8Ll3aPoL
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Rename the meaningless 'num' variable to 'reqlen' to simplify the review
for the CAN XL integration.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 3be0c478e797..cef74707d78e 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -885,17 +885,17 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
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
@@ -904,11 +904,11 @@ static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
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

