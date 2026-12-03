Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298966;
	b=j1nVKVUocDhelqm8RqNYEtcAaatZkAl1OSl7QCsDQ16CTF05AaVkwX7QAOoQCmcTOUFc
	 MObjSbaBiRLhdBTkWruLvjaBvrj8aZE7K6ERYmpNHrl93F5NI6n8xfdv6LmTNhCqC6Swv
	 S2njx7cuD/XgHfboQg8GwT3RE/Ksl8iUw4n6qoEuKZqGfoe0kMwu38/ZmHj7ARlxjP0Fs
	 aEW0c+Cegv+6zEmPNowJ161afY9yviyiz1DhrBdWAH9UYd8EmYMU/BuGGcdMs2LViyyhb
	 sqFf9FQ6o7fr6VXVOcakZvLOVJAijMsFo0IWJXd90/VT1k/dEGMo2m/sWc//8JnwuXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298966;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
	b=WyCJBypgSO2K62wrRKq30ga2L3wR4pFGtrIa/4Rn2OmDGz5YNcwkc6S7I86eA4A7don4
	 9zjN9VNQQdgAl3kAmeV/TW2ruxIoG6Do5bU+bKni/eas79ToVM31hW4nre5rFEbFVRcCz
	 oW6PrcBpWXZWiP98DwoEWO1wF43b3ucdJCl4EiuAV3SriS20WY4+o+6ijSX0cjdxrag2n
	 MXX2ITL8oPZb5HsEcZVPcsedvloAYkGEXGKpNYtagzmegE8tAAEOQlWcbJPNeq11gflHL
	 9yq8yZzU6zYmJssmQJaQB5REsqOvNcU0RQADUd1F0Y728HuHRNR0nez3czeT1eECJqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=SbATuKNq;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=4gSe4fiA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF69606A32F
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF69606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=SbATuKNq;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=4gSe4fiA
ARC-Seal: i=1; a=rsa-sha256; t=1796298958; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=TYEEpv2DjqZo0yA1LMwAfmKJGhOtjnmXsU60fgtqb4AbvCw52TddIFL8Hi86rnhGEc
    bpahkgigVF3FF7r5YSQ9CmcuU6zRyqohQdK2DLopNqRF1S0btCn0pKY379Cv5ZTw8uKn
    Gr+SD2oX1ucVuQBbbaHocwS3e6tz06Wq9nrJP/SBMoZG7mLAWxIdyD8OczjECXs6Mv29
    +BrtrmRT+UP5ffj8MYYSRv7jbIWPJdCeclWc9Yja5ZnZF9MZ4p64vNAikOfGJH1ehU1i
    3WgQZULjPn5XtMYUlV9gn4ikoT5+yfPyYIy8BlBv2R8qcf8IMdiHUECCiBkJoiWVV1Mv
    ej9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=GK2DJ7eJCQM5K3BbuBDs+zZJw7YAzeKnJQUR5dtS6o73hV/FbzFgoTrsdRVnw5JoSK
    kwShDUWEl9Mu7yNsIyNXFf5/7+ORiqXdynRsoXMYzYoMDZzQGBiJfHq46K9n5Zaj1Y3F
    xzP586S4tFBjeo2d0sd73JJH0K1CMlkrSnKeABfydsLGtq3vIY3Q/b5v915BqiSjJm8f
    9ycv6FvhjslVEbdrvMvq45XlbyI1gt2YtGwH/qrnZOgzTONFlZf42MJlXynDP0218ZxW
    566mN6QoX4W+gv3OJ2lhm2Xf3mdsWSPLWUOr+20CJtrb6dywwF9MoY1RhWw9x2BVUKZg
    4HkA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=SbATuKNqTY8DKrsXaaiDwqhYLm+14I8sRtvuZ3QuNA4jINUQdVfPzdG+zQe0sUgd4e
    RcyNIuqECCfjkgka4jT+NsgVkD7YZ/hCKaX1nPA9nFxWOKpE54B4hQTlZgNB58CFqkBy
    zVbAx3f1DlclY8Z1k19swIMVFuMX8WzlSLQb/h8vbtVqjnOdXO2x4LnLOArQ0p5o0Zbc
    sSZZ6cG3cH1TERC3n188kCZRhwWavvp/Le0vCChI7BMro8soIPgyivF2HnzZkOrvDLR9
    5aValSFW55WvI6MFsAtAdwskD545m/9NRRvsu6tStqKu+EzIIc9SVu2xbq8LmJjfoNPY
    2YaQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298958;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=hwVwvDyyQa+W2/TXusl9qcxlZb38NtQL1Po4/mG88Hs=;
    b=4gSe4fiAZa9niH6jRgPwSTBdALmFn25H/AJCTWCqj0U5NLoMxDAlK99sUyrJe6ID3q
    h7/wm/aeh0X32wIrKkBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtvSQu
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:57 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:55:55 +0100
Subject: [PATCH can-next v5 05/24] can: isotp: check the CAN_ISOTP_OPTS
 values before applying them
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-5-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=2542;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=xzdnV0d/LjVxjv2l+ZQPv5QWL/7Y6DX820bKLDRR5zk=;
 b=FSdhV7pHoBmjMa6g3nphcWYXpJYdAPbGqKv5VEITJOSA5OEjofDdA57wyzaBJdRPy8EaSaDzs
 5Frtesa9jPgBvD7Qu3RXEJvm+w8KNocVK11GAR55vVipbRwy+b3+kMF
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_setsockopt_locked() copies the CAN_ISOTP_OPTS values into so->opt
before it checks them. When CAN_ISOTP_SF_BROADCAST and
CAN_ISOTP_CF_BROADCAST are set together, CAN_ISOTP_CF_BROADCAST is
removed and the remaining options are applied, although -EINVAL is
returned to give user feedback on the wrong configuration.

Since commit "can: isotp: use a private mutex instead of lock_sock()"
the option values are copied from user space into a local buffer before
conf_lock is taken. Check the broadcast flags in this copy and reject an
invalid combination before so->opt is changed. A rejected setsockopt()
now leaves all socket options untouched instead of applying a modified
set of options.

Use hweight32() to check that only one of the broadcast flags is set, so
that further broadcast flags can be added to ISOTP_ALL_BC_FLAGS without
changing the check.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 650d93e84c8e..8817f0ef7fd9 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1738,34 +1738,32 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 	if (READ_ONCE(so->tx.state) != ISOTP_IDLE ||
 	    READ_ONCE(so->rx.state) != ISOTP_IDLE)
 		return -EAGAIN;
 
 	switch (optname) {
-	case CAN_ISOTP_OPTS:
-		memcpy(&so->opt, val, sizeof(so->opt));
+	case CAN_ISOTP_OPTS: {
+		const struct can_isotp_options *opt = val;
+
+		/* only one broadcast flag at a time */
+		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
+			return -EINVAL;
+
+		memcpy(&so->opt, opt, sizeof(*opt));
 
 		/* no separate rx_ext_address is given => use ext_address */
 		if (!(so->opt.flags & CAN_ISOTP_RX_EXT_ADDR))
 			so->opt.rx_ext_address = so->opt.ext_address;
 
-		/* these broadcast flags are not allowed together */
-		if (isotp_bc_flags(so) == ISOTP_ALL_BC_FLAGS) {
-			/* CAN_ISOTP_SF_BROADCAST is prioritized */
-			so->opt.flags &= ~CAN_ISOTP_CF_BROADCAST;
-
-			/* give user feedback on wrong config attempt */
-			ret = -EINVAL;
-		}
-
 		/* check for frame_txtime changes (0 => no changes) */
 		if (so->opt.frame_txtime) {
 			if (so->opt.frame_txtime == CAN_ISOTP_FRAME_TXTIME_ZERO)
 				so->frame_txtime = 0;
 			else
 				so->frame_txtime = so->opt.frame_txtime;
 		}
 		break;
+	}
 
 	case CAN_ISOTP_RECV_FC:
 		memcpy(&so->rxfc, val, sizeof(so->rxfc));
 		break;
 

-- 
2.53.0

