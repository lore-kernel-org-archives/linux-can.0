Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644950;
	b=d8MvqP0Guils8dDkccJii7YH5zDsO8zWTY0t7ijr2UrAh3EEqb9c+SPXTBj9wwYDmsGB
	 4DGfElrpnXMu0ITpeMy14Kd6F0wjCmslvcY09sAvsFaITsS3CtJwy1vxL7rlQTaJy/1Bf
	 /H8HeCp+iNG3o4e05b++tnsYX16w/es/Rr0zE/zIxU2ahuyFZcL3SS3aocdUAFANe4waO
	 h7nS1prKAkspKgyj61QgdEGIb9p2Lt0QorAPFxJQt470QK5zeq3up4grfuJl8unhiy198
	 cc89zY5AaphxDKkqpkh648dZHTKWRmB/yCNH8z5Q/1hK76h1S+3SAshzOMoI7tXruVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644950;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IevfBXACuv1BUaFNo/ivngM42ai2yfuRXs9o7TB51KQ=;
	b=mdBJ+1vkM6BVGIPoxm4hIaaZMrBt1S69lB7vO1etpqU7UBZjfbTttdCEimc1K/5EHoyi
	 vcp9C95sZT2DPUUAGDVkhidnZTvdoBpVBVrgzgZYeJvJF+DOGEeia+oDGlhRzUt2Ia3WT
	 kL8a1snbv/7Q8PfzK4UaE5q5D6vKm5hRXziYwP3I3nlfK4jMjpiOZNpZZ+Qhs8P42ZUl2
	 88pa6hYaQxcElpjnKaRyhn3MIE3g2fvrtJEbBJXm10hHZI7iSKbqYrhhK1tr75FIGpv9c
	 uUatFJ3RuKY5FLkwssdVHcQG+3hBEIUsqjTt7mDgVMGrIJKPfrVF11p6BuT/Ds6LlMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=H9vHVpTO;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ikuNq9kV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2C4606A32D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF2C4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=H9vHVpTO;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ikuNq9kV
ARC-Seal: i=1; a=rsa-sha256; t=1796644942; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=qencZof1wwyEqmTsF35nxjxby991WWJwhXZRsS3Otd9KcI6zM+qMfyiMpHzRwUQJMV
    Ot9GJXDWtOVBoL9esYfyrnQV8+8XJ0uWfs8OjVBm+Zu1VVTgTMTqSlwEhNfeNuZw1j34
    YZm4sqiDY7U+Su0y/eBVRLll9JqgSrmV1FWuuaNrMpH+AXQHK2SXRpyuGw7vdLJr6xYx
    CBWNecesamQ6zMD9QCtODNUHlBLCgUxyCplztGmXz8h3/btvcV0DPwnisE+FZ1Bv5MyK
    DnRjCg3kWqHwwhyP3i1gaCcIch9bomynrgf8bbMNWQOQI09jBQf8pZYA4TQP8QqFsPWM
    dKnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=IevfBXACuv1BUaFNo/ivngM42ai2yfuRXs9o7TB51KQ=;
    b=d0MAH5MA0t2PWasXAUPOir1bDGu/baEgHFNPjrCQrj16c13l6KoFPGi7ENd1A0DxNJ
    sm+pDoqY9/8221pRbSu1MmRNSgratCF/0634+vr+sfBI21zEiDy1n7kzbkl/U7/foc2f
    O8Om6Jt+XoCjrLjdoX/aP8KNDfqQ9mfPa75tY4g9zh26I7Wt3HC7acHsOeMziMoOL4xz
    XivSkgEjadltw5r81n+aOCLk/HIkZuAlY895ffZZWWbE/16FTRb5Z1Oa74OH+e25dnT5
    7w22jiJnXt6B0tlZdDiCyPuvKwP3zpoCBDnw9HSsvVfdRlQ+uEWt1sEQEvrPu9P712Zq
    FdUQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=IevfBXACuv1BUaFNo/ivngM42ai2yfuRXs9o7TB51KQ=;
    b=H9vHVpTOg1CpHr5htQ0egBz8iZFYG7Bv8CaBxvyCzREel/6arzX5msBRtNcL28eG6l
    rmKmCjkHJQLWpvPe9NjXkVjXyZwJu9GEgAOyMlWYxV9eMpUM6sIjLIUwwEBc0McxcO7o
    ZeS02DtiDzx4ZWJ8IqECVSDD+1PRaNt6wVJ445O9NjgFXURsT9l1BNiwQWpugFZDL6v5
    2e1DMVOy2n8k9Y54veuSKPhSp6WnIiREU7M/JPxe33IdRCZmhR88I/lOvdajqthOk4Ae
    waF2QQlXjSUTgCxx/FShghw9rXXsRCABVFmciRyZ0dIKeoLQJsoRDWnI9HrWcaYKF+0Y
    DPdw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=IevfBXACuv1BUaFNo/ivngM42ai2yfuRXs9o7TB51KQ=;
    b=ikuNq9kV/DgYvqkBzyR7m4Rf/330z7wfMmeTXas176NCZj+lVNnSTkk07OXk/Qhdvk
    Pt8nrmXZ6PUt/yaRKUCw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2MoFP
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:22 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:21 +0100
Subject: [PATCH can-next v7 05/24] can: isotp: check the CAN_ISOTP_OPTS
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-5-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=2710;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=okU2LEr1FCkNfArnuhMa8KlcZkyn3aePijHlhPpcX9w=;
 b=F34Dmvh+fN06fzJTq4sgq/ttihuJeHLunxthS5io+qE1u0mbdS5rYyG8Umi3KEWYkYvnZkfdJ
 VYpxjblZ5MEAYPiIra9hUr8yr5dQJ6w6UD2isXOlnzRB0gYbgzlU9d6
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_setsockopt_locked() copies the CAN_ISOTP_OPTS values into so->opt
before it checks them. When CAN_ISOTP_SF_BROADCAST and
CAN_ISOTP_CF_BROADCAST are set together, CAN_ISOTP_CF_BROADCAST is
removed and the remaining options are applied, although -EINVAL is
returned to give user feedback on the wrong configuration.

Since commit 43c973a0887d ("can: raw, isotp: copy socket options
outside of lock_sock()") the option values are copied from user space
into a local buffer before the lock is taken. Check the broadcast flags
in this copy and reject an invalid combination before so->opt is
changed. A rejected setsockopt() now leaves all socket options untouched
instead of applying a modified set of options or making prioritizations
of invalid flag combinations.

Use hweight32() to check that only one of the broadcast flags is set, so
that further broadcast flags can be added to ISOTP_ALL_BC_FLAGS without
changing the check.

As this only changes the handling of an invalid flag combination, there
is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index b4cbf56253bf..b81a795524e7 100644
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

