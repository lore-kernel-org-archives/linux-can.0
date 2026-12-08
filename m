Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762130;
	b=P2rL7L9jsMIFdZzoMueQXtHPIzmlz3Fvt3/5tsP53GciMPXbZ37ytPTB/UAVC0FFyVq7
	 V2HIuJUUJ/Grkw1wq+roEojU8GmEHGan63yl3oxFMmGPQN4EuTeKtPU368PEmhq8f1lDS
	 Dowo9WXmd9dOtMVFwvnn4nf22eM42oXZ9+TYeQKzCPNiMOxny5lnWQaAVobORr2+FVymF
	 1SL7tQlI9CuqHvCtSaaz6CyJxieIVYwGShYaO4hV6wrHmHu8EP99IuqspWf5kbpzEALOx
	 1F+oXbU0g9c93r4FqjE5sLugdBAOAcETZscu/r1BD5p8PEJQp86RX3/3uBlc/WwhYEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762130;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cZZbo5CaNItJh/lPrEnU5ZUaRpwB2TEC/C+fwjYKECQ=;
	b=0c0UHJa3HjXg0b6+LeMTU20vbHJU/s1wsAGDxRUODGSGrl0Rv08Zin6qQ+7vqEGn8vWb
	 /HLPpQItm6tfkMci6cSvwMo6qRRvCH7+J7EsqIlhXLEzf8o4LqShJCrFUtz5jcv/YLrxi
	 UnUM0Ho8JWTNksMMoFmXfD7ZYhO5iqyzTdl+d3IXoFPWNIe1ZmK6X9TSZCS0T0qneTiqx
	 cHdaXAFhydQodCtrSG4QRFlrO0k3GpwV8xpEdtu8/XvyxQ/zUXdSZQxOvPT6OhcKH/KwP
	 VrCQWyyuKRDHG6sHBs+T6a2rFP4DTEbSS/R/lIJf8zQjcIH7K1CUwOlqn5pQz0MAQHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="S/IiwBpR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC241606A6A0;
	Tue,  8 Dec 2026 20:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC241606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=S/IiwBpR
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4953A205B11;
	Tue, 08 Dec 2026 21:35:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762124;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cZZbo5CaNItJh/lPrEnU5ZUaRpwB2TEC/C+fwjYKECQ=;
	b=S/IiwBpRmK+DJ/aPPaztZ1lFhUK2leT2i1d7e7Yg0V+72dyYP4Z48/mi+ibLC/PZAtLrU+
	UV5v91qfdA06kFOxEF5DcNzTQdpgC3aGZyuXyOG8/tU7ByPPRirY7pqVaf2ciBxFFM/y8M
	Htv3wCC6D0Ynfo7S8cvoY4S2+pZg2vYhJCg9JyFUG0fv0YxKFldTpx9W7SGqgspT02NsAi
	lNb6vA22KA+Fd5eNXKz9XBxGQit+nP3qQhX6ApQqhbbbhFaQ0WfzemLPMmEi54Kr/8GuWj
	RtFYp3NVUw11coPZKKxwd5F85TsPCRjbItOiJGLDo5GvomvKbj9Qz1AGSMNWkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762124;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cZZbo5CaNItJh/lPrEnU5ZUaRpwB2TEC/C+fwjYKECQ=;
	b=RIcY0LOSW6gl+1zAJ/G6YOCvSv0YS7S2+a3GBEiUZ6kAvRw1LBzpbX2sMFC2HwAtk1CprH
	iS3uD36pMGUWlH7nnZwL4sDOfE8GdHvZN4RCS2ODA+z5aKxuIHgUqLr5XpsZTxbelJDbwV
	TVI8D/CAJplFPj37Zin3AvjdEBIjNr81yfoEFW7YEKzazjkdVoN2LUbIdgtPjANG01AEiE
	JfxwW8kdIKnXSquU9hHdaFJ3IdrN5uL8Df21YizZnNo0QHGCb6fS3wd0fU/xUfRRUjT22Z
	PqT1UXR3rB96vzvwRbparDU/uROgdH6PBuSyOlUWlIzJ7XCJfooamHGPEMgstw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762124; a=rsa-sha256;
	cv=none;
	b=e4/HTzhRKFUNd546sLnKNiiuz8Awr3oA6i/vsA68FST6BluKLrpIIHMH7WSwVUf9iuOdq9
	0zQcImH0uY5mINLoEa3e+NaiKfTS7/pOMGZ9yad9s1QMrVxAhDziQEx5WkUgVENi1nJVET
	gvq1fnP+hbnqHRhwi2yZZB1LU65+kmVXsvJsrA8VYsU+5bynWPKvyZyDVDjIZsjOEJyQ8A
	hnV0RkgcTJAThGachsUwr+S1IKxLZw+4fnme24NjQfo830oIEQNBOgclpHogWGI/DFTD9h
	Gv4KGN8MxbpdcPKN+H+J37Y5RNGozV/+D2kp7GYbjRHOMDA34IhKNE1IBQLbCA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 32/33] can: isotp: rename pointer in isotp_rcv() prototype
Date: Tue,  8 Dec 2026 21:30:39 +0100
Message-ID: <20261208203310.3507667-33-mkl@pengutronix.de>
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

Preparation for CAN XL support where a 'data' pointer is commonly used.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-23-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 06ff3a32f703..0dddc39f3ac2 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -778,9 +778,9 @@ static void isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 }
 
-static void isotp_rcv(struct sk_buff *skb, void *data)
+static void isotp_rcv(struct sk_buff *skb, void *skdata)
 {
-	struct sock *sk = (struct sock *)data;
+	struct sock *sk = (struct sock *)skdata;
 	struct isotp_sock *so = isotp_sk(sk);
 	struct canfd_frame *cf;
 	int ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
-- 
2.53.0

