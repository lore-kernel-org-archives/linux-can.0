Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644955;
	b=s7KwH5cVi9AZ5L5379aqyw+npXdaqoVaICE55ONvCdgrEAliyIlOb2N4hcc+zIgO9J6S
	 vrJhT+Haik7Au5aheTqir3GG3HcZ+4utIXrb9SbkqDeDRFQdg7FvtghRZ7Kw+Masg4sl9
	 e42gmcOo15hqBgkqorlAgEIuv3m3I8WUU3xtp0EbJ2cJslNb+jZbeY09wE8SYKAfwE9H7
	 cI4ZqTgK7SnVLD96Zl1seS3GH1vfGgA0tzd76G5a4H3WPX+NHG7uB1xXnxW3ghIr+qEVf
	 vb5zCLUK22CYakw0pLncY72P2WnsQyf+iC+KHiOKymnY8anXdPzj6HQsMvPVCbOfZkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644955;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iwMGw2EPsYlwpbr002EEW8RSPflh9dHKZN1pO1ZtyNg=;
	b=ZqvSSCi4R4YQ3DsgQUnW0cEfN36/GJ6VcpbIDZb0h29U3phpchMBL8WVsF2smhM3Qfd8
	 E7xDGq4j2u1R/2bzdwLuZ6P21udobmzEnvSTK0kwg2IEHNsRKewPtk4CjzcX0jj4gZWe2
	 bpZPeX+z+I37ixsiaXRc7uCNcc1qrNjcYkMrfTjAtt5o3wrNKjE+1EUjci2u1yZUeOrs8
	 ZEk7Ozia6L4rCG23xR8PywXa+NWWN1xJVqeJa7mp5naq5XdvvPU57SgscElC4PVbBFo2i
	 wiCSd7P6UyFWxdNny9Zp2f19nGys2RC/bk0NUHxEJo55qMAtdNd3s/DEuNLu1hQQXdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=YVmzh+6z;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="+VoS7v/I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3062606A330
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3062606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=YVmzh+6z;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=+VoS7v/I
ARC-Seal: i=1; a=rsa-sha256; t=1796644943; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=o4IftC/QX9ZQLu8MZX0/izd3GmGrL411r5r3tFRawIx1GWrYUBb4apAyfhL6Hwj/pL
    eK+X00NzPGTF4pi9YQp2Bvksdx4zcxeoOweUj9ECymSR0hUs0ASaR1UUpo0Iqn13vFpL
    /9w0kFW9BX/LHfwz9hKh0/Mjip67FTz7wYDToBBsRo6CeSO5VZ7EGz0ybNYqagU6Zwlw
    EJ85SZbEaZp8YNyDfJRKlB1+CY7PmS1fRk2PuMEMFIW1BxNs6/Ep6mTPqGaud16nh7vU
    sL2DYUdDLJHmzXCl44Uz9yF/ZCCM/FvUi0fohNurtE1XH0uoJWr3mwsxN1tJZTFApveb
    LFMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iwMGw2EPsYlwpbr002EEW8RSPflh9dHKZN1pO1ZtyNg=;
    b=B+nj0rw7RQK4tnTBErZHzDyaIvJECc56qElJ14pO3G35T7I0iDwkUVwPlC4tyk7D8m
    zrF3djwUx6LUG9FRpOgEDaNmX6JuaAdGngqye0ikuxAYkPv6AlU+QPjUW7egwdr5h2fc
    2+V82Fb0Q4SmwaL+t1NMxfj36INQLDf93LB+YtraACsUmyylOfv4S/YePdZNf3O/bRo3
    sF+RZzZRN1SpKzHBr8dXIUlk1eqn8H7400Iiy7U9ViT7jiBPxcLw0SmHDYwpXaYoHZ8V
    8MQwkT1adSodIL315LhrnCmw6jqk4VJE3tH5pCO3TZNHH4FVCWFD9Y1478sdm8cFWOZs
    FOzg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iwMGw2EPsYlwpbr002EEW8RSPflh9dHKZN1pO1ZtyNg=;
    b=YVmzh+6zeQnrbGKFBWhbxgvUxtm7gE7mvl+DcPfTVcxTZ1Mw0xc49YgJNO6/Cl73cd
    Ou+/98rQ99wuqMcb/8XAR/vXMya1X3rfWF1sFECpUpRfwyseRbC/s5l8clwRW3BGoCwm
    oN0DID4I4CEdWDKG+fEEHc42/o0Wrk/5MEoUgBI5jB5Nw4Gd4Zkobi7uMJSa4IqBh88p
    s4usIDcpiFCGioOxv3OoE3eF0PjNdXAGirk1hTQvDyNgbTL7NW2+BHtDJR5CZj4+rnGE
    XUxOLJ5uWujivGjjKQFz+AlgiBaOjpHN2JKNlIAUdWIICckI2840fdlnVXlvpzPaMP1f
    TmYw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644943;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iwMGw2EPsYlwpbr002EEW8RSPflh9dHKZN1pO1ZtyNg=;
    b=+VoS7v/IYg83SURxMWn6OGgo0dtX8JDE7Mi71uOtKYWAIqIFw9Fuv/8FaNxiliKn/Y
    +e4G+2qkZbWGxbgN9jDA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2NoFX
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:23 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:29 +0100
Subject: [PATCH can-next v7 13/24] can: isotp: drop frames without N_PCI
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-13-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=1073;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=h1cpIvdwiCTjkaxaI3KEMIpMKvo7Q+eS88DcVCGVfKw=;
 b=6fjGRiNo7ef1A/WQlrwcFxXeVvyQ8trvopN5iarMsDNRIq4lbu0fkm8pFxD3ykD2NvPotfnOv
 9fwcukFfyjsDvpfLQEkqXZK5i6neocHLOLtW48b85TV8Fw+SICoccCv
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_rcv() reads the address extension and the N_PCI without checking
the CAN frame data length. So frames with CAN_DL < ae + N_PCI_SZ are
processed with the data bytes beyond CAN_DL, e.g. as SF, CF or FC.

Drop these frames as N_PDUs without N_PCI do not comply with
ISO 15765-2. The content of the N_PCI is checked afterwards when the
specific N_PDU type is processed.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 2b35e91fa9ff..94b1aa56e490 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -794,10 +794,14 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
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

