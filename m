Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044939;
	b=EGLXsmx1k0YQHl1OJJMLTqmRdktkc4kiuxaBvy16erDhb6rFZdZtU9lrna8H7K8un7pw
	 LoV2NDndsBVXGGA+PybV+4oIzNLRE8rMOXmDjS7v2sSvXsSug7kSR1NRsCzr9DwTPfxxN
	 3Ji8tzWcKMkh5ciYDlechH26QSyv7LhlewwVbprBrm8HmCTwVksCbZ3phCiLovRjjTdlJ
	 ts+hJ319ipCpP4sBJeC7PAs3+6Ois261LTrdRN9ZMJELVoVDYGSKWu/c+wpZYwEy6rz8a
	 yMNf0up3OyZNHpylLIprhKbzRGvu+ld+LUmSqlGT1qrXMOs/nsAaFGIoqPtkUGihV9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044939;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xvfDwmlPEOVqX21w+pP50tIgM1UT7RyEi93GB21o8+0=;
	b=r+OkXDA4mkIPl3Xw7MRjbnXHy5/lXq7+AzPpm7SX+DmQpUXueRevszWZwp3mKLqVTfHK
	 XJX7A3vZUcF07w12p36g+9T1erHGet2VbvNB5MBxrI1+SyHlDVnoKebixVT2DGS7pZo6O
	 wIbVGJUbL6KfMoZSCJ0QkwlSUezdEKm6WDww9eoDe+2qMvVJFWEcIwZ7eSnaCA/4Gq83v
	 GhGomcm8kM3qrMSb4mVsSG1zX6rkbVD9TL+Ucrfj2iVmEcAwNIZbKuLRmDTT2gFyBeR1s
	 2FhZheutRkhfGfTYxrehzIRpY5V7jsoWNiw6Wl5+0zjSgO+xXq5ohbAHzMIxG6Il0vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=e8QcX7kC;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=yWZgSZNb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADD3606A32E
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADD3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=e8QcX7kC;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=yWZgSZNb
ARC-Seal: i=1; a=rsa-sha256; t=1796044930; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=POH7qNhzF3zvolwJnpFVTiXMrrnSqLyZxYLzKPXo0GN/EualdA7YY0Vy79aIj90zoQ
    lp/Qn5qcTaIBUoJka2bOBccs9EDnd83+8F5HpyltXFhcVpkbDKrYFiCPmv3klnZGQj48
    FhEufJpPJaULwtd+b1c58TuJcLcsWwISyKDq69RjZ/k1Uvz35dBL3OKNnP0qL8Kn9aj8
    vs/HcOGydbq/XJJXPpsfzU2MJZmqIBQTApgRjposJndhZ3tKZxBrm7w3bkyvKV9VERRw
    qzyG/TXfQAbYxh6Vg/i3klGX2Jh8JFwfX+MAfXVPT9sn6fAqwmeOZVuF+SJPxmaFe73A
    /VKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=xvfDwmlPEOVqX21w+pP50tIgM1UT7RyEi93GB21o8+0=;
    b=HpPd/pDa/cy9/wgWObe7xMCy6ERynbEcaWmVVsLL5RQsn4ScJWgMDpEkdXHQ8Ktiht
    IgNfO2JO6TjPuCOn87GnhZDZncgEkfat3Z4fSGh2Ajq9snzZUDRjqfSnCf3+pnLV86xO
    NpedA5nZDntJar32KKuOq2ITpy/AVtMM+LhNQ0C7QjBBzQVlrlbwWM2hC8Pz/7MdjBvL
    fM2AHc10tVtLtX/V7Vk9VWWh1E6Ol+3/w3cNsEC5TTZp3/Wl5A+vNsV31fqRfpAUaI+C
    yuiEn48ws6CMpblM0H6IxpTad4SvWlrPYuEFM6MZcr6xoqDCmalqfni2M34FU+0sJc//
    eO7w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=xvfDwmlPEOVqX21w+pP50tIgM1UT7RyEi93GB21o8+0=;
    b=e8QcX7kCn3gNFMKXw1i3Ri/+tRrWRehsYDH0uvbFCUJYflsb/gSQTikeS9yRPH1uz7
    uV492ECIUHqMoGyU5VTdMz9yYxrmBMFTtWmkOIObgcz4PjhNQhtO91Sar2EjQ/ePSMPw
    tpekxkxzWlVwtZngNG7VKiSJRJ4oVk1vZbh81ywH4Fpesf978jReQIgCTwFYrjnEEVWL
    PeqTxNGnwrfFoNEMD+mrKPqNNFZ2nuQAlZvaUY6zCSDv2l0+gmkoEz4LCPFcKC8LzXui
    OzNXGDj60O+9nOsf0OMxFbC30L7MqwBZecIjkVcwF/HBedPNZHddhHO8ESf+skfWbASx
    WNMg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044930;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=xvfDwmlPEOVqX21w+pP50tIgM1UT7RyEi93GB21o8+0=;
    b=yWZgSZNbHeSRhNaAhN3ztfOK3AQQ1kFuDqXczAXLsSwKhNTcpjY+Dnt+pdrhCH7HdU
    o5IAOS/ShMNe5wIxJFBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMA7Uq
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:10 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:16 +0100
Subject: [PATCH can-next v3 13/23] can: isotp: drop FF frames with invalid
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-13-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=1540;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=UeHSva7hd1aVR/e6rRg453nOa0PT5ItVdhhsI8qlQ2A=;
 b=Yg8laFnVJts4svus7VzoqQNsrJMQV1yyBByUgggcduDwgfKoMbdr150fNrYVSVFdJuSN+H25U
 dWOYTdLxTXbD7ErKN4asrDg6MLE8cIuBp90pEOwyDdMJNsIh+8HPwTS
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
index 1be88d33d609..a9fae8bad41f 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -605,10 +605,14 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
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

