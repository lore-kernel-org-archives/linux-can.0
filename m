Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007224;
	b=3Y7E6CnP2Zmp9C6jZJ+coBiy3jJkyXtV86hLtucINYlQSBvMM5BPN0cn/MuKU7w1kH2V
	 F6HeaPWms5qdLhrOZWJaFLQuN4728ve41PieffYukgBKxm1fQYL5/Oo7KHL8XEMsdm07E
	 XWcz3xfyeDoQDCXe/cUrKPX30Ukr/vHlL0jIOAtOqVl6nuPuqn182sGWq/j94pqxZp/gB
	 bPZEsNOe7YUVWeVnBKAWSKeBmFPtDlUC5JPRDs0VKBbn7EeOKeWGR+ASkx9nlOqciqIOo
	 B99b8WZW7CyR8nsK/oyfQK7zYuh/lS6uvGnyta9rdoL8qLliUe3U17aKvu5Zd1WS1Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007224;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2TexLMZxLwo4UlW3FpYxdeff9op17RPxEMo/f1a4hkw=;
	b=OKtvfShkqC6HyvOeT23S5/bhnDTaAQApGVjkyg9qgfBHYObqpHZXUJzxH0qHBmHblhyg
	 Mi1kmPtzwmJz3Hmf4UluRVA+g9cOTWcANmdRy5AZWIUn1MnTKuG1jPM1FNkac32HVU5mk
	 w+scfdu7MhDd6JrEqlTF36yPZoV6KvJ+6W33TYRYkcbbtJbaIlbpKWTeuKb5laCCl5lwH
	 Q5E+clU8VGSSr2lt7Q0zjRb8YMSvltWyuljn4YnGTi/40HtHz3ajPg1O2v+UuZQ6/pwQB
	 SMq9+ovGsh42cLCWwSWsHvWz3KgiD1DEtK1xfmENB7WoDkiTWAjFqpFFZMOpLKC4ZaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bzm8oQMK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB3D606A6A6;
	Fri, 11 Dec 2026 16:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB3D606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bzm8oQMK
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DA7AE202965;
	Fri, 11 Dec 2026 17:40:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007218;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2TexLMZxLwo4UlW3FpYxdeff9op17RPxEMo/f1a4hkw=;
	b=bzm8oQMKajrvyyTh8WsZ+u1sLLHUdGqe9heR4ixIm4qC8MD64j8U0eYEcKFgMtfSzx8oRK
	w8E6fxz17XjBxS77ark6FbDl1RZkvorg0oj5brIRYn1blyFzUu/fDFHV/iLRLRTkZ2v8EK
	qAHZ2k+ovXuwPPVLe6k+BJZcPdpj9KI0DnibiijtQ/S1wm3QUZGlc6zMRAbtijGMetToIO
	4BW3HxqbuFM8fBHr15yObJxitOq5oFE3Wi7V+JrE+4WWOBXaAR31AQRC1JpH+1GfE8FNsR
	zmN5ytHS++Tc/B8NcaBtqM8O/xIIckQXcMIO3GmbNQ51ztSRSZxKWKRD1buQCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007218;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2TexLMZxLwo4UlW3FpYxdeff9op17RPxEMo/f1a4hkw=;
	b=Udq8BbflsAdCGa4e1aoiMgjc4J6/1f71JSGEnRZ1n3Eq+J1QrDnefSrho1oPaRtfMQvpMn
	igdE55NY5WSUcIsHFT/1YtbRvsTGq6TA2GqzmiSjG2Sz3fPEnZLTK2B9GGHv4DI04qpbyG
	p9JT2tLBaHTXxu+LrYnvSVuLDdSCznScSbZqbovoGJ+ETgqRDjRjW4rb9ycQv5si2zQvuu
	U/ZBExsUdPxbvymSZirbplDjTSeYtEZ72esk2CcjZtW41vtlCMgs01showwywSDutSvFx3
	CzNVfBmsHVmK0wXWxI/Fzv/Gtz1uLz37nkurCnz9K2JE2X0NLHFS1kuekcIH2g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007218; a=rsa-sha256;
	cv=none;
	b=cM14gpGfNpCeokpcxrKujMjM5fr9fexm7y9hgRSeSfzhY82fQrd7QX/22PyNiLXDIIIeCZ
	X800GuOSv9cA88zO7rhUZbgVOE8zNYTxc+Vm2HXUEUIO/TSIU7eRw1m+47arxfQKpwB8wS
	bGvjLmaYXCiKdcSwqeEb43ggAEdnLkINshHAfeLvxcyPUy7+kzB7fuDEzFUquaBxIq783d
	qsT0Y49qogIHWUyOBoYAYXbFr5HizGG7Uv43bTGfyk8T8g3DF5VBUQQ68tYc4vht/KyrJP
	SzXdB5X1hLaaUDQMaSBvVzJgfO/N+TJOofvnRnIht0IRFqrJOr9y6ibbRklXvA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 03/15] can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
Date: Fri, 11 Dec 2026 17:36:33 +0100
Message-ID: <20261211164003.4117333-4-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211164003.4117333-1-mkl@pengutronix.de>
References: <20261211164003.4117333-1-mkl@pengutronix.de>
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

To improve code readability and structure consolidate the decoding and
validation of the struct gs_can from the host frame into a the new
function gs_usb_get_gs_can().

Let gs_usb_get_gs_can() only work on the actual header of the host frame,
return a struct gs_can pointer on success, or NULL on error. In case of an
error re-submit the URB.

Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-3-8ea2abd349a5@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 63 ++++++++++++++++++++++--------------
 1 file changed, 38 insertions(+), 25 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 464fd8bda72f..874f584635d7 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -267,7 +267,7 @@ struct canfd_quirk {
 #define GS_HOST_FRAME_ECHO_ID_RX 0xffffffff
 
 struct gs_host_frame {
-	struct_group(header,
+	struct_group_tagged(gs_host_frame_header, header,
 		u32 echo_id;
 		__le32 can_id;
 
@@ -637,6 +637,41 @@ gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_fram
 	return minimum_length;
 }
 
+static struct gs_can *
+gs_usb_get_gs_can(const struct gs_usb *parent,
+		  const struct gs_host_frame_header *header, u32 actual_length)
+{
+	const u32 minimum_length = sizeof(*header);
+
+	if (actual_length < minimum_length) {
+		dev_err_ratelimited(&parent->udev->dev,
+				    "short read (actual_length=%u, minimum_length=%u)\n",
+				    actual_length, minimum_length);
+
+		return NULL;
+	}
+
+	/* device reports out of range channel id */
+	if (header->channel >= parent->channel_cnt) {
+		dev_err_ratelimited(&parent->udev->dev,
+				    "channel number out of range (channel=%u, channel_cnt=%u)\n",
+				    header->channel, parent->channel_cnt);
+
+		return NULL;
+	}
+
+	struct gs_can *dev = parent->canch[header->channel];
+	const struct net_device *netdev = dev->netdev;
+
+	if (!netif_device_present(netdev))
+		return NULL;
+
+	if (!netif_running(netdev))
+		return NULL;
+
+	return dev;
+}
+
 static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
@@ -664,35 +699,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		return;
 	}
 
-	minimum_length = sizeof(hf->header);
-	if (urb->actual_length < minimum_length) {
-		dev_err_ratelimited(&parent->udev->dev,
-				    "short read (actual_length=%u, minimum_length=%u)\n",
-				    urb->actual_length, minimum_length);
-
+	dev = gs_usb_get_gs_can(parent, &hf->header, urb->actual_length);
+	if (!dev)
 		goto resubmit_urb;
-	}
-
-	/* device reports out of range channel id */
-	if (hf->channel >= parent->channel_cnt) {
-		dev_err_ratelimited(&parent->udev->dev,
-				    "channel number out of range (channel=%u, channel_cnt=%u)\n",
-				    hf->channel, parent->channel_cnt);
-
-		goto resubmit_urb;
-	}
-
-	dev = parent->canch[hf->channel];
 
 	netdev = dev->netdev;
 	stats = &netdev->stats;
 
-	if (!netif_device_present(netdev))
-		goto resubmit_urb;
-
-	if (!netif_running(netdev))
-		goto resubmit_urb;
-
 	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
 	if (urb->actual_length < minimum_length) {
 		stats->rx_errors++;
-- 
2.53.0

