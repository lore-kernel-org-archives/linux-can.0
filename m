Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030410;
	b=LUx2Na/VJMczWwc+duaCwP5KLwwbYdwcplqEa/HRHiklUUeLPu6S3indzakk2ZMaGtVC
	 cVS22KO4mRneULZJ4ZzZvVZXsbFgsHhAnZImYHAyf6r6bvz6aRsFDlmmlLxHhk2Q2sM9b
	 Owq0zI5QbNQ9bRCrEDbztRuAf96pebRUOkdhC5GD5fGhqnuXAzeWaxHZjfiiWoo/0YL+E
	 9N0ISuwDcxUoQOvgBY5N9ReYQhScFS5+y1XDWJdzoh92sewSCI5zXhvBhldWeSrD9yFHE
	 0WuGylFEyXaEDc1bBbqgcEb04r7AS9mGbcxf/hwp9F2l5sLhNHCbcXXLw+peLk5rXug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030410;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=htY8NivMKHwmmLkF4HHtfFGO/I8iwQopn8AOBIYJskE=;
	b=Ag1b8ZtRd1aNg0MWjfVTrV7hff7FszbDchTS5ayQxngIGRa25Su5puUw0KFYjh0MIOTg
	 zR3ncsJ4iuL/1wQ8hXBcpbnW2h3TkGBclLSq7sVwFWOsvAQGbLnTTiiJ3ShCo+CMKRxqf
	 On6Fv9XuY8SspIhnKTxI5h9SErhdmZTHARRtsCoEEQaVGTp+DY79Um1+4mLYDUh5R7+hL
	 SO1k1VRQ3Mn9aIrVYlFb8+sgn9HPrCx4P1r50aYq0eGqXwckuUUqadCtlrbdqz9yTRuyi
	 ih2rNLnWpQ/Mis7zL0Sd7kKjhfL6icOVC4GIzhxwJVGdVCq2kEOK85vHd8CX3jMEO3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dWB6TYj6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB745606A693;
	Mon, 30 Nov 2026 09:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB745606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dWB6TYj6
Received: from pengutronix.de (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 407A4205B0A;
	Mon, 30 Nov 2026 10:20:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030407;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=htY8NivMKHwmmLkF4HHtfFGO/I8iwQopn8AOBIYJskE=;
	b=dWB6TYj6D/2ET8JZhO5khmclKDY6zIjf5MJMxQGaAN7hY5z7X6p8XA3EEU66XiJD3I9WiN
	sFByIt+zsB4VTtv5a8XUbyW040N7N418fyaKiFlKWQc42YsChpyoxMaNs3o2XPXjsaYxph
	WXvj8FjnALASpzpk53YhetDvI2EgPIWMQVn5Eiz4gGG9C8wk7T0TtpIdihKJWnrVrlCbCe
	AlW1Q7bw9KWl4AupN6YL5kMEf8Pnx+1mRrdZLfCsAUZ3JZ/npDFLHFksvORPrrBsBQhocL
	ZtnX6VYsyAjPoz0WZ2RGvs6YFDj3yh/E/UIrwL4EasCM92dkGsoTYi4e2E3/Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030407;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=htY8NivMKHwmmLkF4HHtfFGO/I8iwQopn8AOBIYJskE=;
	b=D+CeQH9gD8iK6jWP9F001BGZDpRhglpR+GT+6MmqYWkvyM208CeVI7h0u953CL1whSP6dQ
	5qfoP5dzKRfD8ps+75TSn0gc/6kTyYeHfnk6UqV2Dko+4O21TX6HeMBWTiEfmmzvHMx4sh
	v8kYUuGT1lCX6aAy+eFp8aRDWJzuJXs5YHwYXSfRA648kW3NWeMkBECH/MMdOL50t1wWTQ
	PQ0boRv1+/4ipGVktJ6/mUP/N1r/vNjc9+EZ3W3cius2eGljoew1BCLffmoeQBeRpSgmTc
	zE+VlVeZmyDEt9eIWZ8iNjsN0xCMXzWNulu4aIk06HOxwV6rU3uXbrhJmBOIrA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796030407; a=rsa-sha256;
	cv=none;
	b=JyofudWfkDIrfjkLwxKzpYRNZ+6gUNB0p1L4TfwiCnRvgLGuqMQA38OrHtW/af8FEGunBF
	tPzGArPAFVtw/9WyhQWn/mg3KgTNBsELz41lW9orWUXoUkOgK4bgk9jhinRNgJu3kpKPRL
	/aeHaISHDP1bBor0DKRrLJqsMD2yohn8zsVsVFbRDkSSE+//8oofqKoa3ytXnZXek9/YoI
	X7ViCjHIihI3Dx+JEtxZx9MxomUIxUcGNKmu7TtyC3j69ajpRCGv1WlXAu5jgSCBho8pDg
	u1TW74yM3rlCGmp47KtN6WtvML2KRyvvChzyIEfnMG+GNddsEnsDhW3DfvEASg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 9/9] can: gs_usb: gs_usb_receive_bulk_callback(): emit error message on invalid channel instead of disconnecting interfaces
Date: Mon, 30 Nov 2026 10:15:35 +0100
Message-ID: <20261130092003.1946901-10-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130092003.1946901-1-mkl@pengutronix.de>
References: <20261130092003.1946901-1-mkl@pengutronix.de>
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

If the USB device sends an invalid channel, consider this a firmware glitch
and don't detach all network interfaces of the USB device silently.
Instead, display an error message and resubmit the URB.

Link: https://patch.msgid.link/20261130-gs_usb-fixes-v12-9-9ba1f84c179a@pengutronix.de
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

