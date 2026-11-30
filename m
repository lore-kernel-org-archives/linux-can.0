Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044939;
	b=G0jlxsfMH+RTmUsV5zkffIgVpPVhHLAxUcDC9SAa60qhWi9aI3+f4fDdFsle4mNb2h52
	 C2jbp/qD0XeEUCDpdFTOQYQL67yoFhYU+WNMl3cT/EIY7HWFdwCV5QtSWRq8XZ4q2UHge
	 W3NS6/NAyfLYterBtcuJ6XfPYf3Cyj1KSZtcONzJquIQxPWJkcWFV1GsQEXfKpuqH8lAc
	 EvEzobnBAIawVF2D3mduHhQO0Ojvyum3HfHxmCsryMQ87tThnuqJV4PiiV6p4Ou9T1x5a
	 R7b0eOoFDJyiILXQ1F91XILp7mEaqmgLbFhcuxN7pKrmfRq7NsOfQYOcnpxYijbHcKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044939;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ixouvaCAAkKBHHdAFQYEsSw5//2I9mmjlHgNkUL9Nt4=;
	b=tfZ/xzyhZpwbvLViwPGhKuKqDsxJV9DIrUZaUn7ikGSybAs15pUx5G1AT5Uy/YsNRN4q
	 7AEb8r0HDge4keBdadNonqBfwwFKwbzQJ0qDn5p5EeK8mtHaxB/KcFTngaIAu3/u8F6mf
	 c0hGkhJuJpioh7VY+qYt7j8TYwdshaKINMTQPN4iRl/FUEWTvVggUFuQLP32cy/E1OKan
	 Be91USvpLfFLZa4Q1FJgZXnw2+hYIUgujZ6htn00cBGWLY3aQgEQFAXNoJ52qYOwdhlEn
	 mmvI4OtbR7E9g9DpHcfAl/LcqqtC+Dc0eZEdS/Fe2O8+axtanD2HQHDSOJwdQbXv26w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=D8pt+8Gi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=xxf1WchT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28BB606A69B
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28BB606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=D8pt+8Gi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=xxf1WchT
ARC-Seal: i=1; a=rsa-sha256; t=1796044930; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=bvghSuQdyjYI0U8F5kj5alXzuEWCFhi8xHSEXATt4JogiZzqGTGLX/XGb6Z/vEXRAm
    +oldwxZMrcjvjafKU0TDe/mwgmxHdyB8VwFOBFZMKoli0AQzujxPSuvnvsyUJJo+lo/K
    m5PmVR/TRxwQTtryJGXaOyqxPbL7puwvRlYTrNf2BpcxCfSbYNbpu1102CS1+JRdINHZ
    2HkM1bog+kLSjY2uRkcMWW/s8I/R/VCXChtpySjhbz2kEIQjGoRla592dirOu9foBfE3
    UgooG7h3xgBYduJaelxDikk1QRThwq1cHRn+vPvRqUTVsqfbNGtQSulk9AUUb0NbFWty
    A9ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=ixouvaCAAkKBHHdAFQYEsSw5//2I9mmjlHgNkUL9Nt4=;
    b=tVUJkhOTrqiMdN33HsAKXj5oqK9i42HFg2avnUO66M5xmu8iXKTj9jiTUkU+yOsWof
    V1nG3HOywZ1+K/N4p20vf5LqTT/GgAP5JpZzczyqvD25detDE0H/MbMrRxGK6sDjL3xo
    kE+Dgpj5l2mY7Ksdpgp8gY4lOKFDhdKnhi/E6AsP0xCj3cAfpLIwKhOD6KjIXHRPgOVR
    wjMb7/vBPAp55ZvMruVKmETPzGJFBDlkdcSFtHjjRkTX4JYbf9JDOaYGSOr2hfw4w13b
    9VzyaWt+4t8uKkYS2C8D4NE8cmbUwLK2OszDIMu3xuEkRk6hbdW4CnFUa1yh4YOdHERp
    JIdw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=ixouvaCAAkKBHHdAFQYEsSw5//2I9mmjlHgNkUL9Nt4=;
    b=D8pt+8Gi8pqHR/NaQ4FDl0QE7JbnWQ8buMo+kBkgfB9FJsfl8WPtuQhO//eH9cPKLY
    WaaQZcHcrzlriWLpTanQPLcU86NwBRVzPgk+TvMABk6a2cWpbLuHuzq62lH0pWH5nKjf
    ZJSUej0eC0CFQ1wGmJP417TYWWX8vCtldFpbAkHWdcHt7eGYOwp7sglRZ6loDjRP57rR
    qQUBKcemIDckBnVYP2lYXvVqc/6Lfia0vmJp+GfT9/4J+0BDPIbaLmvhjNR1O5XmTQ4o
    y0gttiLd5yRYue0lhBKTEUC97MJedZ235ypF9Rlkde0jnRneFbH6kqbgliLsSazClqXA
    rAAQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=ixouvaCAAkKBHHdAFQYEsSw5//2I9mmjlHgNkUL9Nt4=;
    b=xxf1WchTpbY1b1YxHJ7ORSrSX/3SkmMKP+fZyYANVAwB8bFR6RFVYjvcSsH2sGzyKC
    Vb+ni4GOFpRS1FTCuSAA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMA7Up
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:10 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:15 +0100
Subject: [PATCH can-next v3 12/23] can: isotp: drop frames without N_PCI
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-12-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=1462;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=IgamtFfQTRPUA9xfqXR+payt+xFihLeuxxShdsi9J2A=;
 b=23eIXma7kHSAgh4Vfugd4NA+ZjIgTEjcGlLLglAJLFJEorW2Lvr4+bLAsaDEiJL0elND1TGFa
 vOwl79he7HfDxWG+q3YvsOk54+FL/pmEEiN+mMfR+vzrx6D9lQPKw+3
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_rcv() reads the address extension and the N_PCI without checking
the CAN frame data length. So frames with CAN_DL < ae + N_PCI_SZ are
processed with the data bytes beyond CAN_DL, e.g. as SF, CF or FC.

As the data of the CAN frame structure is always present, the reads stay
within the skb. But the processed values are no content of the received
CAN frame, e.g. a frame with CAN_DL 0 was processed as SF with SF_DL 0
from the zero-filled data of the CAN drivers.

Drop these frames as they are no valid N_PDUs. The new check only
ensures that the N_PCI (and the AE) is contained in the CAN frame. The
content of the N_PCI is checked afterwards when the specific N_PDU type
is processed. As only invalid frames are affected, there is no Fixes
tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 141ecc82cac7..1be88d33d609 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -773,10 +773,14 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
 		return;
 	}
 
 	cf = (struct canfd_frame *)skb->data;
 
+	/* frames without N_PCI (and AE) are no N_PDUs */
+	if (cf->len < ae + N_PCI_SZ)
+		return;
+
 	/* if enabled: check reception of my configured extended address */
 	if (ae && cf->data[0] != so->opt.rx_ext_address)
 		return;
 
 	n_pci_type = cf->data[ae] & 0xF0;

-- 
2.53.0

