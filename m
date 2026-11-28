Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888149;
	b=cvffJyOkpFpUmSK2SjMkyh3LCDGxlx1gUBF35nkMb/jR59fHY/Qt/ikEUCAMHTbVkl4t
	 v529NA3EbiNw2jHrYCE/sQy0GmjvH1oQBdrxD0vDGlmPcIMnbTwLGTx73Yw7ZwqVFjxe1
	 X+uv2z8au9pN2zQeEXGAijFEkEq3d34ezrdqcRqOG5McG870PxkxP+yRaYSlOBg87m1Zv
	 8HGw8pqjrSYbrLBK7z17oZdNyvjxvvuYAjc90zIDk0cBVMhEy0v4F/FNpYIlqP9Np99FZ
	 mfPjWjeJ60N4dt7jVTxAq1c+/63sVI5R2pdfvstdPoYXlp/KkBkrUexHSN6ZQ7BBMiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888149;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iqdWk6NPXK5NngrFa9smxFW42JaOuZKp6NXxL2nUksc=;
	b=rcu5E1LK9dTgiuqNWGDYvKebeFNJTubZ+XEBfaLpdkMqXjKVYxjwF5P3bnQZ2pD3BJG1
	 IdUA7bxd7UueBhri3n/vZBfLRtQF01UaqpE8C+U87Ho9k0FsDDj0eFlXQ0yerUVvqH6aK
	 xX3qdJ3IAQgEWhqpEPwNzgI3JTCxL99kbmHzhnERhaje9So9vUw5TwB/wJ+AMMwyBqBgO
	 lYffGGzR/DciClAC32siracGmt9apHz7oACpnNz1GTpV5kec1fBqtdnrf8WBPPkLsOt5N
	 rZPa8mWBcZgnIZ8ron4SR/SvnpEuvO5Jjv69c/plFS9MqRFQkV3JicEzwzYcyWZpzzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=OpM2AcXM;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=m+kn3dzk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87928606A68D
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87928606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=OpM2AcXM;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=m+kn3dzk
ARC-Seal: i=1; a=rsa-sha256; t=1795888145; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=JvSkz+Akxa7DJRs4xEmiO8n1UnHi+ut0/losLg7/wS9KQ8xGw4ZLOrihqqdiumHHlu
    KdUL9gbLgaybHya5u/Us1oTqod09oXEeaDYiK5MkeERPmtk8gm4bSapn9h2llW1nN+av
    IhEWI4Q+BC+eIAtgRuwMcwbFYFn6+5QmietaTAXjKxwelgYeDhEFaHVZi7IwE+sCnnDp
    ljosSr9b9kzBgcPPZ5I/oQ2Q2d0iRn9QOGPvuwCehfHqNMaLQxOJccwHQTrnKrDwQ71J
    51/Nbakpq2ljnWnJzkAoZqzQnsY5k4Fh0I48DgBYVQHzC4C7P41DajEvWhwody8Gkvbd
    4dng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iqdWk6NPXK5NngrFa9smxFW42JaOuZKp6NXxL2nUksc=;
    b=ZzqFVSL0NGHBugwsf7kBKYSXz1yWsYT49JpKSPRflkXvk9XqZ7bvNwc1+WdO05xWJK
    7Nt+ULBdawMTowTYELBre5SLYCRcAJxEM2g35PnCqnVbDpNdnboMrNtaIr2TcYPCqMUu
    y5JdhsxR1Ls8oziqVIfL7dPtBNfxeeNy4o/kHG9K2wWXLFTkh90HLM35bCbsRaC7viyx
    bw09BRMsTZVkblsJUu/GCWnRBJE4WMtt4yelQREvM/ns/+r64m84BULRfkwDBd9VNEsd
    vU4NwzIJZsOk1f+qGbadn3q8Ns+LJ9T1+fC77hccN9DwbhWCLFSjMTKuO/eUEA/smAtG
    Gg3g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iqdWk6NPXK5NngrFa9smxFW42JaOuZKp6NXxL2nUksc=;
    b=OpM2AcXM5d6ailotpDnCWWmkki5yXw0juPEcLFzoBjYT9FqViDuIPuDmjiyROipIql
    Kx13zI6+G2TFbRY4lBzaaQDezORRFWCgf/hkZtj2ppT31gUchnqeAGnbuS5C7BXm1oiN
    zNRPwjCdAhrVR30ZmRHVdeQ3eMOak3b8YIpy8ljyzoOBFI0mMadidoN5n5AJXmF3ccGj
    X5D1uJCIItfUNwrCxCCA5s71JGZPmIORLQX+qZUeD75aMeqvoEjgS6CGpjgosyLoBjze
    B8U8Rfb1JzbJyfu9MQT24gkHzjuLeSdBGQdIqY/6L/JoYJNe3y1+DHArawsKOnCmiCym
    bq6Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iqdWk6NPXK5NngrFa9smxFW42JaOuZKp6NXxL2nUksc=;
    b=m+kn3dzk/AA22fJG5VKdkCQUXD3wWUTjFlz+BSqXO7QJNxZ21zJUK0rhYYg2iPma7G
    PVaY8Gn/lSGZWNOCqCDA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn51VO
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:05 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:11 +0100
Subject: [PATCH can-next v2 19/22] can: isotp: rename checkpad functions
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-19-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=4184;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=yzXiX/q7duQzfgLKWeGTvEC5/N6cEYw/8OCxwUOPN3A=;
 b=p7MjETtMKeZSTwrma+vvDwpqVwRWEH8dQPq1yj1nqX+LLuZQTqNOppEGV8lqKLKUcpGGvHOkZ
 0i0V8RxzIcFBQHVFVrKiFhQictMdsbd4xjgM7lM9f3xssazRGcthpys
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
index d5341441d00b..e3c93109b004 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -393,12 +393,12 @@ static u8 padlen(u8 datalen)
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
@@ -413,37 +413,38 @@ static int check_optimized(struct canfd_frame *cf, int start_index)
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
@@ -464,11 +465,11 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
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
 
@@ -554,11 +555,11 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
 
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
@@ -724,11 +725,11 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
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

