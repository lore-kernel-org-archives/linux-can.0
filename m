Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143891;
	b=B5T6hrA6Hd74pRt0gQIW6JbeXbVGGYzy75WH6rFboE47ifBB2pG8iiTEFbADP+SsO+mn
	 gDAxCp82Ly70Fl9fXXtdeLO0s0jGcCHIPy+4ENY0WEi/5lyETDFoUBUrITJS7rmDFtXOo
	 AOsm5qOR2Cezfkdkyq5QNDCin+1HMx+lYdtAlGKkceOZsZLfr+vUjQXhwwuANU5r0yXbA
	 wvdKnpRde8S90t7wr1K5OEzNgHYVWN2REDzSKnY5W0Iq16ynVthrz99gflMFqVtCYD5YK
	 PeenGJKQ3av70WZd29YTj6o2URkv3+p4morV+GIBF4tNzjZVC+vQuhagPDfsxsF7Qjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143891;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xvfDwmlPEOVqX21w+pP50tIgM1UT7RyEi93GB21o8+0=;
	b=t6FI8wgQaApIK/9oHX43JFtPVp2vzhhAO2NUleaS5OL3H3DtEVTvNgPvV9xG7zlWMCqR
	 pFry4AQBja7chTGB3FkzwkNb3WnlhqbNHkWW9I+Pi4fjWn1Hk9hTlqBgaYpXm631ICT/b
	 rAzncWDqTzztyjXqOdQcidUzSXQCmz2DiuugbcGtUmaFNRA51n6UYdo2sF6xpTRd0hk2j
	 BrlYK6Sv/q4MDt0MuIwAxulP4hK9SmS4EFGIKexhHMY+iHp8PvNSnWPZ11A+ei8Mqh7kH
	 OV8KOASZm6ry3UGUxVmXKgF8ep8LI1X78AdLaSksWNC0ulrzeRImzr/jcmVMrwcCUcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=OhQeTwvv;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=uFlQhJFe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334C9606A685
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334C9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=OhQeTwvv;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=uFlQhJFe
ARC-Seal: i=1; a=rsa-sha256; t=1796143879; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=WWCHd2+BL4dMLcy6oMDBOx1y2p1R7HVbEtuKPtMZ1xiTD0U8Cmb7PcKjfFRsCiYoHJ
    F+Ese1C/CMJvmyl1qtAXt772QcGJDxqngvjk35dIFgmNxkqSgh73MVQF/EhflGLBWK4M
    vYOilXySLiraFpgQJ0uWzvBmepTNGJFhBmO7U2KHEuSKMZGGnuMo4VvtwkURKzEgepQn
    bShfeNmeHYyu61uBzs//wOuoGvTNayV8XGp7dXNbaxDhTKOg3gSZZCeifC+bo0mCjaqK
    ZWWqzUBbVPwgg9wjyI2ruoL3mvK9ATHetBNNkCf0XZJwqD3vhCjjyFXoskU28OCRJimw
    lBuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=xvfDwmlPEOVqX21w+pP50tIgM1UT7RyEi93GB21o8+0=;
    b=Au58DMEh1RstMNDSAvejiB3Wc6HXvPRwWGkU7n8C53sMqecavJEihb01k4PKPoiGRP
    iCDOhqhJWZBHM8hg1DE1MIRivXDb3Bf7CApdVte6PUX3UU3j3ARl+Vd6C7Y7T2GV5+Cl
    SaXdmHF1yVv0lf/FoXcle06kpi/BpzD67BKSsHFdKH/kfkvYVOMVEy/eb95bgb09NbtP
    K3SIIMKk0OtwuZS0X4b9KWPbkucQ6osLygx8yu6rzGND0z0vN09lEjjze94141t/r232
    oKsVHIFH34ubirQ1yOIEW6bNwNAx0v8hvZ1JsfTxkLwkwRzzFPZ82/S5xf9gPFHAzDNV
    EnBQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=xvfDwmlPEOVqX21w+pP50tIgM1UT7RyEi93GB21o8+0=;
    b=OhQeTwvvwthEmXaIWJ8hozJC8QvSQCB27Hq4kp3i7Fe94uhwF9/35y1HPjepBwTfyz
    1jw06nczv7qz4MfQvAuQmss40nI19Ldo4DXUDmM7EzMGAlDKrblPwkHLZz6Sgz5t8fpW
    TqabTHUvHm1BiOAGBnPAS2lelWZV0hLNPAqpynDPWy2TIjLIrxnlcNSgGKRgZPBR0HrJ
    /0bCZqYyaJG9RNrXCiP7UxddhkzX+aD1s/+/qYzld5djglQE9qDVO1krIKH/mVJdssSe
    T4GOPoKDkKdqsVBCBPI+aIeHRM1xYrJ+IHEJ7pjY6Am8QraSStzASPsAaDSWUj7AeQ69
    Z2Iw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=xvfDwmlPEOVqX21w+pP50tIgM1UT7RyEi93GB21o8+0=;
    b=uFlQhJFeMR1vEx/6yZekbZXUa18AdrM4HwETBiD5WB8/gXtl8gUtBNKM8J62CVU7oe
    qaU6jBmF3NRiUihSN/Ag==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpJGgt
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:19 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:22 +0100
Subject: [PATCH can-next v4 13/23] can: isotp: drop FF frames with invalid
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-13-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=1540;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=UeHSva7hd1aVR/e6rRg453nOa0PT5ItVdhhsI8qlQ2A=;
 b=iJt3AQv6UjFkUwek/G+8JIZTlYyM4XSYVyGP/XwHe4V/dZLNCsZ9GQ4OO1z5f4c0x/4ORm8BK
 lneNIDT2dOuAV5+tUiqCwpnZIwPCy/bWcMlqo2cymMTXadMaNNrKn6B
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

