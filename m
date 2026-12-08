Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762122;
	b=4WSnBzVLe4j+1shsDRzK/K4y2HQOoUmhfmXxKfAIjohltF/+kluzoQzQNZ45HBAxZU1q
	 dfJPwL0ROIOwIuJ1cWqTac3NM8cjduTWTiY5wq3q0ugPel+sHSyl0o9UVFVV/gqaO/CBs
	 Yo2dHlYz+J3KzhLvl96salTAzEUumOX7CRRinyNIEBE64goMvPe94+iXAqAyDQ1wkZdFM
	 920XgoxS3Oe9RuGGeU4HuceheMoGWHQtD7VaisMibzl8wJ+TnSABzwxVNXsXh5s2Sfb32
	 ebCndWpxnaYZTammlpqHjQoNrMxHgt9OO1EYvpyC8kqaqGXQT6j0X+7jOu18GzTKswg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762122;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aVtIb64W69FttAHAHasE99ZwB9kF3j1DyDX3WFEgS58=;
	b=5idyOOgCCcMqz6fhjVjkBII2mxQUTP2LPUTXW+V9yDyb5reIlJPvrKzYAyNWawRLU2A7
	 eDe4MSHYdTnk6ffl78nGiWii8DUQLBHrjYAeAq/8uWUOEijEHTJKVL70RlObmRkrTGk1j
	 u1kv+ZT3IFSR7LGV80RU1MQLeVNzUZ8Dbnv3zCOSQlrh/3sGqUxQ7dfODPa0CfTiS1xqZ
	 E5ID0Vg5h2krPiCIvgOGkGJu2rcvADwHeUVmkyqB9HwMLpL1iDVbp7ndqtkzTVHHb8pR1
	 pjZ0vcSOWjl2BmCPmMtDLkLKsqTH5wbuQXocInJNhne0RBCB96GmnndJVstvGuJ7PoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MXGcLc2i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A75606A330;
	Tue,  8 Dec 2026 20:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A75606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MXGcLc2i
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8B36E20249E;
	Tue, 08 Dec 2026 21:35:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aVtIb64W69FttAHAHasE99ZwB9kF3j1DyDX3WFEgS58=;
	b=MXGcLc2inaikKZijNMmOS5HvjzE/MdKmjDdjxG2axSplDcGARXb8rXPau2tf6Xt/YIdEF4
	p7GQTjR7tS/t7pxr5t1JW9KbUClqeuVwUFHY4C8tvAZpAUvmwWhgdPNm/2MbP9rycmzTlB
	vc7qrz0MSd8E/tp+peFA4KN+ckwYQ6cUfqBppFaXF+bO/U30PQTTVOKON8j0lsBy9uRfs2
	6y4jHEQ6QP5yvzbbbMnwQrynsPQVRXKXuuhIHk/ArfzCBYO5h333nJSxermbv/0sBE0bI4
	9h26KXHGUR9ME3nPIuMgC6u+uUHf8ktFb/XxtoqHwDxK8tq6kRSkbxiqtTGOUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aVtIb64W69FttAHAHasE99ZwB9kF3j1DyDX3WFEgS58=;
	b=MaC6WYaKVWIJ7GXOZbraoWQ+M5oAgFKJtzdprH1WJqTjqmCawe2/0dqNFAhxbL29L9FF5Y
	B2VOshBRlgitMP1mlMqMMbyGTcunCIAQpVISzfUxm9ZJuepwpBIdGSQ5uFEa/Zq/SjbyyA
	IQ8WfsL5lYdmUbPud4D7EeFgoZuOeIi044YWH174buNprINzFjtLvOekoy3XkQeaF9kKoT
	QOXVk/Ex+SGt7W7k4u3wzRDsw3JvQ7SJQC6xHIb+L3nnHPCitWsG5S8ctLRjUtYkk78MiU
	aMcxBqvGPdr7RbEO/TRnKNSEURiBHjvkSJjVIxskVmjKIw6IbNr6A6+73XbxzQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762115; a=rsa-sha256;
	cv=none;
	b=crgFABFHvvSrwiItrz6gOKFYZx8Ukp/tkzchNiUo4eWry61+NH5mPjtShSNv1lM5MNFtvr
	rXp2N1smLXgYPPomef0TKpriEPw2k7fssZpoSxZ2obmrQTsO10DZXJJ2hVZVepLKL90Rkg
	MAMWRchLLLe/8HI4eZzu3y7gHMQCX+fHpjN+eMd9rQzRYL3dkcGBCzf0YUaL+AtHv3XN+a
	DrOz4xqFjtHSJNuwUZHBQh/OEgmu4/zvt8tTKzGpDN/ZP8K/OXj/kh2mY3QGcnyhmEHinW
	Gq3l8WYCv048Y3lM+cUiBUF52sMxDWL9mZHrisaDqZ2h/Y+DEllczqI8oSakbg==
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
Date: Tue,  8 Dec 2026 21:30:37 +0100
Message-ID: <20261208203310.3507667-31-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

