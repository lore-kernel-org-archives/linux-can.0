Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796895142;
	b=cZ8Mic+AsUfvfQWs7TuDr0KzJQFW4ziPDDJJKKwFCpcUCmKSmE/ojDQbbzPL6c1Ps/rt
	 kNo1+66dR4NxDvpwk378kYAsAcKjFLdL4gtTtIZWjY+h7omxxlfOQdedX1w+K+0vs9Sp/
	 fYqrr3/VRrl+c1H2Pf7nO/MLjbQcn26/Te+KHIRFSLz7V3kcj/7/HV3uevcjKHvTHekX5
	 hQlmz3E/Y5BR1Ohp+0lKFY8DqH3JAmdAbhWH9Bcz0PArFWp2u/lJlLPT0z9YA6iy0xwBg
	 eHnxIbU7lfLDH4mCcLQYe+a+NVgnfTKLWiRDBy5owVVuORFS0/n4nNXlFTleFf7hGiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895142;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vp3tTdfX3j2xCLM0VoS4dUi4SoRi4QIzPqP0HS/CwyE=;
	b=Mp9etK/zmnOwh9HLdDTMoZF9Y26yws0HQoOyo2Xd7RnuKOgVyBbxLiEv2oybH2C8BfQg
	 YlhIrDD6AXvCqZnh4h1lm4I0kUAWEmlc4hU++VNk8CTmvLyO6/ZqeiVfSwrb6Q2ZpjZ+6
	 Tevja/5+g+IQDN6bmSepguILL66F+WbKib9jOLRaRAVPBGEMk6roJrQABhVgiBx1CmM2u
	 WJnSgJq09V06Q3apHA42AQIY9GoYpLMynPmlJcZuMembgOXlySRhorqswfG/LJi/J8ZOy
	 Q5ev7ZTBi47YgvKQbJ7Rq05P3RbI9ayNtBozIxgnh/HOT4IHmxN5JevHHNqMbUThHsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QLWA7po6;
	arc=fail smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5441860A2638;
	Thu, 10 Dec 2026 09:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5441860A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QLWA7po6
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8EE08200F45;
	Thu, 10 Dec 2026 10:32:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Vp3tTdfX3j2xCLM0VoS4dUi4SoRi4QIzPqP0HS/CwyE=;
	b=QLWA7po6ygsN/xxNVC4dp3wrMCdBu8yNhR7N9Gzft78vAEUeSYZ5RryZkToFAjucQ5OKSc
	ZOu165Lp6pz4K5z7kqgoc3PH9nL8db3j9X7ER5jO++PAQoeAKnnG5F1f991Shtl/wuieZK
	fNPQ0Wcbh/NlntuYMc5oT4AiVSpBbqeWjLPOqqvJm9xPEII1otXGq3N+GmEA6uYotT2sEG
	+52MTI22Pxuw7PW54U8FNanUyCWa8Yo1ZBcoSDwd08mxhdOWc7oeZ3jECJOBWFqCy2hcSB
	V6KeRUOgU6p7zZAgnUE/Pcl6j6u4hNf6Get4zpzoyD0M/sQxDUETUMRL4TmeNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Vp3tTdfX3j2xCLM0VoS4dUi4SoRi4QIzPqP0HS/CwyE=;
	b=GJIISH2Sxf6MZKeH4eKl9q2PiBHpUAthRXUdT+srxhupekCNNG8yb6vqLV1ZY8n13LLOGC
	WZ3CueW65B98n//39EeNyds13IsLjEPlMh0ZmufrhaWkTB7xtFLiK3dCSSMjBTa7vk9zQ6
	JjcNha89mhO97LVRoeQfjSkbzUffL/YWFKZvJEIbOymn/81pQXFuQ3g7cvetvMXaqoOEzf
	fQRpnLi+WeIO+/olX4QCItyWSIqTLJtkoOnug7x+IsRvD5bbXlFGJ+P6yWVtgLryM/Im0N
	fYIEbV42hDLFDAXLF/vMrrJt1P1eO660SNA88i+1281b/uZKW32fuXkpdDz4VA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895138; a=rsa-sha256;
	cv=none;
	b=NKgnIRlaCa+j9LnXamT0F10jhp8Tevz7I47kpEKeFIeLypvEVJeo5DWCkTCrxXjvW3jvTQ
	G589V4GCyxqV4BSGdMdyo9IUP7MEatLZ+8a3DUr+KRx/BW5w7bpSvVODV79MQpPIT2mDUl
	1WN9wQDEbd630+TBz3D7PkW1vE55a7qLqi6KDlmW4zLIlNu/1NZasXN3W3DEG/qraarb5s
	OdZkM2GXgkkb5NiEbWejiBW/HOY1+xJuYW5D1CrJpPxcfRmdH+RlT4GRX28xwG/tCAxhDD
	jCSVsxgqCwowpPCaf6FKW452niN9W+yvZhtXXDYE5zTqT728t5Ai3ZT47cNTaw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 25/33] can: isotp: check the data length of the last CF
Date: Thu, 10 Dec 2026 10:27:57 +0100
Message-ID: <20261210093211.3771009-26-mkl@pengutronix.de>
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

A CF shorter than LL_DL is only allowed as last CF and therefore has to
carry all missing bytes of the PDU. But the missing bytes were compared
with the payload of a full CF. So a short CF without all missing bytes
was accepted and the reception continued with further CFs.

Drop a short CF when the missing PDU bytes exceed its possible payload
(cf->len - ae - N_PCI_SZ). Padding is still possible as it only
increases cf->len. isotp_rcv() ensures cf->len >= ae + N_PCI_SZ, so
the payload size can not underflow.

As only CFs that do not comply with ISO 15765-2 are affected and the
copied CF data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-16-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 3acbb806ebc5..66331b65819a 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -693,8 +693,10 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
 	/* CFs have usually the LL_DL length */
 	if (cf->len < so->rx.ll_dl) {
-		/* this is only allowed for the last CF */
-		if (so->rx.len - so->rx.idx > so->rx.ll_dl - ae - N_PCI_SZ)
+		/* only the last CF may be shorter: drop it when the
+		 * missing PDU bytes exceed its possible payload
+		 */
+		if (so->rx.len - so->rx.idx > cf->len - ae - N_PCI_SZ)
 			return 1;
 	}
 
-- 
2.53.0

