Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476810;
	b=J3A6OgV3znmzqVQDxxEndGe81flw1wF8kJ8C7oRp+MAbkJ7+xpz0s8qsXEa378axQRfo
	 +x+eVaClSxdeHtALc0s46xtB0+C6Jdj7AfVKmAOdszdmJswHPket1wZKOAlDJLKhinopE
	 O/wrneCUGBfkc51MJWyDO4EEk+VDxMTZD5vfUpGJI3Zeg64MqdSG6s5Ax8rHFyb9A3xtA
	 eeRqJXPK//fUS69n2ggMaasMvqrcFe+LnFeCjfodbXKFhInpjoJm57d3+umvoX7CamdrC
	 JzASe1V7gcRGeNccCEhpbRXOtzaZmNimX2IperTYhngG1fx+mI/btjd/32QfHSQSkIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476810;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0SuTyDasvSHOv/cPxMwmqTX2cpiFZI4pBpmuKGC3/5s=;
	b=qhF7A+zpFEaLROomN+6/MZrpewDXtmP4ifwaWoomOxDFKyFDYGQvlq26VQcXmA3CVZN6
	 642UoHVwi20LVse4prlBUn5HXKWIditdko4MKqpN94XR9d4OVAqdz28zKs862zdENTYho
	 Y/acqFtGfppnZFFMf7L4VnkwfpBXgI3TEXW+Y9z93VYfWvCRZeNbaOiLmxzDABN8TAEeJ
	 0D+laNlNmlObdT5O0LgVMNUkQvWD4/vGM0qPq2+MTWHIIsMDb9kGscl3lc6a6xvZKNgTn
	 3pZFaQwDaYBeQc/+FMG6qkcBwp64YV82bKJUgg8pNrOVu7oguxPJkuMBkj14s3ZjxHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=V2vvcbmv;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=PVPpUJRM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDEF606A69A
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDEF606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=V2vvcbmv;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=PVPpUJRM
ARC-Seal: i=1; a=rsa-sha256; t=1796476801; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=TZI7tAWY6b34UjiMqIrcqVGlqw6rA1IFwQb+VK6zxxot+4wnUJgW8QNkpTrCI+iEB+
    pIpmt6IX7Vs1G6F11zN9NjJu0l+5c5Sl/vfEEJLK49Dkbg7hOkCJNZJPSWzgOtcgev5O
    GMZxSxLUHBl08hhUccnwaMN+dUpwHHhqOX9kDG5VkIZla2uYHnyNAekMcZlxCS7wsqvS
    d3G4FG9X3lbhximmdyXZv/VcjrBNggdC/dtR2N0v0s8I3QFtzMYUH3CwrJ87R2ZZnbVA
    ivtsxJN3RJ8FWlAnjtlRqlDNPKUCs0jhfzfoe1U2Q3swhyq+OI1InQamaxcXWPHe2awO
    eLkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=0SuTyDasvSHOv/cPxMwmqTX2cpiFZI4pBpmuKGC3/5s=;
    b=s/eOb4M+78BuwTrJBJZKBy9eCHqkBJIefFNl0VhwebDsPOkxE0HjrlR9PJB08WjFfJ
    5p8yo8vrnPhhhF2viBcrEZ/3VG+xdyVbd5gObMQLVjup1RWjt6NhW+4mkcw1qm1TFhIA
    Ajw5QVubNX9HPpcxYMselN4dehLSg7MqnHwtSQnLFuaLGkXXFyyd5aVhDoBdEbAOQv+X
    fcgXU4USsQLss9Bb0OnA2fHN5u2MFa8ZIOPtHUeCwYaqoU22QSwerw4vkYxYeUJ1uO0A
    OwJFYDY6/u/BRMwvukRwqL/cCRyGXsOFkfivc9cpD60G9jTN3QS9inPYv7uUIpfaBQKw
    l0/A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=0SuTyDasvSHOv/cPxMwmqTX2cpiFZI4pBpmuKGC3/5s=;
    b=V2vvcbmvOLG+wXTjYRg5daIUzwQEYPVWRqiYzxzp/PZZMlVgOCVZ1195NTxpxrmzZt
    i2W2UP67jgIpiHpfPlbIMDHbE+mmFTmORRtYHzIdirDuSlUFHp3r+7OsHif9kDr+UqJe
    bEI7LYHWjcXXzaemU0QJyVHGqyfEsYsNMEBtVWWrZPcOZZpEjntsLKIIgBYC61dTc4b2
    SFHWh4Uq0cGkotofdXiRCou0q6uW24+4IzpcQOElSvgdvar6Egk8+SrTU/HRIA2UeBbk
    mWKyglo2RQ/9ajUE9pWuGF0tEHd3lNxa+Oo8nOCiXnkfKaH1wP60Px9ZdcFZa30p5VFQ
    pM+Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476801;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=0SuTyDasvSHOv/cPxMwmqTX2cpiFZI4pBpmuKGC3/5s=;
    b=PVPpUJRMFKso2VEa5aU7R5tgEiiQRaePT0ZYZbFdC4yq7NYSTGai227UuzDelt8gRR
    tGLFPW2Q2XwT1x6/faBw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK1boR
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:01 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:13 +0100
Subject: [PATCH can-next v6 21/24] can: isotp: rename checkpad functions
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-21-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=4184;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=pgBtreyqi8YB2/rE/k0MtTeVmyjI/jTx/0jkmMQoydc=;
 b=+6ecDizCM3VGrQWeeLYPwB8tnCFD7Ll7mFD5NdYucIzquKXdQy0zw5IcB8i7SfH6dSkHYneUV
 91kZrE5U//dB/qn4LYElcTPE+bHFmiIXON7HxwzyRTtZ4hxleQKXg/l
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
index 3590099581d4..66ea8530720f 100644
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
@@ -482,11 +483,11 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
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
 
@@ -572,11 +573,11 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
 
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
@@ -745,11 +746,11 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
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

