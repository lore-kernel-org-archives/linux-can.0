Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644954;
	b=lcf43uFLP2uFJRvtPM9N7QFOwGGWB1U1+LmQBEp2lApaEv88T2wzU+bkkniwOWCVpOju
	 ywnhJP3mD2uLkd9nM2gGgXbwzB8/+7rHlXrtpIT6hFt2/V1mmH4HJiJWaqVR6E9d9EYY5
	 iQM5VYOJRyL7YsB+J3VFmbHDDtH8aOX7FEMp8tpiCdCBS0KtUES25kVT1h1tL4w0O5VPS
	 UXFnlkG0W8g2YUf+7/59LWhQ7vkZSWj+AiAFlxRZzN9DpS5Oa4V4dWSucdkP9m9Khvgsp
	 3dVmk680g3DvBbJmmdtV2WZM/spS/UWjN8awyGES4bZBElgVaIiYdFm4cFKiiyxxvFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644954;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cdojOUqzlxXojt0hs06kbswrcYUrq0tVfjqqgFH6dkk=;
	b=3T/c4gLUStuwP/Kmjp7a93/raizLUXGAfwJQis3TypJw69uGW2bWYVGH+Oh75TIulx+T
	 fdl5pVG+dqgcT5XZVXdoqeun0hjLyJIAgKdBfXR51xLw8SkkhOMjHnCyDDkEY8KPvctpm
	 45bae7ICtCici1uAWf5UzUimDJQumlF1Qj11K0EN/+ObW0isbtotaRI8/ejNrTgWaNoL3
	 vfdjiqAwSu/SDEVN6Wf3Z2t7xjHNskEOfWC9NrFo1XcRwfXIFautPW01bcJpcaXmH/vea
	 m7AHn7OLdZIo4tjvjz8oM1HyyyvIrwePY23q0xvavbheiZvskkP73dkw/z9v3QKm+HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=KVXByMmg;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=qPrzHwkg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BCB606A33C
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BCB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=KVXByMmg;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=qPrzHwkg
ARC-Seal: i=1; a=rsa-sha256; t=1796644945; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Omc8WQmk5aLgxsLqlf2ScMqSF8S90Jb8q/mMhGGM48k1eiozSpEpkFagsRDRFtr0uv
    YM7XD9d/v25x2q8cHMkAGmpPK1bzugfqfPHYCqCocz8JErFpPMWbsBqew6xA3UqkTGWs
    8o05i1GJg3R4rB+N7cU0I1b9DTK7D1NuVTWm1tDTBcMnwOJxXkoPlC81vFURaDJIFsFw
    Ky5l3sWV3bvoNvVI9PPlIdDXAxuEQkaH5pMiqn7ZI5xJKbgoJ82gwOJTo8u/6hungTTK
    CYiq8j+WbeHyUPuPYR7hZL35Kb1pkZQOEjL61NrMYYrFe+tOgmTVgygR2w94JvF96V2G
    G6Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644945;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=cdojOUqzlxXojt0hs06kbswrcYUrq0tVfjqqgFH6dkk=;
    b=LCarVhifUslPAwLe1x+EDpBDD3VRMSm2Es7n+SB7XrqlG3tcMOHQiVPJwwHcsW3GCr
    xumcZNKFwBokCM1ww8iFux9H1r379CPWioLbuUfwgU4YblIBfdzaNmbE5EFSd1anQ9zT
    JKGHDrPc+AXe1AHUyqvuXS9UpSMBVNwz69b16z9pY5vxYisclBLBMOQRut5Zny+1Eahk
    WfNP/g8ysQKyFvPZVBmLxLo5/ChsaY7nQicNEDcKI+tmgcfrBmCNip3xyaoR2F5F6Kb5
    JO8t8/zuefjrZB3trU7a/vtkocL0qBgWB9NcZnbqvgoXDn9wwBWypdcTwi4iSb3KyqkX
    WHWg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644945;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=cdojOUqzlxXojt0hs06kbswrcYUrq0tVfjqqgFH6dkk=;
    b=KVXByMmgNCbODj5h5PZaSHAwzGkdW1QdTfPp0t6WYTXCtwrUozN4ximKXSGdbE8adT
    H9KFiGydZ9QA/nD63Er59xFeULJo18/keuTCI0iHHWVDSgIFIxzPdr3A/dsEf71Bi9y8
    DkIxy8raI7kn8mj2D9uyVAymCYT83jvbtBfrc/V9QQ8/JZjgu/x9e54BiGLYwRz1PhVB
    Zi1MnQQgLom5P4/5elvYUBPOIyfZmfi7qtDtV84I/r+gdjWY3GovzYsWDpndSh0Alj72
    TSRu4gYqnXDd0HsS6tgE969J/a2e9scuz6WP6Lzb/kiv7rz1PFBC2iw/IjcafBaWoxeF
    n9lw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644945;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=cdojOUqzlxXojt0hs06kbswrcYUrq0tVfjqqgFH6dkk=;
    b=qPrzHwkgyKhLOCrAPVYZWAw0plJhRR9DdfdqdJtFnaAR3NMr0QVVIimiER/LFBZU3s
    z9xtfsheRIAaYtyk0VCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2OoFf
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:37 +0100
Subject: [PATCH can-next v7 21/24] can: isotp: rename checkpad functions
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-21-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=4184;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=+PFTsgM9Fs6KyxGSEkTv1Mz6Nw7s/3zOH1h5MjtYeKg=;
 b=nsX65rWUHxjiu4/VrlXa4bLT/p/oVWeTibYAjS0iqH4U43/pstkszeFKQWR8xL6P0FXzk37gF
 LfEsCaV3HVXAkpDNigilJdDIjnQI7nt3LNLqL+ZhLB950QKk9vIZO1L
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
index cef74707d78e..757705ea4025 100644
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

