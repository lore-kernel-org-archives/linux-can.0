Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895142;
	b=uZ2kvJLf6YJ9Monl9wU99zelxmbA0++TD3FO/zcg57eWZXrm0AiyQ7NoJ11x6ludCGBi
	 nRyNGqCIfT4+hYR3vQNUQheF5PETQJOqzbsCr43twTcUZIIMgCyUHcWQGqBTCzHfzUl59
	 LNCFgD8TK/ktjj6d+HVLwWh8Z5K2Aj+5L7gQJGQooQ2FeOS84o993lS2U+IHGhw+TwzY0
	 t9trrVFOkVlQCaiGIdjAHGB/Ge8D6iwNRp6xLe7ed6Nje0YuS50bXYsvDQ3wYePEgu82j
	 qktUmbxAiB9sx0ZlWivPvme8Kv+4KeAALctAyjIOZ+lDMElcZIO4UEsGSsrSCy55oXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895142;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s3Xxtw4E20dOMTotbbXnn0ibbgz1PVhfdJC8PnN9K60=;
	b=u6fFiYYYTkYCDYveoYRvGzy/NRLKr2D41MYYjUe9TP0yPQO+I2ezm9d/Y8G2G6zi/gMr
	 EZa4e9XaIwNtC0PpPOxzje4tMquFq6zRG+lRTgb+4uJYueW+gHHwJjVXTFtouNDCltrWN
	 4zcFprk4GPWmQ5tFy/2cvgylHPUYxzQVHQ5pXGg6m+Ac7rUX8p8JGvfV6rzaRK5/PA2Bz
	 WYajp0qUT9vaqNsu0ANl9gXdUPAi5hUVOU1mnZIKLpZrNxzhH3kkABDkZKTBCtzwOeMNQ
	 luAXo3JA5iY38ZS+5hYF5u+o76TU1Wdb9n6mzV8MLmjIi/XGHK0HsC8mSyePk/QCZUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ui9kec3z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721D360A2607;
	Thu, 10 Dec 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721D360A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ui9kec3z
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F35F8205C61;
	Thu, 10 Dec 2026 10:32:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=s3Xxtw4E20dOMTotbbXnn0ibbgz1PVhfdJC8PnN9K60=;
	b=Ui9kec3zfpB3bv9uqjCreaKLct1kI0bDqYcQrkUn7lrhepyK/FTx90TWd6tjKQwQDzT6kF
	DYw6D8iaC6vGm+CsWyBRU65GN6dZzNtlhJvZWrpmr2y7QFJqYqJDjyQ70kuDQKmxdTf8Yb
	wJH48YhMKePVfezrHj6n3cIJ6YYl+fAfquws2gNhCCqfmc+naHpExwZzsX+SvewtX3tHSH
	ruGkM+KXNH/dpz7W9tX92VPu4ANb3E3VmibxEKs+mJLfXuHrM3wLTKePYb+wb2FhoxQEMR
	asdh5F1na8pkkPNnag2mLlvgpwk1yADjjE1PPxZWM2DOIzg3nvvBqyI0k1tYwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=s3Xxtw4E20dOMTotbbXnn0ibbgz1PVhfdJC8PnN9K60=;
	b=YfVgQ3eYyJbz+nHxTRhLyuqljeJDTq0RGcPn1AD1Zf3Dp4mbenDMK/JHwOyZNlT8LjAeQb
	QGGOpTRBB9Qsi9opkFL1g47CuZXVNPF8uP2WPrj3xFnawaybFPcP5ORFMWluwGaMjuWEuF
	Q6ZErfh+A9pVNSZsZQs7seg1oioLmRva2NMZnQMGS7y4fIq8Yf6cZ8O+hmPRLg+1H3c+Y4
	r931Wo240LDt1qCdniap3VBPZ2XAyeME3geTgnwh1uLFmrLoo1nCXH7om/htP+VTaTimJe
	s3ff+/nYPh11Ni60hK3yQ7TXPXNIofvED9vj8UNmOp3dZYGVnydsu/ud8GahYA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895138; a=rsa-sha256;
	cv=none;
	b=OdUCmclFMEJiyBEmdZKlSWmx9G2DswaF2ZMbTiEL0Wx89yuf4ep3Pq9Hau+1oWWVeQk5Ii
	5qvMVJ3qAfBUFdhtk0NiFPr2Z3O+nYZAizLQc8TovfV26LaNBdndD5tm0tpAh9vaibKoEh
	PheBtUQysHHY+iWPjVA+6nFb5cvF1fSPH+DWyUjsyuzIrO2+IYUEPTxXp7E+dZgO7bsWCf
	kusXEFG0/AONcDsOqS+njKk1eD91l81cnKDMJJmyrMk/ap3ab8snYuAyx3zV6IFnEGEzAR
	O3dUwkCq/SXPG0daw+wI91PyKI+4nqWKt9amdPCSASsE0NWY48V+9G+GR/aXrg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 22/33] can: isotp: drop frames without N_PCI
Date: Thu, 10 Dec 2026 10:27:54 +0100
Message-ID: <20261210093211.3771009-23-mkl@pengutronix.de>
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

isotp_rcv() reads the address extension and the N_PCI without checking
the CAN frame data length. So frames with CAN_DL < ae + N_PCI_SZ are
processed with the data bytes beyond CAN_DL, e.g. as SF, CF or FC.

Drop these frames as N_PDUs without N_PCI do not comply with
ISO 15765-2. The content of the N_PCI is checked afterwards when the
specific N_PDU type is processed.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-13-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index fffd33935f83..e662d4972d65 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -797,6 +797,10 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
 
 	cf = (struct canfd_frame *)skb->data;
 
+	/* frames without N_PCI (and AE) are no N_PDUs */
+	if (cf->len < ae + N_PCI_SZ)
+		return;
+
 	/* if enabled: check reception of my configured extended address */
 	if (ae && cf->data[0] != so->opt.rx_ext_address)
 		return;
-- 
2.53.0

