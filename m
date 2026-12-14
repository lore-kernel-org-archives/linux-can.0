Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286034;
	b=ofWPG1QLyHhapPJ19ojlV8ApFfZqjDSNluT4Hb+Fi4GYvKWnsuiFzKbmhyLPbX97ortj
	 M5IUBQd1y1rY+ihskGrHWudFSX+qerfhW05F5H0IF2lzyXozJjBrLEh7pGTkNM4FoIdDe
	 3u8aTuY48bvYR8JjSdb6vjo47Q3iqQ14SfrNwlxw0xNO062o8o7EOcqT/zrcmvdSX5r0Y
	 d+tuTsQFDPHkFArr+Olvunog1hMyh1zISNn4XVsnQJxB9oRk8EV/pOmNSrUPCmxI13ZzM
	 4WFP1CoxM8bB53gjPN64th0WJQWJ4CFOAaANihy6tBmNzAYPQL3RdJe+6jN8a7jEBVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286034;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yiO2/7+fFFndW80DAD8EcZEBcq2a6WYSGGnprM+fx1o=;
	b=yn6Mz5k81vvUhxqpSv8gLsFN3kOcKNMGhn9RdkJoS1RjTmcJFC0VMmrfhpRuon/Dgq0A
	 XjoMOAUj9UKluv/2pnAmW8xU5IuyVmFJVb2YE9R5ngvW7tCuizM21NtdFj/JAH9ShsT5g
	 JukI0Hv+DAa+HJAPeGFESFsQSw7VEiDH8+0NQHbwsbjItQOa30CdJxmt+Gs9ZTgtl/Ry/
	 5ZZV8XohHwyiwMBIzjqCYqc7Qqo8dLokmiRjMxLNpYtgrfr1TwSzpyGRUBdNAYcG4RFwG
	 3m/wiNW8aJRCkhBNGVd6J6Lujb4zThuvPfhLmxahEc2aqBa7MXUusxjR5MjtOFfsedQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LkYwcCa0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE06606A31D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 22:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LkYwcCa0
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 15E88202B03;
	Mon, 14 Dec 2026 23:07:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286028;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yiO2/7+fFFndW80DAD8EcZEBcq2a6WYSGGnprM+fx1o=;
	b=LkYwcCa0NKXNwB3CijcvGFVIsjHL0P4MHyF3fcWw6koDkKtpzAAPyEK51NVIob5Eqzi8yy
	ShERrNSP0Dzqj7+mwjcN679Jv+hSXbauiB4zc/O7lZwj2AdL486D8GcHIrjPJSzXGhLBSU
	iTkUoEof8l0410i07QcUCVEuTN8FYvjVeR4QZ8ej4zP+x2GuHp/If+K6+UJgtPo+gRWi91
	Z0rE2LxZQf92wuq3maF25ntJmUC3px7mE+Q8xS6fKdnv6CUEeNie05MEKFrMm/0iSQqt6I
	6PYBN1fbgR25k7eY9xHZA81usidQZuD8Q5b1pw1gU9wM4prCI4lbwPjp/4b12A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286028;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yiO2/7+fFFndW80DAD8EcZEBcq2a6WYSGGnprM+fx1o=;
	b=f4sQ/NyXU8xmUDWRzQaKg1eplb5nZKQOa84VkcPOGZYWbllMrK/YXqGNa1+EKrkwZaaj4f
	IYM/RnPLu6B69vA0jHJdI/SUziohRH3F/5bW7/lRht3H0eU2SbieBWe2HzRw7UqSuovrK0
	cfuC8YV1lr9fYanKAApqJfhrQL30GORmeqcvC6YfswXFvdeSNZ2L1g45MAhIULb6OnVBj+
	8NScedpr9uUWXJaeGjy8QHz5VnsqTZn3MYhxZd8VJ/lWBnHFUwYtjgHbqv2dQeG6RSPniz
	C3Hc1UEWKQLaOP36c0q1QSCJIXdM71rtnY9/GN+uU0F5oMk9PLfLoxAWm/FANQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797286028; a=rsa-sha256;
	cv=none;
	b=aQCXHdeQuXOq9eduFbZNz3ECmfZs3NqxP2MqH3zfIsy66f1ou9/8hiPY3bt4xv77YvTdMI
	1IVYqArWpsb0mRwSF04FzReuDE8evQY6NiFIupKboz/cKrcXo6EupA3PKoOfDjaijxEVNP
	8zEmdFgCJYfgUvXd6wTJqLlZUAS0UbXiKBAFw+30tzLDOJHcRWTB5KbpR6JUbC9+aho5VD
	wwrwstOxbbygmN93Ux5gEDx0+69WLmDyWMa/gzPDQEqESM+Mr3CbhGfENNzW14BycoxI3V
	yy054SNZR48RnxM7KGGAtssnxpo9WmV/Ru7KNin0s7KB8rmj2Z7u0fKO3jRCAA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 23:06:28 +0100
Subject: [PATCH can-next v4 7/8] can: gs_usb: gs_usb_get_rx_data_length():
 new function decode the RX'ed data length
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v4-7-df155ed6db9b@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3467; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=Jo7b/3VyeN5Tn0PTpLT2aF0aymXWnF0kEHfd3kDoM2A=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWyMhaKbWFackvp5V2uXNDJs6L3lf3yuPuhozDh/8k/
 5n4wj/oXEcpC4MYF4OsmCLL0h8nFAUCHUp7XyZMgpnDygQyhIGLUwAmouvCyDD1ofOjxzGffjU3
 5Gjsaiv5cs53wytR+9SDFSu45ez//ddgZDgxq1XIeZVzZyvHRU+jrimZa04+i9+lV/Ft65/LdcX
 ZWhwA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Add a new function: gs_usb_get_rx_data_length() to decode and check length
of the data in the struct gs_host_frame of the received URB.

Return the length of data in the host frame on success, or a negative errno
on error. If an error occurs, re-submit the URB.

The variable "data_length" is converted from type unsigned int to type int
in order to account for negative values in case of an error. There is no
risk of overflow, since data_length has a maximum value of CANFD_MAX_DLEN
which is 64 bytes.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 45 ++++++++++++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index dc25d7b73e54..8ae5e110bfdb 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -608,9 +608,10 @@ gs_usb_get_echo_skb(struct gs_can *dev, struct sk_buff *skb,
 
 static unsigned int
 gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_frame *hf,
-			     unsigned int *data_length_p)
+			     int *data_length_p)
 {
-	unsigned int minimum_length, data_length = 0;
+	unsigned int minimum_length;
+	int data_length = 0;
 
 	if (hf->flags & GS_CAN_FLAG_FD) {
 		if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX)
@@ -637,6 +638,31 @@ gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_fram
 	return minimum_length;
 }
 
+static int gs_usb_get_rx_data_length(const struct gs_can *dev,
+				     const struct gs_host_frame *hf,
+				     const u32 actual_length)
+{
+	struct net_device *netdev = dev->netdev;
+	struct net_device_stats *stats = &netdev->stats;
+	unsigned int minimum_length;
+	int data_length;
+
+	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
+	if (actual_length < minimum_length) {
+		stats->rx_errors++;
+		stats->rx_length_errors++;
+
+		if (net_ratelimit())
+			netdev_err(netdev,
+				   "short read (actual_length=%u, minimum_length=%u)\n",
+				   actual_length, minimum_length);
+
+		return -EINVAL;
+	}
+
+	return data_length;
+}
+
 static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 					   const struct gs_host_frame_header *header)
 {
@@ -721,12 +747,12 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	int rc;
 	struct net_device_stats *stats;
 	struct gs_host_frame *hf = urb->transfer_buffer;
-	unsigned int minimum_length, data_length;
 	struct net_device *netdev;
 	struct gs_tx_context *txc;
 	struct can_frame *cf;
 	struct canfd_frame *cfd;
 	struct sk_buff *skb;
+	int data_length;
 
 	BUG_ON(!parent);
 
@@ -751,18 +777,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
 		goto resubmit_urb;
 
-	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
-	if (urb->actual_length < minimum_length) {
-		stats->rx_errors++;
-		stats->rx_length_errors++;
-
-		if (net_ratelimit())
-			netdev_err(netdev,
-				   "short read (actual_length=%u, minimum_length=%u)\n",
-				   urb->actual_length, minimum_length);
-
+	data_length = gs_usb_get_rx_data_length(dev, hf, urb->actual_length);
+	if (data_length < 0)
 		goto resubmit_urb;
-	}
 
 	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
 		if (hf->flags & GS_CAN_FLAG_FD) {

-- 
2.53.0

