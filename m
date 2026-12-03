Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298968;
	b=pXuhTeRTUCv8iatlnxq3FZjqZs8dh+sXc8t4VMDpJk3hxICtyoNLOA/ZMzbgm2WU3d8J
	 S8TiDcIPnU02Oi01Tz+9pwQXy7vGXWXACSS7arqRkqjlf1b9Bi1Aa1SSZQJYBwLzv4fM/
	 oznNTWrM7MBU3LCVQGajyuQ4adG4XalKZzzZHRe7vmfiTjmOHHCv21jzFUEIq2ZnK9ivY
	 CQkjeCmEBOtqYVXJEuYzwoN7mchvr45FjLaaH7ozsBZdUkqQbuAos1feZ7R8iECtWO9u5
	 M3L2n4QbtRf/bZjR2kRDzS8s7ZmpqRHSvfuEpwm+vJ1N/UDD3l1YXiTcgQy6E4zzjPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298968;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=L9PMED0gpVzeNybIPbQeGTaEzBziddiN7d2M73W4Bxw=;
	b=2KaF9ismWXXq1rfL3zYLW/WIL1YTu+CjV+OjVjDpciZ0qTy8F+zucioKz21cRpeqIco5
	 PXOTDUs8OgnhTt0824bw17HX4UK3+32a7/RXv/uCtnOoeVIvM7KjzBpeLYoG/RzIMSdrM
	 pRhVLkGwdHfzG7AIfVU7JtLFG5BJC/6bkwbErGIl+hXOUkfpfUqedvapFyY9mIKVw2njP
	 8Gf+v/8p96NT/ndtbcoioqrO142VtypcO4aNaa25Yy50vrVt1zZyns3sdOhIYG0djXrWF
	 qVBh0uDRahs/XkcMXaW4Kg7K+DuFI1C+BuKq+EX2M0GQTAXdPTiNAO25BtSiMGEzYrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=eYyVWf5I;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="pXVj0Rk/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0673606A33E
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0673606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=eYyVWf5I;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=pXVj0Rk/
ARC-Seal: i=1; a=rsa-sha256; t=1796298959; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=KjQeBFji0Rh+Gz0BhKyoYx56XcY0QmreIOPa2+6gVrIpNxtHKH6lPDOySvkDxNx3XN
    COLz71shFweoeVtfqMST6ciNzFoM9X+dYjMx2pYC0cJNDVlu1UvMndAYZWMPp+38Lki0
    qGSuQ2OOIWlonqyAX5tf+s6Qro/YNSPYclxf/7zWNsS42ENOG24phC2ckEyVHg3jEWsR
    eD8Fe2Y9aiseJ0WdgVoug12nOtklsyRMNQ3yieQObuWl1NuqUUkFJMDfPetitdYmOrmt
    RH3lgGQLrTpSQHK1p3njxfgTC5QfYInBzP3OmEbA/EUwpYgk5yqKoCz/9TF6/AhrPp1Q
    B7PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=L9PMED0gpVzeNybIPbQeGTaEzBziddiN7d2M73W4Bxw=;
    b=fhGg20LDcr++FYgW6hlJwq9eG4NOkin8N4MwIjy8RRKdmYiSCq2hat1SLlbDUKZPsQ
    qra7byh6nRGtEPpspzDXTqr2gISRPwnaEiP73UkAeoVkJSWYJQLz8bNMPB/chHLu3XB0
    TRaEgeXHjnaXggKPqRB1x9en1V+J8k9bOxVM5389DYjBmCSSXy4BXIP+Dt0t+qykP1KV
    7ut7fc4tXqGq27tSV8yshK1pG+33juk1YkbXatgBDMB70KphWkMvZr1QAmC/Pn0QhQE7
    BoZwGyrTxNlsOYyb41NSHyx8AdcJiYApYAdJ6e+VAGu+/PR3JFhK0N1dIEbesCK4DKtC
    qRuQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=L9PMED0gpVzeNybIPbQeGTaEzBziddiN7d2M73W4Bxw=;
    b=eYyVWf5Ib9lHGgtAYcdGkObPhApp8AgQ/Pje4gqIchNpGWa7a6buqHqiHtIBo305bb
    jnaHoKQHqx+JFVjQievJg+BUtviagvZXu/Zlh2jmosYfdA9YZqhkKIM6xMQWrYmAe0Ra
    j9Zu4JN2G3yau8OQfQYCnwhKz0+dZAsTpuVqoWLbuqO0m2OTXrkbRBKjtwtmhcueYve7
    p9rv3nUuenfEfsPhZc90hSwsjQN9jq3aqNLe5WlRtsNCzj2qXCaTxaB3sbbcoU18bve1
    Db83OJqC2kAxtJhgZkKJszRoW2LJpTx82NqREnr3dQacWoimJrxtQpkk7n0EEeh3EI2L
    R4xw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=L9PMED0gpVzeNybIPbQeGTaEzBziddiN7d2M73W4Bxw=;
    b=pXVj0Rk/yZhbZeE5L/M6G955+8m0xis6oj6sl3p+RB2ERJDe+nk/owHBBTf1Sh9ll1
    kotCpf6bx9WGaivpMRAg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtxSR3
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:04 +0100
Subject: [PATCH can-next v5 14/24] can: isotp: drop FF frames with invalid
 length extension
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-14-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=1540;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=tPjVnnuU71eMXur4pxOieqXP6o2xTRXWr1xvFIIf03Y=;
 b=lKlEd5WwJSL9nEQpXtxpNaCYfaLWU8iZBogfIKQESy6qGXuZAZECKAcELTDetTsN+KYrIESqx
 zqnyvVM8cRvA78uRy1FZPB2rcmdpz4CXb6p+zXtu/lFb7ZED8ocnx4Q
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The FF data length usually consists of 12 bits for values up to 4095 byte.
ISO 15765-2:2016 introduced an escape sequence where the 32 bit length
information is retrieved from the following 4 byte when the FF data length
is set to the reserved value 0.

This escape sequence is only allowed for FF data length values greater than
4095 and therefore PDUs with length values that would also fit into the 12
bit value representation shall be ignored according to ISO 15765-2:2016.

So far these FFs were accepted and answered with a FC. Drop them without
sending a FC. Like any other received FF, such a FF terminates an ongoing
reception. As only FFs from a non-compliant sender are affected, there is
no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 7237d7875ad4..e189081a677d 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -620,10 +620,14 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		so->rx.len = cf->data[ae + 2] << 24;
 		so->rx.len += cf->data[ae + 3] << 16;
 		so->rx.len += cf->data[ae + 4] << 8;
 		so->rx.len += cf->data[ae + 5];
 		ff_pci_sz = FF_PCI_SZ32;
+
+		/* unneeded escape sequence => ignore PDU according to spec */
+		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
+			return 1;
 	}
 
 	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
 	off = (so->rx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
 

-- 
2.53.0

