Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044939;
	b=jEzYrfETkhkC7fW7wgCPubOqDDO/zRHx9OdLwHjkPvclXJhebVMJvKrLDUAleHOcEWhz
	 trAuoxV76OU6WTt/OLNm+7YliUt/wQT/waF5rEV3Jg6qXUAX4up0MsSuG1Jmg+Saf/LdQ
	 DHqJ9j9vpQJOUCTd+Ass2IJwoP77C5fcx8rFCZyl0fVy8RT1XSL3w2yZDNSNtmvHCVRrd
	 Q+aRyzCRwVqqj8Af690v4aKZSmXQiWMFfl5QTfvEmK625qqd21QoigqP/FhzWFOSLE4RV
	 TugGnZ9cNWYKKUaGRTrZH1q5qAgZqvWef6qMnWyMp9k5tbbcfBTGgJr2Y2CBc3HZZ9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044939;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WOKbGg9aiBMLCBjDylUoqFV1PMjih5yUd/IQdlccGpM=;
	b=Hzifz8ZB+kiKF9cV7wIKbdtlTJDuwKHvw0RIr2stozEH/Pd8OVYLhiBpcBut5Y3QoeIY
	 3Zo9R/wi+y9e6D/G9x2K5OnResZfGQI8UZh8+eX1U61Rs/9dKFDzyfio9lHBrLjPyxfzY
	 igw4K2nTav4yU+n2m8vma5XrRR3Crw8ldMZthHwdzxKSxn/G5GS3ZcGNHdpZF3k4jkpIs
	 iPKzIovZmNaHZyG8M4d08kAOvrD3rFUvn06ZIJmZbGm4JkroEB9IC7y5jJxZ41umoa7pS
	 K8SpGO5DYMbfo+nVqdoEiBsy1R6Sgvhjsrqir/lmjn4ik4VI+8oxm8TjdD6aFlPadLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=oZGiErgi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lHlcVXKz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2C8606A68C
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2C8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=oZGiErgi;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lHlcVXKz
ARC-Seal: i=1; a=rsa-sha256; t=1796044931; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=GOAiE9fERFESRdCeG82KVqQ88KVM2lCWelGqCxB/3MRsEPYl1Iegei+IQOKfX071SZ
    c78P7j0pIgwA2sibBodOIBot8ri7XEObYAVSs6OLjPLR660D0lFKoCOmcz7gR0LPGilF
    PqL3sCr9ca7pAgcukSEo5XN3b+Ewdse2v1pWa5aM72yHkHn/tYZcyvc0ZF2OLyEBnzzo
    5oY0jg2jXRT54PZJP98lIgFULiZS5tj36XDzojBr7R3U69PSaCm0LVwror8ZQa7gFGJE
    4ZLif38DO4VlWjSqI2lP337JTO9GerkDDT1rYsJ2XPeCXcI4r5rapUvDhg0Ab5RNZ1FP
    o0mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=WOKbGg9aiBMLCBjDylUoqFV1PMjih5yUd/IQdlccGpM=;
    b=Il9BdK5FThNNKFiKsFTr2yISDlETvSdFmWWnKtH09YmX9KEzWSWxzrbOrsIzQhoSfO
    H8al7Da4mlUyfBZ7h4sTj4m75oVGmscktTxE/GkzvG4nZTudPt9+65Vi6AflO1F+eSfp
    1uSnGHv6dvL2MX4cip/UL0jg1aiDMkOY0lEa32aBvKNlsDH33MCZ4zEaqDmzISYaOWt/
    +1+93DyowzHs/DaG2fcmuH/mxe9S6JHNPznKlrjsl+TtQ74+eRjABQVBn5DFhtSHNSP3
    63TW++XC6oQh1C74ME+QRMGoUdKdi+YM+zzgtzjaJxHJ/g1OwNcVE2agj4TWvLqf8bKI
    bA/w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=WOKbGg9aiBMLCBjDylUoqFV1PMjih5yUd/IQdlccGpM=;
    b=oZGiErgiuhpmDNs0wxKv9kgF3b1+VEhK5LzzkZ1d0Uha9GFCrNgUOWn/jrzx5/kJIz
    jEWQYgXHBDwVCHrHcqKl9qxSTnEnMWEDwVrXBjyGHYjGG6gsOpkXwojPkvkQSSsXmD2u
    aIeuQzMN+oe7zGdt+gQk7ylFaWq1ThE/6khylgkQNk49ET21a+nhI9BQk3vxdHhn/AUW
    r2Dw6t06DGuFjlZGGsYNMvOilXJftmKK9NYeKrHtkdl2JiLEjPgFHjdvAwKxnujFa6Zo
    ZYznfCigMqZuTWybEa599rIeFBEdWw8heLP54MuAZyIClB6z2277tY0yxppz/Zz/jbQY
    6wpw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044931;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=WOKbGg9aiBMLCBjDylUoqFV1PMjih5yUd/IQdlccGpM=;
    b=lHlcVXKzyIZudLLuaYRy7hGuFiUxeCFom0hiDozmimoKDWzoyVpYV930SAcL2LEqCp
    ZdAU4wePBUUMfE139fDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMB7Us
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:11 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:18 +0100
Subject: [PATCH can-next v3 15/23] can: isotp: check the data length of the
 last CF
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-15-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=1550;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=Wv8Iy87og7xw9YBzgkrjE88qggUrENhXQQY+WG/KalU=;
 b=q4W90qWtBs44Qq46/9c6i7RCrLUZfxFc+VUvKwyi3Anm47w7/s3NRsDNrJnzUIFlhSz4/kVi3
 69LBFfso5uQCbqkgUT8RJeXELc/VYy6cMw5ToptDiBnCm/lVRLJcn5v
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

A CF shorter than LL_DL is only allowed as last CF and therefore has to
carry all missing bytes of the PDU. But the missing bytes were compared
with the payload of a full CF. So a short CF without all missing bytes
was accepted and the reception continued with further CFs.

Drop a short CF when the missing PDU bytes exceed its possible payload
(cf->len - ae - N_PCI_SZ). Padding is still possible as it only
increases cf->len. isotp_rcv() ensures cf->len >= ae + N_PCI_SZ, so
the payload size can not underflow.

As only CFs from a non-compliant sender are affected and the copied CF
data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index d534f6f9aa21..8246527f9466 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -672,12 +672,14 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	if (cf->len > so->rx.ll_dl)
 		return 1;
 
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
 
 	if (READ_ONCE(so->rx.state) != ISOTP_WAIT_DATA)
 		return 0;

-- 
2.53.0

