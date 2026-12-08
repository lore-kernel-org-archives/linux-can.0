Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762091;
	b=rO023s3XXjYWHYd8FZr2Q17gMYC82JwJiNDQtdKYuniFv0g2IZwibWMK9e+QWkQkvXa7
	 sKD1OIXlfRzw+DGyQJCyS76X5NoaBFN6Uc8nPvv4dkdYMb++l0GFfvkKe6GR+QDwn1v3J
	 WxFJqLxdHVx9dbiJN5bwU6Y+3bKN5/9z2NdXUxkAHFG28fC7qcRXYeg6z5bI3oYqTUTeM
	 Lk1eA3De3IuMIMvM/yvkmqI400/1FpjJ7BeALUwlv6xEGhfcw2m7DnepwuNNcx+h5KP5i
	 tXIDEmWm3AeQcwHhXlyELPZXcyoBPFwW91U9dL4qm1Er0xYPO9OngkUkJcKLpWQj4IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762091;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=41pDXcoW5YLGwAkhU8g0ZSA3+VXa+Q84UpQFDCyTlqI=;
	b=KwwtAZh00m4IhCiJ8J4VAmKznXdL1gJO/GO9FU35QNaDrPbWNd+X0TNhtxtUEZTA9C2Z
	 amDtttr68nsskmW3wsVJMNjaTT1nTnCAnYxbjuiDF65zYG+zaxJ2Km0iseoxdBQQoFVeo
	 5pXMJ4gmUScc/HZN9ahkIejFAFzHp29FBmV41gDkK/BnzJYsNrx5752mkhbq+d7fE12Tr
	 4wZ5G8bNHtrnpHN90lYZZLoWMCLKe4NVu8QaXrOJ53dvRkPYbr06xrmIEllduBqBwwq52
	 hxnwQ7jrGEenaGD2OYmeh+8ZzIAxnePs10R9ZA3SVxmcbys5IjTMp0G1R5BN64bb3tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TKGoPOMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6A4606A6AD;
	Tue,  8 Dec 2026 20:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6A4606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TKGoPOMs
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2C78320284F;
	Tue, 08 Dec 2026 21:34:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762085;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=41pDXcoW5YLGwAkhU8g0ZSA3+VXa+Q84UpQFDCyTlqI=;
	b=TKGoPOMsbiBnpLLeXbTGT2u//MBoebObv1QlrcCszYp9HsCEQusahghke6Cb8wKfUz4klo
	2bXK/nLkYUi5Je2c8+Xgya+u1dE4sIJHYI/krWTlLxH9ba4xuvX8/p379hjgqef68fME59
	n4+VdlAYTyof0Ev2VbC3PatCLC6n4wcpMsH5iHSEp/rwH5+n5ZNR8eRKHYj0Wv2XZks6oW
	JaFstCI2fLAFIACwZUvx4k3m8C5pKJM1Lw7lXWxdi6p09Vo0GGpDDcCxYOogUHlhY9s4J1
	U9MJc2QsJVNyWp6YTTu4rEzS1j0xPRW6ZPIqRIXRa3J6IyExRr7rvMMUTa0OBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762085;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=41pDXcoW5YLGwAkhU8g0ZSA3+VXa+Q84UpQFDCyTlqI=;
	b=cvtGCK69St++1SstSJNIn9pnqdn2xtxt8Vcuw3P8mpMiOePzoLKOq5zCPAZ7x/GE1frZlr
	8b2ghFUCODZknqoIrZZqKvB0KlN8SmIBitrI6Y44AZupcVoqWVBSDWOA9cAoYQHY/7JKRX
	RnRlQK7xWcc4wEJrP0hu5kDtmrTatFw9ED/iQ2kTMfrB582T/M66NzuraV22NbP3piyfHi
	7UeK5uY8bdHWMGWH23WN5mPH4NDALJw4AIZTxTTTFTAvledCCBuPt/zlXsYzMOQDlFfFub
	KiALNQFVMi3KgkYiqOIpvUsugdDaA3Tqa9HW8RV4hIcRyVPqFr2dGgKzNsRdzQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762085; a=rsa-sha256;
	cv=none;
	b=LTumAvWG7R7VhzH2CbBvqm4cye0tRTJjsBSnqo7BpLKQWbHJXNnmXz+6occSRvL4/nhGDy
	pMSV8k71Q7FltdljFmJ3dMPP1xtEsR4w7vCp0Dv3KP/BVTnSOjpSH1mUtOrK7vBJnS3wgm
	AR+gIHX2lbS1P9SkWEcTP4/2UCLXgtL9qJ4+OI65Dl/TDsKxK3N0MNJ7KUkXsi1+aZB3u7
	QDGw+cVz5HAoauiE+eEXQWvVpzzK7+HrXm+L3dkWXiyGchF39gEuVaTt+WtQ9Sx5p9BRqM
	jUftdWhc3vlGm1tCI/qKEQp8k6KulXw6ydOswEWg/aU6d1EoUBndGV7CqLXF9w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 23/33] can: isotp: drop FF frames with invalid length extension
Date: Tue,  8 Dec 2026 21:30:30 +0100
Message-ID: <20261208203310.3507667-24-mkl@pengutronix.de>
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

The FF data length usually consists of 12 bits for values up to 4095 byte.
ISO 15765-2:2016 introduced an escape sequence where the 32 bit length
information is retrieved from the following 4 byte when the FF data length
is set to the reserved value 0.

This escape sequence is only allowed for FF data length values greater than
4095 and therefore PDUs with length values that would also fit into the 12
bit value representation shall be ignored according to ISO 15765-2:2016.

So far these FFs were accepted and answered with a FC. Drop them without
sending a FC. Like any other received FF, such a FF terminates an ongoing
reception. As only FFs that do not comply with ISO 15765-2 are affected,
there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-14-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index e662d4972d65..8431a9604a91 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -626,6 +626,10 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		so->rx.len += cf->data[ae + 4] << 8;
 		so->rx.len += cf->data[ae + 5];
 		ff_pci_sz = FF_PCI_SZ32;
+
+		/* unneeded escape sequence => ignore PDU according to spec */
+		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
+			return 1;
 	}
 
 	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
-- 
2.53.0

