Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895143;
	b=DYzRMUZzRCzHhUKkNkIL6W10UUZhwtflceA5CAp32EHKOban7x0DWF4uXSlpAkJGI/rF
	 8NEDDYNX/FDOi9kxXnFk0M2PWTAlXLMnTXOdKN8cFh1yMca2hDbOnyoJeD4dXDqjHfnrP
	 k/RjjPiK6Gm5qg9Qlx96K+IvF5LfjB//LB9N3SGK7rL9ErjfsoTi2tlSRUNrEphWUuGGp
	 8MVXXiXCQR/IIKaRs1txKcxble501UJcc7AFu4xKna68aUYsZ8Ek1Pdx4eyx8ytHugjZF
	 LQdqckCM4FjLqckk4uk8MBoCV/DIfSpVB3A6DgJ+rb9BV4bDCh4TLknAytj1Z9sbQ0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895143;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JTuh2ge9T7CWA2K8aR6vNIe39yfcJAnrTT0UwKeVOr4=;
	b=1HZQu+OaxCSmq/MuzaU9W18fibF7EJPw8AnxluLEvC5VQ1mlNp+/EC0Cc5SXhe5zRofD
	 ECmfQQDxCejEyzvqebM0U/yKp1XYqKmRSv8Qa7LiVpyrBT/OsUoZwfbwpks/RzE5fEUF3
	 Ig441Q2ronPqYu8PG444wcGafk7dv5Rf4Tod3K1f8H+lzvaREHVmk35+SD7jGJFeGpguv
	 zTXCe4B6epaIGbVwN1FgSDZZv6RUmrXSHOn2N2xmwZeIKA3UGPfJ6/PYF9HgLhKPL7G3f
	 A69cV+Y+tQT425GejWhbcfwOZum10m8JGdUG6qrwx1/rqmbN72EYh3KvYMLGkStI6oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JYAIaEfr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E470960A3816;
	Thu, 10 Dec 2026 09:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E470960A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JYAIaEfr
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5C0E6205C92;
	Thu, 10 Dec 2026 10:32:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JTuh2ge9T7CWA2K8aR6vNIe39yfcJAnrTT0UwKeVOr4=;
	b=JYAIaEfrYE3LDFxHar8GeioJeWXw2s/tQqa0TzJfZgHe2Vcz1pGLSuIlVImljFKIFHtTrs
	AKCiZwOSm1tr/muUojPFaYLOJL9Wf4KuBDcPgk64t4Rc1ZG0Rjh2yfd9DNfH4dcTRf5S1m
	sn1Cu/Ko8oZtbyzTjPY0LpKlMpajjXOMAb3TWXyAN+Ph1TsgVpj0VWU0sW46iZ8Ih9KmDu
	G180ab8rjL7Mj1/tuQwxG11dLczIjhZ4G1jivb/xae3bRJC7HOB05g9GVeGoyZqorUv9pp
	W+ERq/ZPseLQYsEN6pExaB7ax6vkofk99Of0zFUT1TMyj8FObMmP+Dloa7//YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JTuh2ge9T7CWA2K8aR6vNIe39yfcJAnrTT0UwKeVOr4=;
	b=Lh0XND7j6G5uyrifXOConYZ/Vd/zgpwKWfLvbpRgUrNDtj/feC3wjFUPiqqFjWGEAYLto7
	TfKf7LY+wxLXpZ6zDr5XzKmX+Zl3gQF2jialT2pkGPWoXLaFPXdKr1eJ7zOPuQ5aSNWs33
	AJt5ITGt9kv/mV13o+TapHfzVU8SeeRH8m1yvl/ts76CSG9POmjqPdW5ig40GeDhG5VDEj
	WSSdKW05uKtGV48E802TO37R3PevOPUZDz3jPd8I5Yt248jDGSCoGUuHmnOywGx7v0OR/8
	h7wyGscFFp3ocd6EMZ+HQ73IoaR3igy3FwlSvNxRRXtPrlegRqv//LS5fpqS1w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895139; a=rsa-sha256;
	cv=none;
	b=EEyXT2wE6SOrPzgoAosxXyzeJqgeQf0NTAFTaEqXJbi3xilWNtuJr+nbB2/8sQPIJrTvN+
	UBdoEyCpJo/U5QeiKWniMLxcdM4fAkwdn++Vf5K9rbrTpz8/7t/nbColNBbwBMsT7wanSh
	CrfLclsHnfwNerYkhM4LiYwz3N2sypyoZkvUVTAR79QKcpEw2LfI8gskAaw/g5zM9zx7GD
	6EC3pWZIMMPrW7HAC3vaDCDppj5Bf5Rjdr9edN5hXuPH4V1TaJiaWZwFKwyodjYNcRT2aj
	zv0uVmPetsnnA56aQbaLW1tRkQjyySHU7xhN3zrwWU5mK2feTcm6HS+6ouvdaw==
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
Date: Thu, 10 Dec 2026 10:28:01 +0100
Message-ID: <20261210093211.3771009-30-mkl@pengutronix.de>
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

