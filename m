Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025830;
	b=QFkmEJP7ACC+Yq4oDGke7SPFO3/jWM5RTDIBkCEyy7qjwlkGgggosrRWkD8Tg6PqGDVr
	 ipeCNX4H4rUe69gmp3YcYqNiR9ygtir/zpKzBJ28cyVmCXnlX/XPD7rdYcd+/rpju4tXt
	 Fib1lrviOHTTHgxwlondxhfgZuaiEMo+AbiVze0DLHuHw542rl9yhqfz2KMcOxzJUn8Wd
	 AryVnMqJqoecTFO5Evz5oZ7aNRNq1MwiE53Wy6hQ9sBNgGgfpa1qVtGQ43mTGq9AKIEpc
	 K7vIVjM6BEvHDYHobbUB+fzYFicEA+b7AtS0C8QR6mSBqIgpC7oIJEHt48eUsMYoxTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025830;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mjATuzLq1WsyExsRdHn5qmr9XQ4jRQE7CLfNh4DDNUc=;
	b=Sgt7P+g5jpO1I7AYMV0xSwibGfAS2TyvxIJoXlttHQguJog3WrKY+cY8WLROvYQyidiA
	 n1+xdeS87mgt59xuKNZXAcDoq4DhYufBLoAW9C0Padw4zQNtA3m+jqkDhIC9bN2Qdtr6p
	 kUyvto+I666dbVmT8DrlU5Ki4u2xfvmsnaqB01/FKKz/T5gkYiuqP2bTqBq2QK3Q8sguP
	 8YDRtuZffZxOEBIEqk58VXcFJwCWniPh3VWsHfZ5ABYhHIiOTevPqQIOJYB0yovURQnw7
	 9SqH3I6jPiU4jHer18N3Pg4eE5Xp33ONF12t5O2FkBUxLc00KQRgZpWox7QK9Uh+ebw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=W1ZnGnW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A08B606A33A
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 08:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A08B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=W1ZnGnW+
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 75CBB205ACC;
	Mon, 30 Nov 2026 09:03:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mjATuzLq1WsyExsRdHn5qmr9XQ4jRQE7CLfNh4DDNUc=;
	b=W1ZnGnW+CLCIGC9yUSIFqsnT7PtP0gj0FwQLgPm2VhmPYpWa+9DSyw7armAX394bCsPtHI
	WjBtYmjfpLlgkQXSwMcrrR3IdZTeKCOhuSgIx6qDGhn7to9npPVLbhfKebeQfd+NYlIUkq
	Pml3B4Wxx3j37Fm6QdC9LsJJ+2J5ckxJDd/R8VnTTEAm0hmqReflc5JYlZelJLCqoCKy+Q
	IPqZIW+r6vfH8eUCpHzzwYZrEbwLkSWydU5MHvd0ugeXbarBLWCxmJ5cnPJlkMT67+4lZ8
	jM++2z1XrS4ZL0+1zjuUQqQ0nKCBCR4fmBGfNa4gPcuy5cWYXOGCMjTe1DaRuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mjATuzLq1WsyExsRdHn5qmr9XQ4jRQE7CLfNh4DDNUc=;
	b=JcUgEMJtRZSSAZj+SbeeFcNhKEZLGmqEjPVcefxsOpVb+zd04/p7Ho7OYp7kRMfQKu7bd7
	/fOXaba31SebsyX7QzEnBPzt2oh7+S2Orp7K9IclDaWBW7oNmNPoczzv6zxYRyy7wYuECy
	drP7Hn43/gwt8Yyb9HSqXdK8EiHZnWcTVogGw1ofOoZx/graodo6QOcgvJFiOp2/Bb21sr
	V667fpI8/Oy29Cs1hy5LpDbgzPJePmR57Wz4KG5dEQWog/hBRMs3L0Z25v9vWE0SBDO5B4
	zYnBClB1gVoyRGCKSdArmLxPRwfZ8HKS4WpfP5wzWJNdK9HTkw9COGYmZiqJ2A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796025826; a=rsa-sha256;
	cv=none;
	b=Nky1UQjqIWE5UISWerUAVFJhtD9FUSgpvE9a7XjTkbp8JLb3M0tyNUs+G3n+bFB2GzQF9H
	+Fkk6G3gGIC2TAAN5kHxMq6g6FacxUnyVGxLRuvQIPW9gnXebdV7FWumCpBfeuVrht+skG
	2jumhOTg5QglusJ3H2VLBe6M7sweq8Psb4vQLFuMdM4dcoKanYAGa97mhaSVx9+dYU/L8g
	g65tnogMzt0CeiBZWYqLpSw8DVcBqPY/037vlbc3JpMSu83zG/zEsPayOzbQuMRxTKj9jU
	7o1xLAFEX36U0LWU91dI57T9iXfQtn3btFOqVUCzqIegbuUsx0vLOZy70zyIHg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 09:03:38 +0100
Subject: [PATCH can-next v12 9/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): emit error message on invalid channel
 instead of disconnecting interfaces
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
Message-Id: <20261130-gs_usb-fixes-v12-9-9ba1f84c179a@pengutronix.de>
References: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1351; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=yRVSH2gKvuiAY2DiFvpJWTKREZXP75T2sbdhwRxmXUQ=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjm1b1n5V7uwD499zTTQ7bfzjM/luz8nK/5fHteEueT6
 hfPZ3qHdZSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiU/cw/K9UanRQ4kv1uL4l
 8txa1aNn72RHrD0fK6V22aGXT6fokCLDHx71pLPeqva8unetjuqv99q0L6dE5fB3a/F7OyzvJjY
 o8AIA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

If the USB device sends an invalid channel, consider this a firmware glitch
and don't detach all network interfaces of the USB device silently.
Instead, display an error message and resubmit the URB.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 10769296c6e0..ba9af90036b8 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -666,8 +666,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	}
 
 	/* device reports out of range channel id */
-	if (hf->channel >= parent->channel_cnt)
-		goto device_detach;
+	if (hf->channel >= parent->channel_cnt) {
+		dev_err_ratelimited(&parent->udev->dev,
+				    "channel number out of range (channel=%u, channel_cnt=%u)\n",
+				    hf->channel, parent->channel_cnt);
+
+		goto resubmit_urb;
+	}
 
 	dev = parent->canch[hf->channel];
 
@@ -792,7 +797,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 	/* USB failure take down all interfaces */
 	if (rc == -ENODEV) {
-device_detach:
 		for (rc = 0; rc < parent->channel_cnt; rc++) {
 			if (parent->canch[rc])
 				netif_device_detach(parent->canch[rc]->netdev);

-- 
2.53.0

