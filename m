Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644948;
	b=Cta26e3ipYiOib5hjrJlat4IJ3zpZzNwx2JBZLkg4wpELJGkxXV8fM+8p4ZKiKTeDSG7
	 fCocRRmV51T0QpwalcQM7l+bqHwHREWJH35gXzoabfPMubUHfvQrKHjT2IQzrkh95728R
	 VQtRdqQ2YdNNrT7Lt7rEgs5UKYMyddZK1deoJ+KbZmZSiM+jhuslvCJUFTmuMTf7PvVS0
	 1r+iFwM74UA3VFfYDT7NfbRu4DxKlxL2LomhYBJaxMXS37RrwOxVkPoH/jjEXlmy9BOIp
	 /wN0qppamBklggpim5/w2Qqax+tJHAaFRAHLndUnWbIQP79CICIUnR/LCzodOLzDdYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644948;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lBsdwv75+MWbdRnjl8XACZ8rEpqfj0yBqIwQtpjryH8=;
	b=X1DjeAnId4EG1dK+CY1h0LOxeic+OE/4uYU7ff4Z2jY5gPSZtFBtc5d2MyaicrntLg6n
	 /AfVrjaDVSHIjXedXfAyTB8mIzNDWHEDr23x5G6RF03Xli7zfIvesMbA84a5kSo8D/pCX
	 LlnyQvEsQlBuomR/iwAXNgbNHib3Vxecg3x+v7pazdQoRIzE8JUyoyUEjs+cqvfGCemry
	 //XXLU/JaLauyTAcQSMVde3ewQ9M9H/x2rJbmCaHlhC2FXiuPT7XpoJ4VHMChjb20LWjZ
	 4lt6fkzKOvuxOhS6o/G65GlxRHsZECGDA6yYOl8czM8sKG5V7YgTcUk7HcIrDdZeOIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZcdQBeI1;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=BqFTN94v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BF4606A321
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75BF4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZcdQBeI1;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=BqFTN94v
ARC-Seal: i=1; a=rsa-sha256; t=1796644944; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=qf8COYfJBXKeBAoprI7R1uUeSssxPWpAzCmTYunNYHReoDz/dWYpGnW3cUbPHVgce6
    cj48lqXfazYefu6zFHbEFLDEvabAuiSNoR7ok+5Lqi1v08bVPs//8Zi69bB23e6raXea
    6Ej5tTesQN+5H+kUPozwnNvmw4thoQU2L3mQqPuN9n5jWYUuEqLzbdrL13ksR/aCJku6
    11+eI6j0xly8Tog8XsUacPlTFVqJSqk98WN7MHAlcnRb8Zal9Aut/OldIESo404fhAZB
    O2xDKzgI+mGGnz02pkVHIhXdzaL7ZD6PKXm7bG+DNx0ry+3mACYeSeEwyejEeZ04ZfWa
    RlPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lBsdwv75+MWbdRnjl8XACZ8rEpqfj0yBqIwQtpjryH8=;
    b=jRNe/c2yBgR+v7oQpytdiEEhUTtEDy2zj9x9Mb7M3+V72mfigQXBMZi/Uao90gADZy
    vDcY7Gpl5riLM3jR+4jBVo81BPDrR9LjIrO2He8IhoKpW1Nlu5E4kqsMH/qV+I1SRrKe
    rKvEpr8GOZyxwZ5AJHCSg4CK/pw3tFgBf9IpWOspxS9SuXUU6bYVPvf5o9B7CccvC/UO
    xyxV6fUzwWlkO9Pw/aVPuKDQki8pWUo673jq6o+7uvLZxrbxJ75+Ap4uPhlRbiGQwgYV
    kcXxCZz37efQYM01QqC/MTtU4qJvH+9JhQrRNMGuT//NPgL4b0w2UGdW+zgLYY4nBviA
    cMuQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lBsdwv75+MWbdRnjl8XACZ8rEpqfj0yBqIwQtpjryH8=;
    b=ZcdQBeI1j+ocbfzE5JnNS+In0e4DxuEkLDY/iXD4pb1BshNhM6dI/KAFe3NjYXCIQn
    4z5P2X8QB8vjV2TPSZ1SjBI4CEaHBmx6kyeqMOIYnOrRMn1KYBernuLzeeNaIy4VzW64
    0rDVc/NlSdKWST33vIXruvzdgkhOE9ZTYPJXjK4UelQOx7idGrZaqzKNH6DFh6342vAZ
    2qcPhq5WGm8sxCMuC54hSSshmQvc7Y16TF5KpAgGoLJ5GKCgQ2aiJfA6Yz94umyzaKUN
    a1sC6jK3pw1PSa+ssamxWRfTsRab/Zoi/Zyy8ppBJ3J26k+BriP5qvSm6IwbE6ygmVh+
    x1zw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lBsdwv75+MWbdRnjl8XACZ8rEpqfj0yBqIwQtpjryH8=;
    b=BqFTN94vuwAfFx1XkRZmLWvY7rSqPhspoMJ7jc4JRcCsEN51zkkmSQq4lnxJb4qgJ6
    j1mqTcS6JVfLDucR00Aw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2OoFZ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:31 +0100
Subject: [PATCH can-next v7 15/24] can: isotp: check the minimum FF_DL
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-15-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=2398;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=WQgWasnH51KudP1iItfk3tq23KrOtbJGqHh9Qv5PP4E=;
 b=5CVAOWWZhjtZUwUvQ6D3poP+QAmNFPda2dL8SbDymXDUrNt5JkhjF3BiVJO652yJFfo6+vuGl
 RhjAtYS5WvmAvUKZ7PnVRKsjRV74dWsk1qvHRq14mbB6LnPdT5XkTft
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

ISO 15765-2 requires FF_DL >= FF_DLmin: a PDU that fits into a SF must
not be segmented.

The rx check in isotp_rcv_ff() added a SF_DL escape offset for LL_DL > 8
on the wrong side and only rejected FF_DL < LL_DL - ae - off - ff_pci_sz.
So it did not even ensure that a CF is needed. It accepted FFs whose
FF_DL fits into the FF itself (e.g. FF_DL 6 for LL_DL 8, FF_DL 61 and 62
for LL_DL 64), where the receiver sent a FC and waited for a CF that is
never sent. And it accepted FFs whose FF_DL fits into a SF (e.g. FF_DL 7
for LL_DL 8), which a compliant sender never sends.

Check the FF_DL against the maximum SF_DL of the sender LL_DL like
isotp_sendmsg() does on the tx path, so that both kinds of FFs are
ignored. As only FF_DL is on the left side the check does not wrap
around for FF_DL values close to 2^32.

As only FFs that do not comply with ISO 15765-2 are affected and the
copied FF data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 99835bd96cb0..a9fc1de3500b 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -595,12 +595,12 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
 }
 
 static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 {
 	struct isotp_sock *so = isotp_sk(sk);
+	unsigned int sf_max;
 	int i;
-	int off;
 	int ff_pci_sz;
 
 	hrtimer_cancel(&so->rxtimer);
 	WRITE_ONCE(so->rx.state, ISOTP_IDLE);
 
@@ -629,14 +629,17 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		/* unneeded escape sequence => ignore PDU according to spec */
 		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
 			return 1;
 	}
 
-	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
-	off = (so->rx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
+	/* the PDU must not fit into a SF (FF_DLmin) */
+	if (so->rx.ll_dl == CAN_MAX_DLEN)
+		sf_max = CAN_MAX_DLEN - SF_PCI_SZ4 - ae;
+	else
+		sf_max = so->rx.ll_dl - SF_PCI_SZ8 - ae;
 
-	if (so->rx.len + ae + off + ff_pci_sz < so->rx.ll_dl)
+	if (so->rx.len <= sf_max)
 		return 1;
 
 	/* PDU size > default => try max_pdu_size
 	 *
 	 * This buffer is not accounted to a memory cgroup: In softirq

-- 
2.53.0

