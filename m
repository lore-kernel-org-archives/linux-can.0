Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298968;
	b=5BJG2Bwh70am2sSspwNwY+fvOzyAOBqSCMlk97HqoGXXeUS2HD1PEYXcS1UYxIqt94/E
	 OZ11eFZZqrLwKRJkZKU3KGTjE59VEX1upK8ywZ1UdMpCOqXHuLLWdYG33zmzTAGuKHYoT
	 hyMWLnkALPuDu1Yzu0x622jOt6w+PwiXM8hEMfYT98AJxKaVJYTpBIBQRH9WFtPvsgiXB
	 Jtyzu4gpnJiX4BS60e0WExu2JQm3tEHVUTP3LvBngdtWOHYR9yK7ZH5sQXZWaVEFDt7lA
	 0BeLLIzQ323M8aZA7hFp/TD1R+7tGEYfFRXoZ1IaE+zDWViSFIKB4pBWNQTIelfARGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298968;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AraiZgB2/8uwTjEBTuUMdADqly6lZpV2n3oabSUeib4=;
	b=tSVyD5MwkcpT1pV9tyGGW+gtWCwiTlq248VXXNw8Z/p9fFDNNJxj7S13J5204GwUxogv
	 V4+X5n8It+g/CkrVEwPMohQDhL6YUXfS0QKxCAJD6HPjRHvR6egbOMcojd6xmz+995sH/
	 W3Y3dXZRWF8OTvxx326/sr0qzURA2z4s21K+oBjwkZ74w3h7ITxyJsnN8PZFqRpu3Mml3
	 t4FbB9N3EbYAixrPDDGKjfUqOdO28+aXLF0tuAr2Cajs3f97ei+39PAn5OEUOPMxDt8t+
	 tI/KjmnBZ1URd2J2NMD3jrA2y0b3giik8X8kxDQjF/jp5UiKsUYks5qUgYxk5X1HTXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TzjhK1Zi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=DXzNzGZt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727FD606A333
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727FD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TzjhK1Zi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=DXzNzGZt
ARC-Seal: i=1; a=rsa-sha256; t=1796298960; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=eG4wS+Zt4yA+UbNQEqN8O7D/skzDfdJiCkcYIxiWuXyFWgC1CBeQb9i6kyYVkgj1id
    SoaguZhCAEZe/9TVOmYIvxDq9V8dv5UvJU7M/iymcSFu9OBSAjkonVuM7TNDfAh80fuG
    tJ4Jy9i74xxWhiw0qHu2X7Ys7Zibi/mJ15Thvg+B6hRXkOKwiDn1MB5/pWkLDoF7qO+H
    N9dK5jM7aG+EroLAbxOe+Giq99DxASdlRrlbA/vfZuAlNLUNhqhpLVXyGGFVMRvg+yy1
    hO/V/2uYAqzIVYRrYciSaPNZwgtJr5f/x73VKVOrDoaM8JQB5FLeZX5PZTF4kJzHX69U
    EubA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=AraiZgB2/8uwTjEBTuUMdADqly6lZpV2n3oabSUeib4=;
    b=r7x4MlvNpkYCPvVFTIwwkqrGC4CFReOxJwcM+P73KQtPbkUx0dVhXIqDf+57Zs/Sts
    cbMnC3eFD3EKCjKGc7KIbPp0jp4oZmP6IYyv03M4xkGF2Bu8hIZ6C+n/H8EOMqVtjsZc
    nM4qkoc+UGdbbRG2G77m7pxtv9CTFU7krbQzMvYt6fPMeUS4nxHLwIRbXXPe8GIcm8tE
    kCrXhhA72uhLjqoT9/lCjCiqqvsjh+OMAaJSnAPKX7BQC+k2vlXW24a/KhJ1FVCYbpe9
    nKxGTaj9/FZP1dERaNI33U/wecM+zmNhH7kmpfOBx05Dz0iCw81DvxQt0pdcnnWMJPuD
    qMOA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=AraiZgB2/8uwTjEBTuUMdADqly6lZpV2n3oabSUeib4=;
    b=TzjhK1ZiT6Vc802VgQbNh8ERb9YCe68RPbDzZYM5ZGZyw4S+bKQBp7Jxjl2ManIUpe
    Fz9YqJ2Jdw/cZguUzigQxO8RkdJ2IiAdtu0PtTwjnCiD0lOgQOZNtW+bSqjDqTnQmkt8
    IhQhz8f791h19kMNDSW+UKokQ7F667jrhpV8ZnMRrpszGQid50DOQ+AcVJm91A0ylUu5
    plADdrmrw57pm4Y5wS3eTI9TMO2H0W1f3JgBPuIfL5HAqKrODBIIh0n3BukJkEgnjpRF
    JtSC8sRnljpeAvt5zA5+kY3KO6eJA15ZPu05fc59jL/5CY5VhaZPKFWA//UI6z0cfnMO
    d3mA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298960;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=AraiZgB2/8uwTjEBTuUMdADqly6lZpV2n3oabSUeib4=;
    b=DXzNzGZtpqeK7u1QmC/QBgyw0Ao03Ir7ZX3+XumF02nXiQ2jekaa7XyZ/8pUYgMVVX
    5F5D39wdQ+GAMkjCJNBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3Bu0SRA
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:56:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:11 +0100
Subject: [PATCH can-next v5 21/24] can: isotp: rename checkpad functions
 returning bool values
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-21-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298957; l=4184;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=cAMvRSRTlfGhchIzGj0MeTCIZKHIKbB5QZpBo1u+gW0=;
 b=fNediPJi2h74Ay1A0ieLpjfIDHMxUKuL4eShiEcpoW1GfcM97g3lI3Xo4ma6stkq0ZkcHfnLB
 4VglzUiW9ydDUpjovWVZLM6zh2ONa76WAM3z17AcD7yngKcrM2xkuKy
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The checkpad functions return true when failing. Rename the functions
to reflect their functionality together with a conversion to bool
return values.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 79ddbc2e3c57..298b5c0a16ba 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -399,12 +399,12 @@ static u8 padlen(u8 datalen)
 		return 64;
 
 	return plen[datalen];
 }
 
-/* check for length optimization and return 1/true when the check fails */
-static int check_optimized(struct canfd_frame *cf, int start_index)
+/* check for length optimization and return true when the check fails */
+static bool chk_optimized_fail(struct canfd_frame *cf, int start_index)
 {
 	/* for CAN_DL <= 8 the start_index is equal to the CAN_DL as the
 	 * padding would start at this point. E.g. if the padding would
 	 * start at cf.data[7] cf->len has to be 7 to be optimal.
 	 * Note: The data[] index starts with zero.
@@ -419,37 +419,38 @@ static int check_optimized(struct canfd_frame *cf, int start_index)
 	 * point the padlen(cf->len) is always equal to cf->len.
 	 */
 	return (cf->len != padlen(start_index));
 }
 
-/* check padding and return 1/true when the check fails */
-static int check_pad(struct isotp_sock *so, struct canfd_frame *cf,
-		     int start_index, u8 content)
+/* check padding and return true when the check fails */
+static bool chk_pad_fail(struct isotp_sock *so, struct canfd_frame *cf,
+			 int start_index, u8 content)
 {
 	int i;
 
 	/* no RX_PADDING value => check length of optimized frame length */
 	if (!(so->opt.flags & CAN_ISOTP_RX_PADDING)) {
 		if (so->opt.flags & CAN_ISOTP_CHK_PAD_LEN)
-			return check_optimized(cf, start_index);
+			return chk_optimized_fail(cf, start_index);
 
 		/* no rx padding content => ignore CAN_ISOTP_CHK_PAD_DATA */
-		return 0;
+		return false;
 	}
 
 	/* check datalength of correctly padded CAN frame */
 	if ((so->opt.flags & CAN_ISOTP_CHK_PAD_LEN) &&
 	    cf->len != padlen(cf->len))
-		return 1;
+		return true;
 
 	/* check padding content */
 	if (so->opt.flags & CAN_ISOTP_CHK_PAD_DATA) {
 		for (i = start_index; i < cf->len; i++)
 			if (cf->data[i] != content)
-				return 1;
+				return true;
 	}
-	return 0;
+
+	return false;
 }
 
 static void isotp_send_cframe(struct isotp_sock *so);
 
 static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
@@ -479,11 +480,11 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 	    READ_ONCE(so->tx.state) != ISOTP_WAIT_FIRST_FC)
 		return 1;
 
 	if ((cf->len < ae + FC_CONTENT_SZ) ||
 	    ((so->opt.flags & ISOTP_CHECK_PADDING) &&
-	     check_pad(so, cf, ae + FC_CONTENT_SZ, so->opt.rxpad_content))) {
+	     chk_pad_fail(so, cf, ae + FC_CONTENT_SZ, so->opt.rxpad_content))) {
 		/* malformed PDU - report 'not a data message' */
 		sk->sk_err = EBADMSG;
 		if (!sock_flag(sk, SOCK_DEAD))
 			sk_error_report(sk);
 
@@ -569,11 +570,11 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
 
 	if (!len || len > cf->len - pcilen)
 		return 1;
 
 	if ((so->opt.flags & ISOTP_CHECK_PADDING) &&
-	    check_pad(so, cf, pcilen + len, so->opt.rxpad_content)) {
+	    chk_pad_fail(so, cf, pcilen + len, so->opt.rxpad_content)) {
 		/* malformed PDU - report 'not a data message' */
 		sk->sk_err = EBADMSG;
 		if (!sock_flag(sk, SOCK_DEAD))
 			sk_error_report(sk);
 		return 1;
@@ -739,11 +740,11 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	if (so->rx.idx >= so->rx.len) {
 		/* we are done */
 		WRITE_ONCE(so->rx.state, ISOTP_IDLE);
 
 		if ((so->opt.flags & ISOTP_CHECK_PADDING) &&
-		    check_pad(so, cf, i + 1, so->opt.rxpad_content)) {
+		    chk_pad_fail(so, cf, i + 1, so->opt.rxpad_content)) {
 			/* malformed PDU - report 'not a data message' */
 			sk->sk_err = EBADMSG;
 			if (!sock_flag(sk, SOCK_DEAD))
 				sk_error_report(sk);
 			return 1;

-- 
2.53.0

