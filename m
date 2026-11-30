Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044940;
	b=wCA3i5Dw/8LPz9Z8Aw7ygD80sVohKC6vQTLcKfGyutaToosd1bt2tP6KZw+voOD4tCU6
	 0DJywbBtW7+b8T1InJT1y+tVcMRsjz5NI0iCho9XqLdmKMyyezBLHXIW2usr04p+Cqw8C
	 fQsM0UbQ85mi7kwIsaL2DvW6C46rHGnfdwC9z3AvfMYxJUPZWBZryx8NfNHzzlYcUwN+E
	 jP1c1DcOsxxHIeMpFZL5T1qh7+zcD2cy4QyzkHQoO5MIwaUMdIMLp1up4zO4dAlzjM4do
	 +ExYGsvg8SWHBjEpxgrfIEw//Q0RaXO1tgGAdqNfetTEU7e8K7HzJ5yGmybeIaWOEwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044940;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F/CACbrtwBzDs5jAqfUURcfGT4knlQbYKp/8a6zMtdo=;
	b=BC3ERM5Ebe4cAVQr0VNw5+aBhok5gxLgbrbH9+uDel1j+I48ibmdCv9e9M0nwccGT3LX
	 cH6BgO0wVqL2LIIN1ifFfoYipayOyjQjhDD9P6ejk3onWT3nV56V9Ik+Uz3LPbVhncY9i
	 EXyxpOSE0OLdzPD07rpvxNp++zvLBMdiJO/py4F6FzU7teo8w1r1i+j+iQ65goaDUwCJI
	 aiyssi8ksGkUlQIQixUVxnn9/+yYXlS+7vdjXRpR898N+JIGLixZ/2AqPfM2/Bj/37kMG
	 A1y6SkFpI6Gee19Ty4oV6OS2UbxwTFTFENH7HvWaoGYQeq1knnVN4tQTOt/VZkSOZdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Jr3a9T8i;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Kk5croKr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747CD60A2618
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747CD60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Jr3a9T8i;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Kk5croKr
ARC-Seal: i=1; a=rsa-sha256; t=1796044931; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=mZfcjX//j1X1Ur86IFxIY4pLMXZHSrrPe3cyxTQwWGPi7ai+O+CGXNTjjR1gA1JuV+
    3foXD3oQUZ06GE/dmHbZQt+xaI+d+PDN+HlfyuKCNPVc1yKqFWHj3r2W9xHlHSDae9MP
    SiUq1NjDKtBIrpl+wlI8CzC1R2qLUXdCcV4xcaeP1EUstkt3c3087vYdxqzR330FmFHn
    7wEK/g+7vcHvyplVvrfNqHfMAyekVGkw6hohEgMlxCFTXWTD6AdM8pATQrVhhRuyKTcS
    P4zK3VG36igh9lTnUxl0bft9aylT99nUdwEebcMcgEzTMAjWUKL5kK+F/WLLoqEfAGTd
    QrjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=F/CACbrtwBzDs5jAqfUURcfGT4knlQbYKp/8a6zMtdo=;
    b=AJiQjORCF6oucKW+gXsc/pAPXJ6UmyErwAVuL/w1i2YXk+vxxcSF/72yrwQEMAghLi
    wphWzaWayBwE6TZFULn7TBHdcqWJDoRyh8O2U6rgF7vXIUdnsVk1GCEzS2GMoRgFq3Qy
    fsEaqUk4TB/NA2JrBf1ZY9+jnS4gLbGFo+B7lBOv5p7Ifr9RUXg1AZCNCQzwyV/cfG5c
    uEghKEKXEHTk8v3ggmDUbSCHuCXOt5X5JJgGvPHvtfzTUN7Cvl1J63Jczge32tx5zf1p
    g6jTnErUxkNIatUGvr7AuCp4ChuCl0KA9uRD20I3iXHWC9ItuVjTI+PGHlcM2rkbNAlX
    4dhQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=F/CACbrtwBzDs5jAqfUURcfGT4knlQbYKp/8a6zMtdo=;
    b=Jr3a9T8ixvyeLFBOOoeDPUfvDbxUy0yh1Q4CcXtYP9BkODrpzuPVIKvRNvlsidrFuO
    BiN1i0+EgjCOV7r3tLBboUU1apwylC5YrbqkGwOCi8MgxPrT1eNtB2ntQCy6OQ7Cq1YE
    2inYB4vDWHWI7Sk2iB6/UD5V1BCxG6/yCvIkTaKYBod8GmjqrMHsyLc0spBU8JUFkdzB
    e8+ZUspPmfQbvo0XO/KPxExZU/iYHXEgMwjT4MRwX+FspVdH73ANou7lDr7hhymLB6Gj
    k49XXw71lpdafz9lOQJPbkvZsVVl4L0xvjBHVPPlpRI7uEY4bqkS1N/CFXEtn2A7t90M
    9/1Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=F/CACbrtwBzDs5jAqfUURcfGT4knlQbYKp/8a6zMtdo=;
    b=Kk5croKrDpbW46J1airZiLaOVjl1Zk0NBZ5FBGjVPVYdIEyaaQtdsKZaB6DdXa2vtW
    uFYyV9FrmODqHT6TH8Cg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMB7Uy
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:11 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:23 +0100
Subject: [PATCH can-next v3 20/23] can: isotp: rename checkpad functions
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-20-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=4184;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=j0xciJF+Dbge/7CqNnjiK16bx2G80Hvo1lEUNifWqMk=;
 b=4DeSbfo6zHt0Q9r4uA2nE673kb3wexoIbw/ZBgnj1wjuMv1jynEP2cPxB1ku/dV5Xvw+AhO8v
 /inHMm5yBZ8ASHw5+n7bfUPv/eb1AjriuSlWPL2+JE2Ra64R4Ejw6wJ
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

