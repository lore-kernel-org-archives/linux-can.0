Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895143;
	b=WzJlwduJbNxXFbulCp3ePAC41Vmts1sGPAbANZD2rFTfYtcr8OB/pEkjNSTCKBaOonM0
	 pI9aC7JyzqvYobsdmhLecWNImaSlSJWYpeTOASGFVQPBzHJfj4UDVoWX0SI98isyylaQq
	 ZIc/gm4j7171ueR4bdF8ADw1n2HBbjpCzyq6tEEaTUcKHkA9PDi8odPtpafdSYdz7w9x3
	 qRieG3AF3rae2V8jNaNY2BJWIKIE4xhq2wIWjLSjWDZKFFIBJFUHpW4lNFW2KD6LIuUjP
	 HH5EJDz88+L4xC7cEY0cdbJxfwW9q0SuTS7oynlVeveY5CWU6lroNtE1s36HUM48dPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895143;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aVtIb64W69FttAHAHasE99ZwB9kF3j1DyDX3WFEgS58=;
	b=UqCnyCb8joNZLY+187VMO/hQgmTxxmdl+F2DKAVNHT+ybNtrZl+JDSfQv5VLY+nfqP4o
	 65mmGkNUeqc7991Zxkj1FKgdw8pLGTArPCLAwiwhyRM8AWlunHFv1NysoeIjjxr8QE4Ud
	 JU9Yaf7tnXuw/mvqs8m0Vf0et2QD/anvayygv3MSl8thYDaNG7u9kiQZyVXDqmGNvM6wK
	 gerLJqWDycigiYM7GLJoAIf9opiB2u5IAm8bbSppk8QG8ICxBGmkeFOsYi4fACo2kcAlu
	 KXfNLsijpbu/5EJlclgSBBu2l8eSj1nv8O9IndctvU36RdJ48Mlcn9DPRF2VV1jYo0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=e0onflv0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E442160A3815;
	Thu, 10 Dec 2026 09:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E442160A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=e0onflv0
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8CAB1205C98;
	Thu, 10 Dec 2026 10:32:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aVtIb64W69FttAHAHasE99ZwB9kF3j1DyDX3WFEgS58=;
	b=e0onflv02zUcJ74Kqj9YOhL3eM6BAllfQW1Z/jg1AxKXQFUtf89JftP5b6N3K2hpJn1eEV
	GJOBUvXW1ELL514iqu8E8uRo6OdxRCHsftbbgSPTo2cdDrxiFKvLLKVWXJJ6GvU2P2Es36
	QRYkjDDRd9Nacn2ScnKT4Tdh8YF9FsJiqeKXeUvi7+xC6QL1yIJCmbGgLcZbIShFuHIcWP
	XBCXTnGDqvY8tsCNmPPY7K+eOn/ifgfqEalDtspIMNxL+O2G4wun66mGAGTS909+bLdARB
	0aLvdKojXFbg8AW06dl8k3Irnoq2Y+hflZtWGDp+2Z2onq2dlEvGRzkwNu36iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aVtIb64W69FttAHAHasE99ZwB9kF3j1DyDX3WFEgS58=;
	b=BkDAvybqTfhRdtAOo1t603JCMulcskeIEmCzrnfnyrBF0nDvpQviHtoQ9AcwdWPNS25x7t
	ckeKJLAeF0GKezjWeFRl0g1lbyapM+8+YDZit0GdfFrYT1D18JiGAWqvu07AHAREfSWLVJ
	Q8dQGt24x1r+HkTxI1cqXrRtMyJR1hD2z+wI05JKWJbntnxKtuyiLyNyMqHiwTpis86bhR
	H9WCR8JS+Ed1PgsJUTCrZvoPRFDTZZu0TzNPVLvMBwoBcWPuHktpfyncFqjwQHZv4mwPvi
	jKs/s/M5EnmkIMMHJJ51F9ibXoUhp39fxMfbNNAHD5BptjFWGHoxS9TaH1SVzQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895139; a=rsa-sha256;
	cv=none;
	b=RNeuFSmjD2QejL4butJjZeCWGPZlYUhw4MHSdklVurardzFjZjY/Ir8BzgqNMcA6G0j1BP
	W01B/FsXy3FN8rXCmRpg0yq8jOcX+ZiF8Wv3QL/b5lcjN/ab1wjHk20sW4y4Fo9ky2JyhE
	OfZNhFXO5hNz4j0UpRDC2dw/MJhu3/ePe+i5WMsvhwasHl1eDwfmGRuj3dSWgJsl54Tt2U
	Q72UsDum17eYHnb2EfYHDCmf4SznzHv+TG7d9vAdKStIt97WRv5CneLD9KyeXDe8SxeiAe
	miHnJ6aHWWnvbYxkFukXoin9+IcsRhUAyOq8xirF/jNUsRQJKQQrzJVAeyT3yA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 30/33] can: isotp: rename checkpad functions returning bool values
Date: Thu, 10 Dec 2026 10:28:02 +0100
Message-ID: <20261210093211.3771009-31-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Oliver Hartkopp <socketcan@hartkopp.net>

The checkpad functions return true when failing. Rename the functions
to reflect their functionality together with a conversion to bool
return values.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-21-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index b6b4e1cf0339..d9b9aaf78b01 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -404,8 +404,8 @@ static u8 padlen(u8 datalen)
 	return plen[datalen];
 }
 
-/* check for length optimization and return 1/true when the check fails */
-static int check_optimized(struct canfd_frame *cf, int start_index)
+/* check for length optimization and return true when the check fails */
+static bool chk_optimized_fail(struct canfd_frame *cf, int start_index)
 {
 	/* for CAN_DL <= 8 the start_index is equal to the CAN_DL as the
 	 * padding would start at this point. E.g. if the padding would
@@ -424,33 +424,34 @@ static int check_optimized(struct canfd_frame *cf, int start_index)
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
@@ -485,7 +486,7 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 
 	if ((cf->len < ae + FC_CONTENT_SZ) ||
 	    ((so->opt.flags & ISOTP_CHECK_PADDING) &&
-	     check_pad(so, cf, ae + FC_CONTENT_SZ, so->opt.rxpad_content))) {
+	     chk_pad_fail(so, cf, ae + FC_CONTENT_SZ, so->opt.rxpad_content))) {
 		/* malformed PDU - report 'not a data message' */
 		sk->sk_err = EBADMSG;
 		if (!sock_flag(sk, SOCK_DEAD))
@@ -575,7 +576,7 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
 		return 1;
 
 	if ((so->opt.flags & ISOTP_CHECK_PADDING) &&
-	    check_pad(so, cf, pcilen + len, so->opt.rxpad_content)) {
+	    chk_pad_fail(so, cf, pcilen + len, so->opt.rxpad_content)) {
 		/* malformed PDU - report 'not a data message' */
 		sk->sk_err = EBADMSG;
 		if (!sock_flag(sk, SOCK_DEAD))
@@ -748,7 +749,7 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 		WRITE_ONCE(so->rx.state, ISOTP_IDLE);
 
 		if ((so->opt.flags & ISOTP_CHECK_PADDING) &&
-		    check_pad(so, cf, i + 1, so->opt.rxpad_content)) {
+		    chk_pad_fail(so, cf, i + 1, so->opt.rxpad_content)) {
 			/* malformed PDU - report 'not a data message' */
 			sk->sk_err = EBADMSG;
 			if (!sock_flag(sk, SOCK_DEAD))
-- 
2.53.0

