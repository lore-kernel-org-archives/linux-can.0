Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762087;
	b=CuEyO/YGB1NerN36qe30s6NGzH0ldgbnN6YT80XzpMJOWAHMx9a0sCkqOHIhcKodb0mW
	 y1oHlixtyJDWWRGOE2ptHilQPjy8X/tantvIC+r9dNvg7yvvCUh9np3GrQfgG/NJT28I+
	 gzxvzE3W2ORLzM7q9yi3Vt2X694KfhM2tsHelPbg5+5g5kH8iA1UhSypx08NQFUZ0w12I
	 PvXwimKWLpE3LnwMoW0S1IxFjVmqF2kvzd4WEIOJZwbSXuEdx6wlsJ3i88fX6OICRG/rF
	 T00MVBy8i6U4kimFV4XwbHmP7unAkoE2SpEkGr0eQecxsrtoTD662zpWu7Ka8y4mD+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762087;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bKQDzDPb52HkiFsxq1X7shpvLx7UIaNAzkc8KSEbd9U=;
	b=BButGIIrmR/eNBltCFlcPKbT1AcZ/I5i5AmEPQsZiFpBkDzyqJOk1EX3jfvCCq2gCB9Y
	 PscT6+eFFQkTtGqLphFOo8xM8VGjhas8mrAgJdo1UNMZEq8Rok/scbhfgOeOClR78gFo/
	 f/u/uDmFZ2n5eG02y6JrQvM6VDt3i2LrSFPXSPeYfqSURb/FrkHg4Lcv/D4rDPd1p8AJf
	 2iZCw6xfCSwRx9VM+KYVy6DOnUWopzmyLhYDGpMgindwHmT1aIONPoMTb1Oky6UD8ABrs
	 ialkEZj/b2jgoHdWtHZ6/LSWv712TKC13qzCud+rSlAAmz82uDRli+hU/S3bYTMG7/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KaCvQ3sr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39DF606A33E;
	Tue,  8 Dec 2026 20:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39DF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KaCvQ3sr
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D01E4201923;
	Tue, 08 Dec 2026 21:34:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762080;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bKQDzDPb52HkiFsxq1X7shpvLx7UIaNAzkc8KSEbd9U=;
	b=KaCvQ3srea+xr2AZtB5AHMoDoU5TW97zCI7bryjXnm68h9Mg8qyei+fanTe+B/TbtlfHp/
	TE8v1rzSMHO5+9GMv6xHMIrmdLfWX++4f3ouXkn96njvBmhzFkhVrioSsVaRIlp95bq5Or
	ZuJtFqC1sTNLibHP1a3cX+iQvPO6oa9wj5QXthtv6mOXmXEVktXKW0ho2EYN58C8sv7wsy
	7QZP/oHl+vhzspFngm0JKRuVTnVgqA7Jr34e3SBmJn59br06++AiacZRvHmMqR92y5famS
	dFlfKfLMXwYvqxYdh10ocnsChpGmX/mFtytkPm8BvJ5C6q1NteDNvLxcSfzmhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762080;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bKQDzDPb52HkiFsxq1X7shpvLx7UIaNAzkc8KSEbd9U=;
	b=MGdEnv33F1e5+7VupgsDy+tWrj/6PQNICEq9zQ/XLbm6NUgsE77qzXC2X2PHASpDEg7NU+
	494Nb7TlLBVKC7UPWFQFR2qOnDAfw82wnOtZK3kWBNygF+BrlFYmZ66Vn+V/33H4O1cbMr
	R0sMM2uB4ekCxI/TazSIgBuVoVfbnjnM5+y36uuHi0iQvMFsZKpmY5c6TsGqxLPVh3diKa
	cwJkKNE7lwDdBuzrjt73Qa0EPf+yZ9N8vQkWyc9VntedsvcW7bmH4lNrW/78OeUmx6JOOy
	tXMv1j+l9tPdUfsXHZo2R2Ckf9UfuU5aws/20ZolQ1enCt6pLLY4UewA15MnSw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762080; a=rsa-sha256;
	cv=none;
	b=G5+QEQcXOSeMlEueK3xPKq9q09A5dkYHUYqMKZ2xSS8u2nvrFF8vVQ0PL7a796p9KtUrcU
	IrhiSMSd0bwOCBDE6p9e1zCa3UgLFDWMr7ErCIp3UHjvIf0VfC3D7nXdgFJik6t9XFJ5kA
	emQvelOwQweHt3dTAQt3YHQZNNZY40BxijNXc816lwq8S15aqPF3iK2DQ5iTJwvLa7rd3G
	Mx5SBk5unZ5FMsMRz8nUAG6gf0vLpvEBg+uqxRXmhySnCcIg+x+gBakr1KZMISt857Ye21
	MbfUQBqIzgADJIykdZZsjw/EzTODnXNPEKWVKwKbSYwyKI4t3JhFh83R0x8vvQ==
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
Date: Tue,  8 Dec 2026 21:30:29 +0100
Message-ID: <20261208203310.3507667-23-mkl@pengutronix.de>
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

isotp_rcv() reads the address extension and the N_PCI without checking
the CAN frame data length. So frames with CAN_DL < ae + N_PCI_SZ are
processed with the data bytes beyond CAN_DL, e.g. as SF, CF or FC.

Drop these frames as N_PDUs without N_PCI do not comply with
ISO 15765-2. The content of the N_PCI is checked afterwards when the
specific N_PDU type is processed.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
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

