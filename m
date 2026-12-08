Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737352;
	b=TBqgdF6++NHk3rbELQGUSRQVjndNWYZp/W9hjBSpVSjAti9UrpoZEXi1DPZWkXMEAR6k
	 ccYtZuqqGHknIZlqWzUWULfhhNygAc4BG7JZvQiQULGt9Rm+uakdL9CYlDRKI0BzFOWWK
	 W2/0aSNXsYqhmqxueRriHyop0VRg18L+BBXFMcwybgrFuhOxHmayA/jJO6wp0+KiulY+z
	 PFd1eVEAb7AdyG1mRF2p9mkS9NBPFkdOSjZoiQHKua4reBlKS3kUeV9FbZLuYCG90C5wY
	 uldIsIxg7A3Uf8T29AGAAhzuKdmehuR5rXRoC4MLDGqc3wrgEneCHtVR+ZTSSh8j78A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737352;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=N2eJCEdTQjaDtvny20Jrew0GdQ/WRswZ+FqxAPNEbS4=;
	b=wvdsj2MOb802hoUj3Ak9CNBsPm1VMHgJCccVkLiemM78DtJTLf79TfLUEomg/hC1cUGV
	 nFBKnGIbKEgs6isvUSZqPVc+T8fP94r1bZcgrdrkYxarYbWgLMqcXFU20kyeZPLIOk9Bp
	 YvgWzlmvyFyrwKqzRGUyaNldO3pPA0dbv5mt0tQv+zgkJanhwoSXIQCbU8b0kZJJD4yrc
	 aFM+Pce6mOJizre8EzyuXesBixP9tJ36xeH8Ps2DMxkTrGYhO8B/L6lf5LNxKsPo0wR/j
	 IZTryTgYQSN/5LJGuDGvOXEIwi7REmfUXxB9e5H8rtBxRQlqLAbd0gb57BTD2ux4gAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=EQPU8csX;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LnIOutfe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D366F606A339
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D366F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=EQPU8csX;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LnIOutfe
ARC-Seal: i=1; a=rsa-sha256; t=1796737343; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Bj9VQICJYa43zcr04u8mfTif27al1WtWYN6ynA+XIV5r7zE8jcwiLJcSnuBqHmAhr+
    rhJidtwnTvO9Vx/iV923Aw+Jykkn49hNGhzELO4Q1CXxwHphudzbZyZeVJAXI/sUkmSj
    40DQCu/SVBH85v5fgGb/E+vFeVv+JRaipCs0PP/iUXsdG+PlYCdQrEUVHYviNgwzHA2E
    3nsWg2jsJcSLQOPtiHAIuy2K9hNjmxlPfaRTV4zySCKj8EE2XnMhwTFa1qdYd57Jpkan
    Sf90wVTJDjTgaNGPSni7ZEyrZ+1UD3OhhLrZ3CHsag22FwA3UpXAhwFQMZ08fwP7YD2m
    oFKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=N2eJCEdTQjaDtvny20Jrew0GdQ/WRswZ+FqxAPNEbS4=;
    b=OWRhh/9cxw0AJMzURpovEP7k475jBqwDtq9Ae5Mg75kUjMhchwb9AtCOxV5Z+6BFV8
    shqnUjy2sgmXOqwKvfmnCbV+ZswZyIK93Zp6llG7VkWfH+5AxrKyGSPkohoAO7OUjQeQ
    sv5LaGC+ewDaxotK8UC4lmbeJcmnsfyU2DREMm7R7dSvpFLR6HT+QUzdK3tQ7ov4f44u
    peibMt1HTw4fYurO120nVaLaYYBFQxXw8ynGIu8sJVVxr2sdwGZ20JVACVufo0grvp3x
    myDaXgHHuGyVH5J+hTyJkQ5bpPa2PdaIygtGSUL7W2LQremhADj17Q0cYK4QHmrf39O0
    VZ1g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=N2eJCEdTQjaDtvny20Jrew0GdQ/WRswZ+FqxAPNEbS4=;
    b=EQPU8csXMlh8f6dA/owe4vYMos6DhPQPcqdyPCybfH1R++LVuXF+Y4o7EgB9cnQsUY
    5dZqRxuAohCvEVwSl9KWGshQ1iY1SC8p8f9Ar6cmr1DwEOkgeqCtXj7PP0lTmezhBErD
    d9A9Eu8392gduCbkjQbOfSahPPt3uK0wPQWD7GddmwzfjAPJgUDlJxkugBOG0w+Fu1+z
    atJ0n6tG23bce/IGS+UpWd0ZXXalU52KbcPmpp+GEJvbrLFTgDLfD5Jr7rvU6FXDpGbg
    5AY++j7zNWVF2zgWOjVWStOj42otrYoSuOg7awZ35YOYBtzDwLf+96lvVmR/Y2v1H2g/
    fZ4Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737343;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=N2eJCEdTQjaDtvny20Jrew0GdQ/WRswZ+FqxAPNEbS4=;
    b=LnIOutfeem+qSoNlc1o0f5UqIlfNYSncPYNoudfBMpJeBXBhDmy5RW2y6xSWpb7qkT
    ULqgQQTVesKP9jISd2CA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgNwdV
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:23 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 08 Dec 2026 14:42:16 +0100
Subject: [PATCH can-next v8 13/24] can: isotp: drop frames without N_PCI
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
Message-Id: <20261208-getsockopt-memcg-isotp-v8-13-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=1073;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=u6uSXnLUZxA2H6VrrKMWJjlthpKs4ccQQHLrzK1deP0=;
 b=I4eDV8+cu8PuLNfIEvXkZoc3oLV3XrOgDUfnJdT6lNiuNm6C36CMGaJh46iJH1FNYzMz4WJu1
 5c4FufqyjtOAVlVYEHjIHlVG91PBAJbAukBNko71lTtk3MJQ1XNo4wt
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
index fffd33935f83..e662d4972d65 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -795,10 +795,14 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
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

