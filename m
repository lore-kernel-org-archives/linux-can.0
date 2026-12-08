Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762104;
	b=LiXInBLsfAvP1m20ws30uoFMxROocwLtLK6Lwb553He4Zxrvdyf9hMxMm4WiGVjV9p0H
	 5CCGBzSLsHuaLvsyUzFCa2kHHq5pH2XWMUyaJErBlpZkNWetHRP2av2KdtcIkUBros2P1
	 ILI+vR3XFV5FPMXq7N1RYQj/hXnrdULugSSYgWpYDzNdHMvE0hdq0YZAeciQEQx58wloW
	 +nfxmSzQu3J9utOt/16HLBZK8UD6lKjVNwYTgH55GPbOvOzg0lw7bk+DtZ5bqbZ3sQq+1
	 0EhMzQ1c1MWgyeeSkP8JTH0PvhxpXBzf1lvK2jij8LlMiJ9q2SxdIn3SSGmOmItbYgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762104;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C9Eg239EB6z8t6FdpiystC1EkWCeQqUIr58jykF0B4w=;
	b=a6sPECxB9dcqF2UbJN2eNwSSFTqpMuoTfgTk+3JHurAkX3d/5ddazDoHrm2q2dAxrFRk
	 W3RJij25v2YrkrRQAw3hLD/uWrUl0k1/gdWES6VnHQoj4pKk3bt4zpSSMfgxVso9ZqvYV
	 XhBT8GI1vNKPRp7Sry49vVDq9/oh7S5XO17BW5qgT1VuliW2+N7YfD9YCvgZfvVEGO9w3
	 b8UvS4zanXvgi1ntqK+3Mb+wCX9b+7WbEdYOPHSQe5Yyc1s3Klv25PnRPLEY0f5MroXdW
	 HklBuzmS/72Z1wQ+HgPzlR1FzJC6R071MBXavj6atBj1CP76wS2MiCh3GjHubJeEqXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RgwjwDFn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29415606A330;
	Tue,  8 Dec 2026 20:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29415606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RgwjwDFn
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3B767200F45;
	Tue, 08 Dec 2026 21:34:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762098;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C9Eg239EB6z8t6FdpiystC1EkWCeQqUIr58jykF0B4w=;
	b=RgwjwDFn9j+fXNbDLf5eFpAAs0rkhmcDAyRt2fOEtUv7C7kiBmcInx36R5vWeq5D6sNRJp
	3UFP1fWhxD0I2x0RdZPe4u7F2u2XuHtUzqGjyunvPhYbKGI+owHOd3ddOsXCCnKiiWPr8f
	C8E/luJZvs35ChEmBxjp0BgesbF9GxPXANrI9ZbhAaOKecBhnXDxzNWYkMOsknAzg5qMvO
	LWTz83joEQ1Y6bRzsySCGcy0ynV9FgXXtNYcckbKKb8FW0ivo7e7d2S73fQP8p5xZfn0t4
	b4/YlgnoJndRW2570eVCPu93tBTqNeGUqmSylmBq/oxtjFxvFROiXESSsV5stQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762098;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C9Eg239EB6z8t6FdpiystC1EkWCeQqUIr58jykF0B4w=;
	b=ew4MIVcxoLb7BGrRKmWM83C/KK5GN4Zfok87wjkkKuioT5qE5Qv1DnKjSfETYaPoQEcOC7
	3CuM2VEmdyQVds689ScgM3McGfJuULX2jcOrF/7SiCNNIq58l+/pp4fyw3zKhDcRHkrXsS
	OLwbRI6FZ6h52UAC8wENQps+0xiPFjGL+7hkxygRzYk72m4MezsfW5Wzae922RdSewrAz9
	5BJfUmRMsxm1Sv5oRW/GABS/PEZgFtqRcELLGXCgFUAyXhVDXXosihfCoMInPB6fzuaYGI
	OVVnblzbF5rWVnhBQulucqDf2mOFRocZSqePA9v1/fSZ/0dZ9Fje4d1uDN/TiA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762098; a=rsa-sha256;
	cv=none;
	b=WluZu9wcabJisUbcHKgp39r3Dt0fiSS/7rtMo+xiB3qYPpLQ2VcqDDBkj130PEIPCPElp6
	7Z2ughHkhCOBvNfFbF9wSbc3E/FnBjtDfAQ8Z3pKM9kGg/jDNeNQ7exo8YXmiIeRZqfzNR
	pFmvlBP7nK0nfyfzlI/B5oSu/AYP/NfD6qT6jKN9OuOHLIfJwzbdcVZ8Gi2IiT1wr/BoQq
	rkLX6ZxQVYl8uFWa0pa/aBHhRpLTqyn/p62ejUuLpKH/UyVUd0dFx8t6FPfUGBfOX/sX/X
	yoHKQcmGGbXgLd9Ao651DwUHyyKRmNEwofh8Cj6k8tzvVLCpnDilTREwzTEV/A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 26/33] can: isotp: drop inline keyword, let the compiler decide
Date: Tue,  8 Dec 2026 21:30:33 +0100
Message-ID: <20261208203310.3507667-27-mkl@pengutronix.de>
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

Modern kernel style avoids forcing inlining via the inline keyword on
static functions - the compiler heuristics decide better on their own.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-17-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 66331b65819a..e39793a7b853 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -249,7 +249,7 @@ static bool isotp_tx_gen_done(struct isotp_sock *so, u32 gen)
 	       READ_ONCE(so->tx_gen) != gen;
 }
 
-static inline struct isotp_sock *isotp_sk(const struct sock *sk)
+static struct isotp_sock *isotp_sk(const struct sock *sk)
 {
 	return (struct isotp_sock *)sk;
 }
-- 
2.53.0

