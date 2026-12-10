Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895142;
	b=BhD5J4RTnuwpJqPqIULrn8lND0CYftF+B9gWFV+cYeJ/b/zQ3c3ikGBqz3qBneqMsHgU
	 EcIGkptkjRvuhBVI+mhrod5FCp554L/7IPIKhIgk1fzFgsRqUEBIXAEufcPMSa1ivQZVi
	 Gb68i3Y1wGCPqpWV/fIYqUN+rfs8hRHx5nt2p3DIh5D45i2UtdhJIpLaE8vMRblguLp/H
	 TrynYjdc5SZDpxBF6NElTYrtV95hiRmzs48BlVTcVVSxYlnfVdO0AgEio5PaDeaN/j6kl
	 imBtGvG2nSrtE6kvMmabvKUEVnETsxymkhFHDG8gXuTfKspNdFbBh8+P4v7xwdBCyhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895142;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=41pDXcoW5YLGwAkhU8g0ZSA3+VXa+Q84UpQFDCyTlqI=;
	b=MlgE7y5kzqaswRSeZRSXDdYJhE8ufWCg/I9lGKVko2zmSdfsbu26QKW3h3PAtmzyy0dk
	 wPkhXRejrBtyzEGQfrq++THMWK06ilgjqcgNUo9ne/O96CGFphctZi5uzqr8fFkoVeuNd
	 zDlm3KopAbkrxsd2UsKvSj3D/W0Jjm7L37TVNg4ytDaCbzG68pPe+HnlaUeyt7823B62+
	 Nc8AhWErQZnoiscuYM0b2MTaCa/ApOMeozOb79OusjyAoN3wJI7osVYj+PcF3hEyiNEBK
	 kTRH5moxFt2JGtEFFWOzUmvh6Jw8mwBT1T2ncbjsJmDprDDH8fHSje1WRySPbewQSOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YWYmCSJ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A579260A2615;
	Thu, 10 Dec 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A579260A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YWYmCSJ0
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2ED27205C86;
	Thu, 10 Dec 2026 10:32:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=41pDXcoW5YLGwAkhU8g0ZSA3+VXa+Q84UpQFDCyTlqI=;
	b=YWYmCSJ0V1fI+wA3ThJi8mKEEnVPQfRQWZFeO/Ka+7dkYcs49ZAGcOdXX1C4qnxumRpKrz
	OGGcBHrpIarf1r+J014lIlNSw1zL+0HtbtQBDIfqx1875HCdQ/5/59pjZxnBl2jLfTtlhn
	xJHUhalGKsSxSTdQ1X8XijFVBqVebCgQK4BAuPSqHU+eL0r+xQ+U3gic5OasBdA9EMA57r
	6S4m7CUxPHxXOElwpJqgPFPN0v4LUfba9Wc86QvC0HI27jg19psqnPx43lzMJql/FxIUCU
	KNhrgQ4vKZPSYisQwWe4jtf6madmVkQ67HKWqt89yoOchf+nvW15DHMT7ROvZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=41pDXcoW5YLGwAkhU8g0ZSA3+VXa+Q84UpQFDCyTlqI=;
	b=LjEdwCBRcXCfwspVp6nYuRXsDcsriPbLBKtyQXJLkDvsGm2BiryGMbQONqs6Kg6zlKutyu
	RlKjigvPIsSUyX4qmMiyP1i6XslWEVqpD1L5ZSjuIZl56QWHABXttcC13DCD3C6xq6NmCY
	bFjIyWKVCX8RUu65PXIklSyBxsAFrBk49VsunCWFFRKY1w7DgkHjX6o9BoRQKopiwtDO/l
	iHhLf/nxyL8ELFEOHsgwzLIUT0q644WB1kxtGr2oETxvIO13NvEnWhuJfSGzQxjWHauhzA
	qewLbbMtX91jAGU4vUpkgziKCCcQ9NoNC+R8rj0vA3TxhTBaSMxEBTiBcoplrA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895138; a=rsa-sha256;
	cv=none;
	b=KB1pKGc+63U4gJGkQAnXuLq6aq8uN/OCT7MZBmMdr38uLY58Ayt0iD2M8IU0hi7JqxAlC8
	zrWUfZe2kybdadSbHT+9ClBf7NzD/yI1RA08Vk9v2cgTgLCvhliCE0nGgBEZ/lsMDnajEM
	Z8y/J+eJyP0tVZc6C5ge00Efy5esNzrodsT1mFqtP3m5frVDmHsyYBd0Td64+b9hKlAznU
	VAowp2WEnROg0CiwBoHDScYSpRN4wblz6dAEveVbq8+GbUqE+SbSOMZcqbMia4hv/DMjSY
	qG9fyVBtCJax+14HU6ldXa95AxFMkMLBNwJ84koCMNBOrcP5UKW0iCwbNYsbZw==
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
Date: Thu, 10 Dec 2026 10:27:55 +0100
Message-ID: <20261210093211.3771009-24-mkl@pengutronix.de>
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

