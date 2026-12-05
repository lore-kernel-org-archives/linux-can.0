Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476808;
	b=dotOhBYJHbaRm4dISbxjVOq0EDdO6SoaPsa4gSNk1n//5KLBIbl2izQ3RlcYFlU28dQ8
	 lo65rV4VYdsLWeuiFO/dnpwG64dtMKKOQtYGTVtTr+LmOIfn7NcRmEcQWVAT+SS3zrnXE
	 ACGVK3aQsotyV1/E0fdyxJTOELZuSdQKhUX1NZYrX9LPSHxkZChtJrYMKWUifr4uSeL/a
	 bDpX6VtzeZAWnRSrrLgcL4MDwLM3JRFUglHuagPqju/ZQhvft2YdCV/fkI36MoinyzNZ4
	 LvDXjnr+4bakwY/aOFH+hqHum7lj1r13NpswmcqjtajhCXV2eXpHGSsSYWbX04+lOKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476808;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GK7N2MOyox1GZnG3AL2tR1Ewc0zBmG+Z3i65vfofjj8=;
	b=Ghog3bG+srA9ONrccIwN2OFZTfV0ZPHx656a9mF3xyRPlVIXabbEZmZBcZbcjmt4i9jn
	 Q87gMmk6DQEhWwdbFgXQ5MAlhfPfN3LuHv5/L8NGVlcwEm2OFBx2Btlo9IM8mG3YJdjJV
	 ivaMBggZKGRqVq65CQRHq95vaaIFjvrl0TnYpb1H96/rRzhVMwA4bu241ZVEliAO1Vv8w
	 mXdAEqUcistoZRqdMBCsSEla4JqhphijHssKTH4t40cX9a+ujmLuXLpwqgNen155nwS6o
	 GSJZXBu1pG2I/UDrjWz+r0jd5LIn5pcuULFGz5uEkul2Lm4IxZPNGY0e7SjZQvxo8TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=gzSkveH5;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=FIXPI6vl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67E0606A338
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B67E0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=gzSkveH5;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=FIXPI6vl
ARC-Seal: i=1; a=rsa-sha256; t=1796476800; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=rc7QHTR7mBoAfqQyY9paffdQEwqRGmRejrpINUusWCvSGJQxA8GVjCnLIRihCFUOts
    5tIyG3nHwAaaK8FJbyd2WwD7nAqaoIrWTIUu+My6vk6Zl6YBOvKoQj56Uv/mZMwDGRFU
    d6vgSG+oYMwr5JWW+ufOBLypjs1csIcCjRTQH7u6XL9YKvWgDOb6FktDYD7OHPmrkVBR
    ELppMCUHVS1m6mAZGIGR9cHr2tpiIWOLRGTO/aH8CzGnxOj+r6hvEwLf/XbnicJ+WC6t
    VYR4TMxhqaIwNsp2ivA7xWJcXGaD9QH4/rw0ITJ3hkhdHpS0tniJWtsmmc6/tepasG3C
    /wEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GK7N2MOyox1GZnG3AL2tR1Ewc0zBmG+Z3i65vfofjj8=;
    b=OdsO1XwJoiNEnuoQSZieTNeLC3ikuc2m5LWBpfopSSiQsE1z/TG18KWnDYVVhgXx+e
    VF6FKoIdaLSyZahL24hKXieT3RdaOqc+9l01un7aTyH5wbOdT3XGmg/kpjdl2YRi4kZp
    n16BqKVIfbdNlqXH/6cp6aqx4KInpXSaoatLKXL144TYIbg3ooIB1ikdYpPNd5R7WPaX
    MPXARzvR6mpHrc+d5xYu6Iy4rTA4C/HzKb0CXjFDdijV/qiNb286uhIT3MleAStH5PY7
    Gz0Pky0/4Gb+GTDRHksLa8f78mw4Qe78Yk2G8Hs+hk+7/DFzhjNUZox8cCShxbtVyQgg
    wgzw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GK7N2MOyox1GZnG3AL2tR1Ewc0zBmG+Z3i65vfofjj8=;
    b=gzSkveH5C9E4YRhcBKYH+aTWfUEu85a2wMLb+x9Ipdq7Xjq24cWgfWCrH49Rpc2sQD
    W2L08Vqy2AvQAot1w1TfDDigSBxtv000z0cvwHzCFCRvMb62Hv//JAJnakrnhuT04JF0
    YAHbE+GX3rkPy0Liy9OFBjE5W+No3CnVuvOYXZanqboiRX96zclETWaiYjfF9b5FITwv
    hhGB5Beaw44FC1guUlRti2UCBt9DyVKqGhCFaKai5WhQHEGYStTTfSc3SEb+F3vjJ61g
    pae76U8BBQJPDlcHv6+fA7AVlAhcHZz6hIfkvn4Nen12tjsh8jZPD+KgO7B8/K8kfeKo
    QWuQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476800;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=GK7N2MOyox1GZnG3AL2tR1Ewc0zBmG+Z3i65vfofjj8=;
    b=FIXPI6vlMVLvD8Das9RnszWoNirfj3Zk1KwsWh+asTfJf/7bE+ZWJezWbNHiscpU7e
    VPmWsikIn66rVBoWteDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DK0boJ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:20:00 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:05 +0100
Subject: [PATCH can-next v6 13/24] can: isotp: drop frames without N_PCI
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-13-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=1462;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=LYhMnjxLkp4GSFBqOYq8JM0V+jDBRht7Z3Taj+064o4=;
 b=BGazLQoZ7NMYEwV+BbxL0fXriQd+errVD8hVHtIo64UOSvyokdmLpuPt8ZkaJjAYYTUG7C3Py
 JAPvxOdz5EDDBDdGUIpJa7mtRG20mLyeLCcoOldvfbEBUqgXAVlmZgY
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
index bf2f29500ade..69923f590157 100644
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

