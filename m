Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298967;
	b=ksrvdP6xIav+/GNXdVbXBKE2B/Qk++8D91592ZZml59L58cjTli/Br1QLfWBtNS/76kZ
	 mmQ/5j3Mefg0Et/EP5n+lVtiu/K9adOUU0lqSDsse1guOrDlLorENUrbDA0m9zP8vV4uH
	 Qb/TMv0zozBDZNDlzlsrC8Ae5TRZQBQ0eRFlJzLwdrUS++i9shQziUIYKYIgQ1X1RYCK9
	 9sHYMA9gdC17SHrKJcHEDMM7wmP4KNUMP38j1qwkbk0qIA0/ES5E0MNIc2O+gB9+G7vVZ
	 5QyJH8sJYYOfzeeC/zIW1wW3HU7M4vgO8ELInrif0ZjG2aiS36RF/NsQdaHgRN68H4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298967;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iSCWlVw5PmHdYe4BXQGQD7QNugGWc+2jcoUWFntQE/Q=;
	b=AjBWBCOlNOxH/Cs6ubXrr5AHNbhBqt/rQ3lE3Zy6CwnxS53qkiA6XdwI2O0vPNWlDpwk
	 AEZFXGHY+mXtS2Ct5h8gkOC7P3fGBMy38+qwfX0PvSBwQG753lUKRf0F5Yto6z1Z+ZHLm
	 VEKTYQHoYumfYDd4a8EbdXRfRNMI2onxpt7WYcupyuFUNPXH1iXiTtwvhpvVF6y74XjP2
	 bct+MhuEBDDdoBQ7V1sqAhBx0CekNB6u4jOoQVq03RIsUuayJO8IgXwGmRoTqhoRS7rV2
	 pmItOPC3tBz7jdBSfsJKnNFihCt2moiwP3FFcNDM8PsBIs/Ve/t7kH11z5hbhsXKPyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=RCIM82di;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ceCJFaTW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A352B606A681
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A352B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=RCIM82di;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ceCJFaTW
ARC-Seal: i=1; a=rsa-sha256; t=1796298959; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=nHFQHgo4yGGqehwEl6ltv7ILDJaD8fMzZyniPHj9sp1WPQQTNHJUxTaYGl6Nzjl0Gm
    iglUz6R4xFJV+FABvUbE6anjfABBm0H7zxN/4WEKmQVTMhCUf+H4pbzoAi9EgM0uR7q8
    iUDOooMIZxNtnTI6m0+7gsdmCI2S/HTD1uYI+ihjJvVDwqAt1Mt50enByQaPzjs9kH1S
    UocU3fnK5ZjSmTBky1wYfpmjqd+957X2rrpuHXNL7qIdkno5Q3ti/tJNQxqY98qnPYkf
    CTdbpp3x56SGQJlzRUnUYsLUXY8fAXAxx+Am2TWrEcmDGySR3WqpMlVs/yHp4y+UhpnP
    GM+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iSCWlVw5PmHdYe4BXQGQD7QNugGWc+2jcoUWFntQE/Q=;
    b=q76nhdH7gMuj5iUIZqoHIMG7TYQlSuhsbVQFnyo4mFU3PZyidRmGrDO+Z2sP2s6lH0
    9q9dLa/djkXMRKiOjZWmsFCT5Ixt28sGngzOD45FYAc7OgLGsUnDPe2u/tgV++tWmDg/
    7o6kqkJm8ierK9RyJnqF1kJ2OjvAdl9W1HNA8GrdKbzDAr/QULn6cJyeE5qKC5AI3LHP
    MwbFA25tKMT+ffylupCFkEE0+GG/Kkqw+5kcZATllxKxxI/o3m1xSXnPMRAy9p4zyoQd
    MM3kqInA42Wxi0xbU9JIzVj4lu1BfSwK4h8GJ7LfAq3wYCFBc/dPB6P3zu8u7MwflCDq
    eVNg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iSCWlVw5PmHdYe4BXQGQD7QNugGWc+2jcoUWFntQE/Q=;
    b=RCIM82diLHAwSjYyywHK5ANyHdVig4mMZvvaSRsHV8wTkIWWOc4fR5j/likn9XXMlC
    kg8+20fSLX7WSdtYWwCcLgZEqW/agl+/KadZ/xhfx3oY3XKANCq5scS0g6ws5swrfLZu
    Qx0tSQtytdBZH5zL75koeOxMHBnRBoNUMjJjWhY/zj9OKLFP9Ft8aJDsCee3VCxfPV3d
    X/zUyloXa0dfGKcplSkEsKT7Fi5k2S+VlbQ52NS/Vwb+8+rCSJIRkyEYDdKByIbg4pTe
    P3LwvZulLZGBLJ0HA0dRX9LYwJnZx7Wm8MmpJAo/iCKTmu6Kv2L+xkraKtdT0sSymu35
    j1iQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298959;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=iSCWlVw5PmHdYe4BXQGQD7QNugGWc+2jcoUWFntQE/Q=;
    b=ceCJFaTW6q0FNUNgBUQHV6UcS0r8xzcn1OhyS5aDZldRaZicu94mIhimsClNjPukeX
    497xR8SbDAqF28dI0DCw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtxSR2
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:56:03 +0100
Subject: [PATCH can-next v5 13/24] can: isotp: drop frames without N_PCI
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-13-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=1462;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=v3c119bQ4LPmKC3O8Zco9i3Qcjqj0PPIBpIl6A5pppk=;
 b=bH672dagA6fLtoG6vzPixou47JWbPkGnit/jyXrFMPep4XTiebDCMAww+wrjS+1NFJfkiHZCp
 yuq66cQj8IgAQt7TAET0j3uQ+Oil6cYy8OnANVP2kr8WHYJZqMC/dFP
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
index ba21d94f514f..7237d7875ad4 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -788,10 +788,14 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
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

