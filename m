Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044939;
	b=Xc6h9gOS7WbyAKa33J1LRZ6SZ/c34iAZcJzVS9HPNexsTR98lngTG4sf/ONigQU0yTCN
	 S2UPIpDlUV33vbFfF2fQzGuwWJNZBb78Vpc5tkHAw4cFifBi0W8Sfm4SlJFtsEd0LT2q1
	 Nw9lWEEIPcEe4hK01Znnp8+T7r1gob/ZoS99B5q1+1MY6mMnLkcrPfYZFouTrFBtRPmO5
	 8bb+wRwmwztZAZCEIfc17gEIUa3nOHF+3Mpgt4iBuMb6uXG2dO70KlyUxBg2oHAb8gdaJ
	 cl+Gwwamwsb0rGzWUIm4Hlk/wZZxRFlrjhwTvPbs1O18wWmJfjOU2Zu58MdiliiXYsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044939;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5g1qWdbA0Elg+sxd7dpxUwJDmz8mARyEYbyjoZ87giY=;
	b=p02SzrBv95AHBhwjd+OOpwcN/vlassxpeMMpi7gsSoUrYOYbu4psVqu8jdM4hgzEdLeE
	 lypZ/rKIsATm1Ip+MbYK2mGQkDznBgBN1+Alts38Z4qlOQkNLbc5BYXHd/kzP1oTSHwLx
	 Oh93JjnT9xsNIwVVpI4P7p95iuD2N3SFrXpunB3HXOcE76wTHWsaC/GRUdlxlXKhg6+I/
	 GtBK2pVnZJo/Zl1oP06ozhdM3S5pAxdJfnRJE0XjxTgwxZOilz6ExGHARlUmXe7vbsKfG
	 agTq2j445duEKmXD215GyT9VdLcsx2LPSUyG4noAw8sAhxAV+2mV3ZJV/OKQbkm98dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=U5iE8yIE;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=9LuceXpR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC39E606A6AA
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC39E606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=U5iE8yIE;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=9LuceXpR
ARC-Seal: i=1; a=rsa-sha256; t=1796044930; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=A+P2i6rRQ7VNRvulKN08Z/vZ3pSwnqiqhYbxOWfPRiQmq92451mYvuy4hvOWeXUv4k
    vQh2Ldaco8z86SoXb+O2LcfdQO+869FW+nF3DUqZpN2wXGOVv7Ugo+iX56LqoTMgC0dA
    NR9ESQySxt1FCz5aZb1OchOzitAz2XU4qBuuJHjqi3Fc/T/8oH2OSNxNmWZCndiEgDmt
    oVUonLEeFsAAf4gCH7tcXAxfzGezgy8224oEUWsmrVTsQOXij8nCJ3Uv0O8OAbbX0HDi
    ryzY1CSsfSLlYhiG0VxP1AcWlyLcMV6VOqBcUSQD1kgzviFURiRUfAOWWKWBdCLlCPpb
    sXUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=5g1qWdbA0Elg+sxd7dpxUwJDmz8mARyEYbyjoZ87giY=;
    b=b9/e2D2afp2kG6siD3RvIYZlBtSWsTxUstsjFBFkMitGmohp5B955v7ADQuw1QCxbh
    c0y/vVXCfLoqNRLdfaNOvo8WcYqW8qXdOtHpj3dIc742R9dG7v6/Z+mmJrOn4mt9nQyi
    H5kV4yJTFxxF0+ZR0S92ey2iYe3sPMWL6HSwpNHiHVQ/eDxhsOcO0noAyi1REOD0ckDk
    EQJQRl447g3xnlTtVgCstIzvsSvYwC9fw15EQa7dmSh46FVDx+FI3YMP2LMVQ0prtNhs
    ENkfEuI+xEeDxtzAQmZCuUrjPFYqCteFe8iWZiYiaOG7uqdZvD3aOOi/LpLQurqKBGt8
    z3Dg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=5g1qWdbA0Elg+sxd7dpxUwJDmz8mARyEYbyjoZ87giY=;
    b=U5iE8yIEDftr4Nb2tqj/1ybW5TJGRhGd2WmpoUQKX2Ojz/wvca9Sz7xDxy3OvAaQ9A
    9CgeMLKABTRpvx38aYyjmwDjlinclDcccFcNUVmR/PQJ/Qi2Ke0av4Xm+Fb6OP4ZGxX0
    cfPPLWPWF1XlohE71JMQX10KaYkXWaX/ZjnQ2nH226V/x1K/O9FT4e8+ztzVVbhQozfu
    tQ9KD57sAoMt7aufaJXCgEjmq6unExXv3+WNXAfuR31QiGz5kUNCjcXFMiy6ewtUUb0r
    RinbWemRzFZ/QA8Ew68AGGY1HnJOtjY2sIiUgubFNM2Ksl/8AvyhzYlSskYx9/w8UtDO
    9Sqw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=5g1qWdbA0Elg+sxd7dpxUwJDmz8mARyEYbyjoZ87giY=;
    b=9LuceXpRbabSL3GkW6+ELs8BfTPIZ+eTpAbRU9HQrFUrkM9/Mn0oZRX7ZlPflVU3wf
    sJjRFAoBv8af6Q78TBDQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMA7Uo
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:10 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:14 +0100
Subject: [PATCH can-next v3 11/23] can: isotp: ignore
 CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-11-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=1793;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=KVpzZWgSYuu6lu98iucgdgB3NYEfTpz8iXZFvOGDWks=;
 b=4kmDXBjxbOD8hBJz73Po6DKqjoxhsqM58DpgoSPWJoka7++f6z+quXAfRlV/Gt89PTZatZlO/
 twHtP/0X2gGC6lEpTdsRTbXBaZplRlxqcb1r9HOjcLHxspRc7Y3V9E8
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

CAN_ISOTP_CHK_PAD_DATA checks the padding bytes of received frames
against the rxpad_content, which is only defined together with
CAN_ISOTP_RX_PADDING. iso15765-2.rst documents that CAN_ISOTP_CHK_PAD_DATA
is ignored when CAN_ISOTP_RX_PADDING is not specified.

Together with CAN_ISOTP_CHK_PAD_LEN the flag is ignored as documented and
only the optimized frame length is checked. But when
CAN_ISOTP_CHK_PAD_DATA is set without CAN_ISOTP_RX_PADDING and without
CAN_ISOTP_CHK_PAD_LEN, check_pad() does not ignore the flag but rejects
every received frame: SFs and the last CF of a PDU are dropped with
EBADMSG and every FC aborts the transmission with EBADMSG.

Ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING in this case
as well, as documented. This only affects a misconfiguration that has
never been able to receive any PDU. Therefore the patch has no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index b4d032576b36..141ecc82cac7 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -423,12 +423,12 @@ static int check_pad(struct isotp_sock *so, struct canfd_frame *cf,
 	/* no RX_PADDING value => check length of optimized frame length */
 	if (!(so->opt.flags & CAN_ISOTP_RX_PADDING)) {
 		if (so->opt.flags & CAN_ISOTP_CHK_PAD_LEN)
 			return check_optimized(cf, start_index);
 
-		/* no valid test against empty value => ignore frame */
-		return 1;
+		/* no rx padding content => ignore CAN_ISOTP_CHK_PAD_DATA */
+		return 0;
 	}
 
 	/* check datalength of correctly padded CAN frame */
 	if ((so->opt.flags & CAN_ISOTP_CHK_PAD_LEN) &&
 	    cf->len != padlen(cf->len))

-- 
2.53.0

