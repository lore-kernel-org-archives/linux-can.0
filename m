Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762117;
	b=O3ziIYrjH4uRgPB29eis7M3jjh3iKi9YXpNVU+/hWhcFcRcFn2gw6Ox1yqrZiRCSEfoP
	 hPFfJHpXFH0HIzJIL/F20ZIrTxbr1jh6Zd47dcSzrehvyZTSeJhi3YUsAiLqOcyFXByTH
	 RBXVgJ4oL6JguvvXv62CeaTN5znJn7m678k+1pSrmN3OibSUPyXiF+NoPGxavZRcMB+Yu
	 dnrW/uFrAhCAgaRdKVT71qOlaJQNf3sxUo6hyYhmkPksDnm4ct5lRJgSfEZXB0DE66V6z
	 qlS1iIP0E6TRrgw8Cpx67mbopNlSnwDFsAxlt6NT9H2TL94iNjwV4EsRhJS1y4SunQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762117;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JTuh2ge9T7CWA2K8aR6vNIe39yfcJAnrTT0UwKeVOr4=;
	b=ywq+yzMmdZibnHjtz8LD/n+nfzuzge/4dC3UDO1Goaor7W94ZaRBJUtvM1RI5agsKdV1
	 VxPTvolK5qjWJOuY1wl4q6n/FJ5GdfqjBIVG9OmW55e9+RujumY0qQj2LDjiIDAJswNbq
	 e534cgZ7SCB3RFXdSl7msL0kFXV/MMt7NtDtQhrvUuPMytXQRIQO/3mm6VMQJhaIeXVFr
	 gx0r4KW+40Aeo1nt5xkuKmsbWjQAlxbh32sEFh05Wt0hWRJ3rqqWUycgRkvU9KK1IBS6H
	 k4GZ2cOAdu493ZCB359HgrqhaBjVH9Cyr9PDgSfzfKKkbjRB4Usz8qzLOMW7w9wI4jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MbUo6nej;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADB7606A31D;
	Tue,  8 Dec 2026 20:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MbUo6nej
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3C4F620284F;
	Tue, 08 Dec 2026 21:35:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762111;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JTuh2ge9T7CWA2K8aR6vNIe39yfcJAnrTT0UwKeVOr4=;
	b=MbUo6nejf01ZKwW7xk6UFgvwYfuJOhMgpvofD3AF+illboVX1EZb+/Z5NklN3FwPf4vscD
	I6sxRNfYE2+8TwjQsYAPzFRfcRPW/jbzeNt66sMZv2k34NT7UKNxGi0F5BAyR4JMv7N43o
	yFTf4cvnagGt+sd3Rnlh+YskcOVTH0RprP8jTHoiN+2WjpNgJ+/AJLX3duWbEkHuYSpesb
	wJwo/bHgBAuUvfTLK0UEIxBp3cp8jE2167cYRELL/W5UUjNQNNLiMkRuFvcM370zf70VSX
	xTJClEwAS72v8pYw0cxXXkLRHw95xP+YAgpIcGwbZflSOD+S3qTxc7Qo+sbiAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762111;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JTuh2ge9T7CWA2K8aR6vNIe39yfcJAnrTT0UwKeVOr4=;
	b=HXE5a4NPwK+AxEexlDW7omn12vNxB6Iy/cbVArTTTl+TXXRMxs1thy6KFjRygcuRynZV4M
	5FIMF4azqwo4Bp/0iNm1e/gxlgSVj2/FWyCfDdAch0RhNZ925zSpOiM9J+oluJQFreC50N
	wlEMT+JXnRipi2phDs8b79wnrD3oCKV7FFcIAZIk/4SE6R3ydQUdMoo0c2LnLIhJfopDWg
	MhR4HSz91YQxF8E+kq0IZkExiLA/uypTruCUF6nDgaUFRWDnvZPglSLMxkLztq7iQ2Kut2
	O8re6VDxUHEzge/ZYp0oVfcbIv4ZurnqvqiBr1TiaxXwFWN22aq2FjM7nv+Usw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762111; a=rsa-sha256;
	cv=none;
	b=E9LAIvdtJfnGlAtKtMKmrHarLC5Xhrulb5X+4rW5wxOXTw6SVzocEMlqv3QZhjuYWXv1Jj
	Cx+WcXN9DVMo+9haYReQ6nAagav1rF8N73UKOIIT4RdAhRm/hxGeMUIHpjTgcW6m5yp0cs
	pLGiVu9jt7pNNaFvDtGZ2ha4wXjnwO2V+ZGjWHhOQHqFpbFs+UXGNiJpOsNorJDwmCufHc
	TZSh36OItR69kj1EYxnNUjJreN6nDrfx4jbn9boJdv+AZnC2cDbZKZNh15SnZXKZ/sOdiP
	/MWmnXgQK00G5IhqFcHHOmmVRhAJrsCfxLXFC3AacTfCIwEIGNoDglq7Rqkp6g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 29/33] can: isotp: rename variable for the required content length
Date: Tue,  8 Dec 2026 21:30:36 +0100
Message-ID: <20261208203310.3507667-30-mkl@pengutronix.de>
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

Rename the meaningless 'num' variable to 'reqlen' to simplify the review
for the CAN XL integration.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-20-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index e2badaffb6ce..b6b4e1cf0339 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -888,13 +888,13 @@ static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
 {
 	int pcilen = N_PCI_SZ + ae + off;
 	int space = so->tx.ll_dl - pcilen;
-	int num = min_t(int, so->tx.len - so->tx.idx, space);
+	int reqlen = min_t(int, so->tx.len - so->tx.idx, space);
 	int i;
 
 	cf->can_id = so->txid;
-	cf->len = num + pcilen;
+	cf->len = reqlen + pcilen;
 
-	if (num < space) {
+	if (reqlen < space) {
 		if (so->opt.flags & CAN_ISOTP_TX_PADDING) {
 			/* user requested padding */
 			cf->len = padlen(cf->len);
@@ -907,7 +907,7 @@ static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
 		}
 	}
 
-	for (i = 0; i < num; i++)
+	for (i = 0; i < reqlen; i++)
 		cf->data[pcilen + i] = so->tx.buf[so->tx.idx++];
 
 	if (ae)
-- 
2.53.0

