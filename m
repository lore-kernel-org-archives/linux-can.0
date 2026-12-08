Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737352;
	b=qHhEDgyLMU4xossKlmniL4viq5LEmlfJPx0D5Tobd6vgFx3ehjTsC1b4+ZfyCYe5JrIc
	 gF3xpxRBWpUVQp0frg+Pp6eO0sWIqQxy/3OJNixmJI6GbWwuXeTGf0t+3tna7twB+7wUt
	 YyDCaTda9nijZyM5aj9XunSgujDn+1DOrNqUx8CEWFi0RnCD5sID93B1ajUhhoYZWxG72
	 9vfCfL8OIv7pbmtOTs6MB9Wkp02ErE21MPJnr+Auu0hJ2xhBGgMTWQnT4rZjp9Z0U+VHZ
	 978qU1/uYMmMMeoWXLzg7ttQdo3YIMo5rndMRTL1RecqbSMtSqS8S8qDDtck/MFlTpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737352;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
	b=JfkCUh0UghATUK3vvlnKr5shKjvDfKqAhnkKUgKk9xOmLdQjsfSxXFZqQtwOB9JTDOZo
	 3d+GVcdAfhQ5PTaXsIdXJ15/kHmyycAYJGqXuORZzDnThrMIX1N15hiuT736q0s4t4M0O
	 st1KgSRq/piZ3yeb2IFCIJDN0tvf4Uz09kpxbohF/3Tc3AG+gE3lvfw3h6HKMnQjYRZz/
	 BTI/DAZftdclT077zyDld8FDDkT04yAm1ABLieAVUyYEHKKl6R4PsEHYVhLHJQRXTUmz8
	 nyCE4foswIOJTuIT5BmmZ5R3WplWHlG+8Rfl7COcthIvv6+1w0ZJashuQo2kOBsQWkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=h+3tyloh;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=YZWB13Lw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C8C606A334
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C8C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=h+3tyloh;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=YZWB13Lw
ARC-Seal: i=1; a=rsa-sha256; t=1796737342; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=XZCqgvx/6ElNx+x6eAHAm8cnbATU3CXzNdstXfxrhGsStZu2NtDekKe0yIfydVYiXh
    8kxzel2dtnEFdMpOC/EAW3Sf6IOSGlzWvmPp2DcuTvO98wWL5op18zUr0oXkPsa3UUgP
    9rmgprfS1BbFPc4FBq7QmXzoIuhOTg3zc5XZ8oeFrRdWrqhq/dasdy9eB36URO38y85k
    ysok2aeLdFLyUhG2T8AN02T3m3R+mLsBJJnICurEk4tQgQsJQKQd7MtxgBGjbQRVQa/x
    6w9AZRBvtAy+2nEKyLScxGo08SzD6udnjnmTRB53VdS7Ebz6PhsBvl3cdY2v8ZZcezIf
    cpVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
    b=cPA1rIwX55mk7TePmipgjBgkC0r0VY1N2b10GROna1VchagZfQkXtLNvg/z56i1l6d
    kPkY7zpxN3bw2MNyuw6iLNmK1SAalMXz8kL+/ECj0DzfzdJKB14n64WZUpb9Ub/rFzvH
    09MdtKwQ7hdJOKGc83bgmWbTgWkt0jdKWoQ/4d6GJkpRY2SOSK1dXrnGruzsXAYeWIow
    JqICcvHKMlu5++eMHWNHUOUYlwiw3UHiuSWhRe1hrWfaJrDRaA1JiNNGtgFHu0Zu9X+A
    BfO+/kc3fU8uYYDBSoOpemZcdLIBwfoZvgAMnuJ6e2KaefUcejnQTTeeeG2E2MaO3rKg
    hQdQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
    b=h+3tylohSiEdUl0H9dXLnZQmDltCB5eVfNYiNo3yZzn63qkQAxn9z0fPpn8reQZlN3
    UkEXWoBci/5JKDpeuSKSfyfE/0iE50kWZZtlq2JbOq5rHqYE9NDO37l2OTrJp6GIceC3
    tT5RTY9c+ticcfZnygDRlQunxh6iKX8JPaSsVjM21fd6TgEhXQCQeXR8p+HbWC2f9ALy
    rJqlLsrzsloUsvDpbe0Uu/GmHnMdxfIzIKt3PqgJGkrXJ740gjoHAkGh0B6q5+pyqY3N
    qBDnIsHaG/Q4n0hc1CK1URVJB7B9ZuaRb+stn7dncieX+NXWBhRXU39RVrMua8hw/VUr
    hQmw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737342;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
    b=YZWB13LwtSGh1KfTDMuhvc5QSecrjlJRtNg/PAz8Fjq0IOfCZXUfYKjaGHq1K97i9e
    aCxIOCLDL0iGlejBumCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgMwdM
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:22 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:07 +0100
Subject: [PATCH can-next v8 04/24] can: isotp: do not send FC.OVFLW in
 listen mode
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-4-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=2229;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=1sKssFD6C+D14sQ42xzbQwS+u1g1xT7LZOyOKK7IHNM=;
 b=IbaniRsavBSDQbtNQm3CfPzgeM1h3gbl1HBnWhJ3i7mQdP1tHq3P7ysEaFF9C80akMyCi7ohG
 lWT+MHfGS50BlF4P3T0nNrRXd4LwZWQotDW0L21vNm6M52OvchUQOl1
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_rcv_ff() sends a FC with overflow status when the FF_DL exceeds
the receive buffer before CAN_ISOTP_LISTEN_MODE is checked. So a socket
in listen mode, which is intended to monitor the ISO-TP traffic
passively, sends a FC.OVFLW on the bus when a received FF exceeds its
receive buffer (max_pdu_size). This aborts the transfer between other
nodes using the same CAN IDs.

Move the listen mode check from the callers into isotp_send_fc() before
any state changes to cover all FC frames.

Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index f8bf62ca1eb1..b4cbf56253bf 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -292,10 +292,14 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	struct can_skb_ext *csx;
 	struct canfd_frame *ncf;
 	struct isotp_sock *so = isotp_sk(sk);
 	int can_send_ret;
 
+	/* no creation of flow control frames in listen mode */
+	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
+		return 0;
+
 	nskb = alloc_skb(so->ll.mtu, gfp_any());
 	if (!nskb)
 		return 1;
 
 	csx = can_skb_ext_add(nskb);
@@ -641,14 +645,10 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 
 	/* start rx timeout, isotp_send_fc() restarts it */
 	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
-	/* no creation of flow control frames */
-	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
-		return 0;
-
 	/* send our first FC frame */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 	return 0;
 }
 
@@ -742,14 +742,10 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
 	/* perform blocksize handling, if enabled */
 	if (!so->rxfc.bs || ++so->rx.bs < so->rxfc.bs)
 		return 0;
 
-	/* no creation of flow control frames */
-	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
-		return 0;
-
 	/* we reached the specified blocksize so->rxfc.bs */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 	return 0;
 }
 

-- 
2.53.0

