Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143892;
	b=NsjQB2XTrOhhxOhhc97H+f+239NjCAucXQRuFdwdo0XVzmqoK6klykPTB7F2AeJddv92
	 TF6S4s2q/acak1pGcjzFPzRqGR4UyW8ez3TCFnA7O8kUAUV4GDzJh6xJxqkDasz+EMhwT
	 oH7Th44AQD/yHqWW0z0wrbWwK5LwpYmDDoFAQ9v8c7x4iojcJ8LPlPJNdnGWMJ9jSUEb0
	 C6/IzBer9VIELj0JFjeAAl4E02p+xPQ/zSE5r1qk+PS1adwOgIONPIvYLhRWcQof05ChY
	 lMjLSS7oM2J5dpuPNzgiAB2GD6AK8B/U5iaAV37iApLwfXC4un2s7fsD49w5ckrQtNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143892;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F/CACbrtwBzDs5jAqfUURcfGT4knlQbYKp/8a6zMtdo=;
	b=FCmaXkjO2f9oayqdCTU3injVyOtngZO5Wcsrxn6OYbTnpIlY8dS4aJlU34zsSayMBz1l
	 TX5IS2VjHtm6Jp0q4l/ujEzZWFK3D/0Eu6a/njtwN5Fcv0Fp9m1hW8pMNa4S+akY4ttHG
	 jbnPbo0ogyAPShrVcODT7pnwhrJuKivbHmBSaAhlZmdyk1SF507LpaPwlUbLnHww8iDjg
	 8H3UyAwCfB3ie29VB5nhflD41iA5Llj4MCGjVXMvjCchzVlXkaB2GtuIzUx06ku1cGffW
	 KojDkiqDzjMaCa3Ww5u5JYVYn9kDttrkbSPlazAGe16LAg4PT7panIpuNp1NDsGTX1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Ay6vstM2;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ugPHMhUC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5880F606A68A
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5880F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Ay6vstM2;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ugPHMhUC
ARC-Seal: i=1; a=rsa-sha256; t=1796143880; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=UoVLsqtJbosSumm3ef61bygr9dJS2BClJ6TOMPdZGQWalfalbDIKFEh60GVjoKlEvw
    PYJoAX2O2WIGLzmKOLEJvBR6X3OU6QlE/AilBYp1CUE2nmObsaMasGwNE+jIDtzjI5D5
    sF6woi5M6l9kgm8zSDuFDQeo5yvRzpGbu6l4ZRkyFnnBUHPjd743MZLMFVvNihSAA6v4
    5t0IhfMDLcHdl3fIyIBXv3UTdciRhCCmTh7cnKx2wA4s31MPn8Ma4BzuCqsqY1seSAQL
    lDEX0t0UmyF0NLS3wZG0UC+r+gcFRht5R+Qql6hUMC1w42m5s45s7jJ2RWuRl+r9RAtN
    +y2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143880;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=F/CACbrtwBzDs5jAqfUURcfGT4knlQbYKp/8a6zMtdo=;
    b=qvc3piiaF8JV4x3K59cyHv7FqBIvmhqXlSROJdRMYbrbmXJ9NvhdSWk3ULOOzo5W0z
    o17R56zaqMXJ4j8lBgfOZtyCv4/wMQ7O+2xL1VzlzR9XNd87N5iqMNIdhQikfZL3SFdg
    Pyu4DF/zGAkYItD383XCBrJppzWkuA5w+WzZj6yXNB7CKGby8T+JMnByvZcGHBHhoeNS
    ZqceYCsXNSU04k3WGQc40WBf2oP15PQxfT1XF11upslsinLgoIAnvXC4yC8YLg2uT7Z2
    z6szBj069pnBRoG0+PGzUCWTYa0Gp7U6OWHgBJfhphKP+4H1huCsGzLAOgsQz41xgsmd
    kTIQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143880;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=F/CACbrtwBzDs5jAqfUURcfGT4knlQbYKp/8a6zMtdo=;
    b=Ay6vstM2GfnDIPH72i29+LeWI1zKBiAhtfbJLx6ERg5zy43wA/K7JHUftVuiDiAmWX
    9F/E0DywFB4vI/Kr5AsI+oH89m57CMNpDlL7TRg9T8YFoxVXej7s5KKxgmb7Aj7QTmJj
    J+5eUl1ZvAeR5USFTAVE1WD2J4c016/pKoGUq3fUq6UjOOShCMtSF4O6CL+CBnlN4uYk
    TrpldxKh9NxbBWAsNlkFmqvm5OYYv8iGJ3DjR70/Ue8Zffa0BiFNt3HwuJBtfb+sSL1c
    QtRz3cGs3QC2ko1I+SFW6hmC2LO4ByAi/1MaDpLPxCgErgAUMEgw4owGPs+v4MeQoebI
    N5ew==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143880;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=F/CACbrtwBzDs5jAqfUURcfGT4knlQbYKp/8a6zMtdo=;
    b=ugPHMhUC1LGfHgIzqzVar4+uBcz1X885c4Q//3qIMNIej95i45zlMx25rQWevZbCVY
    IYASYqlNY+1GrdeW5LCw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpJGh1
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:19 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:29 +0100
Subject: [PATCH can-next v4 20/23] can: isotp: rename checkpad functions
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-20-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=4184;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=j0xciJF+Dbge/7CqNnjiK16bx2G80Hvo1lEUNifWqMk=;
 b=MutQTvkXXSX7mvDiKpWAwtMagDrs7vRfK5l56fmS6MnMTfQyzJkbxMoWdw++ik7R8QKkYIabQ
 5Q3z7h/Ik9UC9MBTNKrQBT6xImofaxDiEKbU9DAqJOXlEJAWOWEeAs/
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
index f629a30d54f1..483c21e94f2b 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -392,12 +392,12 @@ static u8 padlen(u8 datalen)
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
@@ -412,37 +412,38 @@ static int check_optimized(struct canfd_frame *cf, int start_index)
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
@@ -463,11 +464,11 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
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

