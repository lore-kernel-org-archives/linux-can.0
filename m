Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=dTJul95a3SAirXL0KP2zdZPHS4anX5yeAXMbzBejT8paH2oSmeufMCRBHxuikT/XEWuN
	 T1hbWEhg668pauoxD90QLXIqmmIdZzaD6y7bK3hhwrGEK4wO1CPB2mR0MKD+aP96kVr7g
	 ynhYXofcsarBDV6Id2gbBqD/M6uWUm1AotVGeg2dkS5Ogf9cwnZFB6Q88r4Ly9N/HObpD
	 q1pfR3qwpWXDHU3ATwUt0+qOmSvdLqfJONU6eIs3uuakqaF4Gi+zKA3MdRet9WhpTBO5i
	 35GyhayD77CYT5vj99SUFRD5/AxYz1duWfQcMwQ2pPbmywn3/yjsNqIvqjqNV3dzgpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
	b=uJugsViBL7h5sHXFYSBavDpyBjv6pTuN06zvK+eK8J/2au3t54U+VaDSiVffDrs6wjjk
	 oMOecTLky6RHy2zALcgr/4fIDeXlKlFKXHjXtRDEk4RhwCXrA+xXcrt5QY4fPtWQO6Pf5
	 5WX+4XdzRCITa/sWKkFwQ8XsxQAfvDF0/SJHOzKmpgAIiNyqPOZYSjBj+HNE/6aeLlHj+
	 f5/nclBpQMpIq066tUXYPclXUN+yJKFZtE3hNbvOR7JkqrelKHMcORdGH7KSbHZ+YJmxG
	 VIHIY8JYQ7nT5xlZLBW56HKUZZVcbP2Kipl32KjDFf1jPyyKiXWBD5F1DUfoeCsItmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=W9I2txPI;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="t/+7lTyx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64431606A334
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64431606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=W9I2txPI;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=t/+7lTyx
ARC-Seal: i=1; a=rsa-sha256; t=1796476799; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=aY9994jixGXiycDmMYgx66xqHGGzfzIiJlsgGhRaH2Vv0pQ8SCBwDJ1TYuPk9Q+1FP
    LLuNnFKrxiYjiIJgKaNSLoQhY7QzFjfmoNl5bR/9TAAlOc00//8Uucq1JTmkAFsn188i
    iRefVe+4bYugjuPZkpR0qyQuKw6YiU/zXon9BkZnlex+Syg1twfUjUQ61aTTnmrz/a68
    AwMRUxixYq45Ij1jhuiAE/8tq7ZJLtvH2ZipQXQEgvkDCsEX7izuTi9yryC24oEYeUzV
    HlVTycfRxiY/e3DU1vCyhKV1JxrTeMCARtP6AlSg3YJ/JqEhXJBKkyTBNE+/2o+t86CS
    gp9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
    b=FCEV1CqHfcVF1QX+IBjXzr87c0Em6E0OoBxHdTv1ysdUVCMJQ8iP0PQsqYkA42tYPZ
    iKt7k5vwH/FgC1rHnLEL19tmAcFuueDIdAnFhii0K8h0yaEYrgl44CzofzjW6ebQ63BU
    xdkLPTj9/PeAhMvaKs5uvD14WnvRs41epjK+y1x7K7+GEi1/g1pFaPyDtZB793kSEM+K
    W/AatAB09MQzKa56YqU01ucvXRHRsTiCFSi3FLK3lBib1wEXD0KPH5tIs8tk6BYhmAYF
    zlInZQGgPOvA48U94Xvh/MZTfF4xwoXpwpOrC4D114hsVP84+j4mVnM3JBTGmkrCBmK3
    a7Ow==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
    b=W9I2txPIiYpLIcDNqP36vWp2nTx4rpoU9KUxvyMUGactBlBtp0Ja0Efo9iY7fFhv/L
    2VG4/HYysv4KD/f8d+Egr3zNSCnv14lp4xPV7rBpeJpcNROfCxHlFTD0kiCVz92r6x2+
    Oz1li36Pz0rk6mQqOaUWFWiwlwoRBvsESVkdkpQQft5/AaRb71PlMV5h5Zt0w3SrrDBg
    wvKdaOYzIV3z8XSnMCkVTRfqpV28MCBBuMWEvZg/xF6L83Oe8o93cyZY/6YCk5xtUMRg
    ipyCmmjFaAHgfjLhfId9m6EbTRT3RpSI88UP4/xMK/s20XCBXPd8hO/5QaJ97Z8bX/xd
    MeXA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
    b=t/+7lTyxob4kjHmGNbZCD1Pd08vTbaDuBjcqpC4VwMX6ZVGC9ajZaY7QjQICkQ98k1
    gsPmuxQexLR5SR7UBKBw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DJwboA
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:19:58 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:19:56 +0100
Subject: [PATCH can-next v6 04/24] can: isotp: do not send FC.OVFLW in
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-4-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=2229;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=1sKssFD6C+D14sQ42xzbQwS+u1g1xT7LZOyOKK7IHNM=;
 b=qnx2AkiNq+Zj/D5iYTov2qdsfQWFRgqBT8tkP1biZpqEkm6xXI25G7c4GWdRVfSzk036w0Jsr
 MDM7DmhHoGlD3YMuUA6MekbLRl1YCiTRjwE0zXcAfUTpjxXMQW4H/OD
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

