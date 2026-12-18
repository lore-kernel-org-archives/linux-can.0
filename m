Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589246;
	b=cLI5PMLufzZ24kWINSleUtdAtnajTXT+vb3lpisRkpW3fthH800UNjUl30G15HhsTXG7
	 ZWhx2vVviQf4Swj3lV8ImQijRGw5txb8jGuntjZwecftNj7jSMZRufGinxQTgA5jHefuo
	 gceSHhKxtf19nOpean4meMSygTVWAp/7kYdAozqnUIJNu3vB8FzAZv3i+r03o909NpB0m
	 StOrxBkWy31bf3dKDcbExnpCNh9v710WYURQdiWlMObHr8Pem35KYoAxqIVFxbqtJKCZV
	 5A5qQpTgen6Fgr+Scfc4XDaumL8RX/8w/g3levjweOrBuZa1YgbbhRRSLm/yJEBLUjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589246;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AaYLbWWu4OnRwXJxRvX88BnSYiPOtBD4GxpFnkZymk8=;
	b=oqPtTcZn//AEyUyef7B/YusICCAarNV820QpdnOphe22uQMWAi9fSx+l69fBnNaMTxH9
	 h5XTu9rDIAeBrnxWQf4Z3A5zR9vMUuZI7YbIat1TIjSAp7eguH6MIScNl01Q3iyq/ipAz
	 ZweDj5l1V47zTdQeqt50/G1SKCEdfkMkGTeL2FITPYVjmTWaOtcfsH2/njdUX2vS0sXP+
	 1u8WDIaMWKr+WtWN/1pPASdIBhOnCzSLJgeLJ65+EFGIsUgBJ93llOjUc7AGs90xYnj3s
	 dUVgvwNbNCGEPXC1jCcFpOGie65bS9gE2mdAyUTFmVBdbeDkUdONbabu78uArxxRHQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MVicwmr2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB1A606A681;
	Fri, 18 Dec 2026 10:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB1A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MVicwmr2
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9BF90205BD4;
	Fri, 18 Dec 2026 11:20:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AaYLbWWu4OnRwXJxRvX88BnSYiPOtBD4GxpFnkZymk8=;
	b=MVicwmr2cU2R2uoqQZ+H2bUI8C2Nznd9wa8FPvzCfjMYMxVlxdiFWpqerhhvIe+hr3aY8K
	7SfSazfYJ0YXVCWK37AL8A8ou8i1P6wiQquCsxYcK/ZhI1nxnXzFSqY1M8o+nnWsNhzjax
	Q5RIc9vrbZikmvGxIT++q92DVY8R2nD4wVRyM4QCrreBJc2g8xB5HzEPn/QDEu+CQE2rEN
	TaB9Wi0wUjmSraX7jG0Ye61ES0qJ+NI7U3WW3UbyrgnGPtcYjk8eByPu88YbvF0nJuZ0Ks
	kbNXrgvEeiVXBagM+Oa81DpgrCsj4Ox33ucWXUrKSQkoDhqAyPNQj7EBSI0FLQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589240; a=rsa-sha256;
	cv=none;
	b=OUlz4ancGUQlz1G2gr5Q9m20G5RLOyHVnzEjc+wXtERe5kTbTpfpdRDnGV2m6QnH2UrkGE
	QoxS050+c2tnyuK7EBXatoaMC7VSD576vNS2T5mw9VAZ599+djpOqpop7IYyyeC279iJeD
	mRzY2Blx4IZSH4JKnCRLSdv8nIJia+5OJToyFXYFtz53tOQubXY8DIEZrZCa2u8NHjRbWD
	TC5J/kcyTsvoxKa1AAof7wJWzsAnbJDQ5LTZd6zawc/ox9FUWYYLFp+VikmZC+ABbnCIw7
	3VXeJHHbyNy7umz6ST4s00Gco7Ah58rC554bwAZt7RcCeV/V3Z88VpKac95Q9g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AaYLbWWu4OnRwXJxRvX88BnSYiPOtBD4GxpFnkZymk8=;
	b=FcuNesa6h/f16vaqDyPLiKu1jwmUqCxlUnFcu6GFhIoGpsq0+RmSxYje4RvDoM7GoB3SKV
	dXxVE2bVpkZ9NxQ8u8TSY04rhsaG1oCN7Rr5Axmy3Tbiz4B3Nt7i09I6GKjvQ1ca2J7AFV
	lTU/fNTiN1zViAabeJt+mQbCxyoeSh28FwBpgcz6EjPdEvrsxTy7ZGVnVZ5k6f1qfe7uch
	KXM9ZZVSvepIN6uAUWuuzvW11SkzmeBDiWOHk2JXJpMOhD/tDCkTzk7rpxNoEEE+hr3Kvw
	hQ9d1ItC0Ay0uvA9r4pGz43hWtFX17Pyx87kvR6hN0R/5YyymJYqbJ9Iu3G5cg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Liu Changjie <liucj1228@outlook.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 09/16] can: flexcan: document SpacemiT K1 hardware features
Date: Fri, 18 Dec 2026 11:02:21 +0100
Message-ID: <20261218102036.781628-10-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102036.781628-1-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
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

From: Liu Changjie <liucj1228@outlook.com>

Add K1 to the FlexCAN feature table. The K1 data sheet lists 128 message
buffer slots with an 8-byte payload. The current driver uses 64 mailboxes
in Classical CAN mode. Leave the IP revision and glitch filter fields
unknown.

Link: https://github.com/spacemit-com/docs-chip/blob/06f141f49e02003f18c607056233822a7b1665fc/en/key_stone/k1/k1_docs/k1_ds.md#can-fd-interface
Signed-off-by: Liu Changjie <liucj1228@outlook.com>
Link: https://patch.msgid.link/CH5PR19MB997156B61660E31688E1F05772AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com
[mkl: fix table indention]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/flexcan/flexcan.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/flexcan/flexcan.h b/drivers/net/can/flexcan/flexcan.h
index 16692a2502eb..36cf746f93b1 100644
--- a/drivers/net/can/flexcan/flexcan.h
+++ b/drivers/net/can/flexcan/flexcan.h
@@ -32,6 +32,7 @@
  *    VF610 FlexCAN3  ?               no       yes        no      yes       yes?          no     64
  *  LS1021A FlexCAN2  03.00.04.00     no       yes        no       no       yes           no     64
  *  LX2160A FlexCAN3  03.00.23.00     no       yes        no      yes       yes          yes     64
+ *    K1    ?         ?                ?       yes        no      yes       yes          yes    128
  *
  * Some SOCs do not have the RX_WARN & TX_WARN interrupt line connected.
  */
-- 
2.53.0

