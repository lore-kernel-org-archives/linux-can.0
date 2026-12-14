Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284180;
	b=NENimlOm0QT+jhm6NtNnm8qhgWMZwvWG5XtT/EROgazoG2J5j5cAnGCwuVmFKGAoCsSF
	 mI7yGVP20STF+DBtbdFAqVHzPxyHFFpCAoZokqOGjUgqtHPYnDipf3E06jItkvpmBif5/
	 RXwhFsyJ018f5xaFGFlEz7g5KPh8dBfJr8gVeiWDLgaX2i318epkjRTqrycRHTDcbvJIE
	 JUts5FRsZcLpQ8YZfvHJeocg7/lRayjDri+UjhrY6prsGtMgWneAiIqQFWwSBekzUkvX5
	 03Drwbb/q24yDy9qVGYZ0wFC/LpU5jnDhifUbHt1ZUVpx4D93HffGe4eBifx6tHQvaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284180;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eVBBzAiIfparXxYiO/WbudnkZmQ0raSSuyGlkkiUqUQ=;
	b=MYeFVM5NgOLRTPwpEI4E7B0zEq5ye+66kukOvmfyAYOPAlUN8eZPFEOU/2leWCtFgsDG
	 06kcOR65Jum2Z+dxueq9Qx09jSFNePAGdY0tDo0eiZ7N7BOWzi+1ws2Venf1NzXwZOLUg
	 PjOQiXdKtYKnAYGf/AjMT/olXwaArVq8Zs8GjNzObMIwTykmC8LwCIanrn/2zQma7A0jk
	 /cOqJRtj9YaQNEpDcAsrOPjfeqoRJdZ4NoW4BF5EFKkbD+rSlz5aRrsN801LEkonZEdDH
	 IMVb0UbDeeqfuvmOH2qTCy8UqbZGYuurkCK4fHTK4upGdXGBtsQYpsFfMqZDQM5fK3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Noy7Adg+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FF3606A68D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7FF3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Noy7Adg+
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C900D205C8E;
	Mon, 14 Dec 2026 22:36:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eVBBzAiIfparXxYiO/WbudnkZmQ0raSSuyGlkkiUqUQ=;
	b=Noy7Adg+rwBZj/5X3i/Byz5o3zEbMogXv7KTw8k23Ye+++JUMHK/OrZ0LTf92tQ9rv98vW
	zsXCHMpzWo++aEskg4Oci7YLZU4ZEbTihGYm3s6w54HvzLDHAFC2/r9P0TvPadaXQVwWXU
	OFiOQjfHKtB1wvlXxwFtWRj8IWKfHYZ2H+UKssKBiR6jLHbWIqLkrWHGPoK55m0AO9QafV
	mR1TO7D5OyjhEv1C31RMYBa/C8s5b4lG9b8x4NJyeUTT/J8QZQld51qMSf4OEbwk5bA1FW
	f6AKBLi0SZ0ZmCQymRE98P1MW+cQ7gdHprDibv4NrHNhwDwB9VHuRNj7NG12XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eVBBzAiIfparXxYiO/WbudnkZmQ0raSSuyGlkkiUqUQ=;
	b=DBstZUI1AT5iD1+JfCIQfKJA5R6/GSgwDM3pKToIeBoAGkA73tMZ5F39I4JE7eeEYUFlc8
	pFOVWV9kwhJz4/WGZtgubqvQsrfxsv1tDjF+xYY6VJdDlvb+QHFmmPWLyG8MDDsJbHJXIX
	0nChf0gxz3HfGhy9GIv87P0DknG4kT688clowdB/U5Ui2jLgsuLeY3O3unab35DEPJF6jV
	P8ihJfn/7BnKmvLRSvi4zylDiVakAI9LDyd9smkwph8RWua6LlGznpWJs+MDHGkO9tluK1
	yW4182+eXhJigd7d3cPMvlMOz3xTKeAPvMGfau7UmAtaDwngaNjbEXoRfJPq3A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797284168; a=rsa-sha256;
	cv=none;
	b=A/11kBbMIoGGOzryIl37gUDggYaKdXOnZL8AunZffu26ew0yu6ztk8/tYb8Kp5SJMlOSDm
	bBYgEXW68IhjuIvDKL/nBUhVd2Um3IDzTNPL8OGU7L8kvVGNJjaD8mhNvH7bsy0V72k7QR
	ma+EaH9bScRrBb1aBEOxDdgFfZpv+nMFHW6mwewzG/JTh94iiZ360oEwNZBJrQovK2KDRA
	d94gU12iA9CTh0VQObzeO7SuXnjOXRZjvg3vm5GNm/7ob/qunkuQxIvrXNqULICTfmHbv5
	4AU1vaSSt25JjEa+fuvlKU0EQNIyqYIH5TxskkoJv+y1xqVNpRqYJYrHskyJQw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 22:35:19 +0100
Subject: [PATCH can-next v3 8/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop invalid CAN error frames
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v3-8-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1849; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=q4qCR9lH1qBaOU/9P3IZ6aUwpdo/WrnI06EiOXV1hUw=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWSFQp9vIWl4ydIXNUvvStWph7yYcLDytt3UWVpmxj+
 2v/f2tXRykLgxgXg6yYIsvSHycUBQIdSntfJkyCmcPKBDKEgYtTACYyoYGRYer73em+Rc8fiG1w
 +7h3wrW/0qdUAw3OnPyzfNua5bW7JZwZGR6odOW7Tsi4rBW1ZfPTLN0s+RsWv3X49F+tFZm7+sJ
 2Bj4A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

By specification of the gs_usb USB protocol, CAN error frames are CAN-CC
frames, have a length of CAN_ERR_DLC (= 8) bytes and the RTR flag is not
set. Frames not conforming with type CAN-CC and RTR flag part of the spec
are dropped. For compatibility reasons don't enforce the length.

The deployed gs_usb firmware (candleLight, CANtact Pro, cannectivity, the
original Geschwister Schneider firmware) send spec conforming error frames.

In gs_usb_host_frame_header_valid(), ensure that CAN error frames have both
the RTR and CAN-FD flag is not set. If this is not the case, output an
error message and instead of resending the URB directly; first check if the
host_frame has the RX overflow flag set.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 6d50abfec9c8..eddc3b90a8cd 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -697,6 +697,22 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 				   header->can_dlc, CAN_MAX_RAW_DLC);
 
 		valid = false;
+	} else if (header->can_id & cpu_to_le32(CAN_ERR_FLAG)) {
+		if (header->can_id & cpu_to_le32(CAN_RTR_FLAG)) {
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "invalid RTR flag in CAN error frame\n");
+
+			valid = false;
+		}
+
+		if (header->flags & GS_CAN_FLAG_FD) {
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "invalid CAN-FD flag in CAN error frame\n");
+
+			valid = false;
+		}
 	}
 
 	if (!valid)

-- 
2.53.0

