Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737353;
	b=gnrbLXiMRziPvbKIAt31z2nehUAjf9oyQ3wpY9G516bj7Kgn2pAIf7engyhKK8GqUInh
	 IazGUySu7tnsvYZ9r5jrz1v+NenijYBU6mXPjydUQEd5myW07dheCZBU2ScfaCVuIWwel
	 brPGe39p16xdS0oqrOhYNOkCWi1S8qGWJumb50hXF1wJ11MOk1fcMCaDLO3HCfz5ULbfr
	 5DfpT0aF+34LbO+n2SMDCK3e+m+mhrxXW2ybVOrZBlGYjpMQyaW7YshJDz7W30RvxS84J
	 y5z7G2qOc2oPUGnEPwmezObnU2dXv5c2EIwGmEpFaiWuUlodE0+6oEQBrbizMrbOzHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737353;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ulwv8BkMduqcdtg3tIQiAQax0La2esf9EUJVMbnkRxM=;
	b=t3I/0BbAqZRKQh4uqhzk84INmg3uJTsHWA4SyDlLLjX3Gfr6TwdlxCphNlIog9R7fDVe
	 CYp36N9YnMeIvDiGCI4sfhBnFiyqBRh0JdBhlqI9KOVG+lIlL2Q4MRD3YV3onqUlVQelv
	 ujQHqxpvuoJxFqaj6msaXEWyFXaBTwsSEUfcWlHmMwb/0NjxRT6d/7POLelPmKAEu5uf+
	 z7+ncM9x1pLz5h9vGpqd6XZEe1vR3cHrYnVl+UrWOVVM7j32qyr5kQZrsze2k2pGcQ0EL
	 PQ+UitHvFIOvs8DT30qFR8kp6EZMzh2BtKhmRsDhoEjA5O9AgptZGQfAWTRgIjGX71Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="bwGfTG/z";
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=v51EI9L2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AC6606A685
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AC6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bwGfTG/z;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=v51EI9L2
ARC-Seal: i=1; a=rsa-sha256; t=1796737345; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=a4GLTKy0ShU2hh/FSZh/D3qWl+9qutIFS58jlHQ/0S04YGDYpCrwMBck1Pq3bFy34h
    AWnIsF5zjwt/TzgOlYkFX9Q8hOgeEmUNaEU/gAFc73oKDcuptQq4iIBzq2waab38PylG
    A2B1abb1zwTqLsSdchs62yaFZFH+0KWnuA36PhHcVG/GmljNuwDSbxzZoswoO3iW1HM5
    dhx1GnXQC4f/arAs+WhmKFe76Rxf85o+MvFD12jxAXXw7fl2TrvltqlHSfPJeFhaCNFh
    uKDwYe9U/ilvqw8GVKu+t3FgQ4rCGwxL+FvmvVhX8WK7xyEUrHTYlIfkiAiRgRPiZKHs
    e/yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Ulwv8BkMduqcdtg3tIQiAQax0La2esf9EUJVMbnkRxM=;
    b=Nnkr4K4kodfLgvuBOtVajlLty+CVbaQCO8oURxqZ49OB21CRYNGTTN8P9QAlOBM2id
    8Un+0yWsKnj0PEB3JtxRPfpBUHOk808me6QUXljlExk1A4P1pf5TxDQsXAXegp+Ld7FP
    K21W+/vSzVT3HN/p28VTNUlMngdb78TzNw+tQZEUK+b1asLxpZIQ5wJlwdloYSIzpw7j
    1WSVcI7vYPs4KhZIY2ysYMRMG1e2s7ybXlFZbJJZZgtsGaOrbIKZk29l4Co+/DWowsoX
    z4FJSt045shJt4cYN+1V/Z6342R/VIoLn6o7wwRLQXmDQRTvIBTFFWtfhnfkvNZGDmaj
    H1LQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Ulwv8BkMduqcdtg3tIQiAQax0La2esf9EUJVMbnkRxM=;
    b=bwGfTG/zzIHETpOfvzca7u+8a2b4Nyg1By3Ksjhv+xJ6OMBW8fT6xuiadAUHMowiJN
    xrSuWCfcLvu7R02HEGITLhevy8jJmkAXlNmeIHaenrgwuX9ncoUNq69lT6SefXDwGUH/
    4Bwmbz3g4KB4C3lBplIjQDrpfyLA3Qj/iwVLepUDOfOV6YERzSLIuOnd30CpXv7TTLzn
    cRtrIcDrSuXvkOQvWh7nqNFIvrj0Kje12fnLJzcUuLIopX5h6YJ0sww/SHkJ8bT3hFq3
    OVha4gsmnEP/St5SOpZnlxtNgT1pof5V55nllvAD+SV24pEyWDgfW8gNdcD9W/aqqaPB
    b51Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737345;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=Ulwv8BkMduqcdtg3tIQiAQax0La2esf9EUJVMbnkRxM=;
    b=v51EI9L28AQL2WCUXLx7QBCH6ZcFbwM2JhAgZ5C8/WgNpHYYPgiNewuA3nGnkcz6le
    1jhS7MAoQK8QIUEbYDAQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgPwdd
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:25 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:24 +0100
Subject: [PATCH can-next v8 21/24] can: isotp: rename checkpad functions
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-21-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=4184;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=fIyljFbuZ1NT3p9y45E7nvGMJ6GZ6q5zlsrvhrjEH+A=;
 b=B6G8Y+VMSiX3D96asyEQJtH0VmGw8UMXQNiVJ+sSUz1YHZebIYNkrX7nvt0LFLj7TPLTBCIte
 9E7Br7+SPvhC4XR4f37QcNozDhLomZS1DwJW0LKgEojpo7WPbBMMWOE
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
index b6b4e1cf0339..d9b9aaf78b01 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -402,12 +402,12 @@ static u8 padlen(u8 datalen)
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
@@ -422,37 +422,38 @@ static int check_optimized(struct canfd_frame *cf, int start_index)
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
@@ -483,11 +484,11 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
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
 
@@ -573,11 +574,11 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
 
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
@@ -746,11 +747,11 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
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

