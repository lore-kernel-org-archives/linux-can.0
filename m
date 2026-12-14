Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286008;
	b=Gak1FWKHosddcV0GLaWcQD46wEdyQPhoUPp06dM0YO9WrqlupffC1bU8FZ4scMNbkmqW
	 Fr1anekxtq68g9lvPUhvI3Xq6v2jIdJWXhLPKG1jFkZh5xDaVl5alvxUVup7N0EbWg8PP
	 MnphzjofvWnzQLxS69BRU0VeqhJPzsVhOaHZLYIbF/MKMHfZRsWFxDUX/IgrHdQ1QhWfd
	 9HLTgbAahfXCKHzMkHFe6K1mgF7T1NAjjH6zX4J4fCb9XKzfjfexf2KGHpidE8PVWyzMm
	 J2hd8p4/WClp2S5cIB2zkhLUbJGQn+RQEtqaUjYeJcfYOVYYn6y/4Ph6uFnWqa+JzUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286008;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=NgwtLXxVf37g5EOLaFKGWz2n33JL4O0NPwcx+TRe29eywrB5MCy6VzxPAabAe4WwImiX
	 RmIZOCoxG+On+WGYmTgOVmA7hHyZg6yEx+wI+z0sS7mvgc+iLpCjgbF8s8Nb75D2aHgz+
	 VeDBB9FLqxRU+dbb99fxzweXOb9Km4Dc4MqpStIbo4j/s+l2iOZ8o2dO0HgFjUj9/ZS0a
	 0y14imy95xsQbpTy3/vNBtKQ3gYXiWq1++ZXyGTLl3R/bSRGQZ0oqvpzcbns0UYcfjXc4
	 L9uI+td7EpVLktx85ikbKFXwoXCx3pNm+ZQ4KK18L5Kbb9LO3sYlLPxq+SCwSgmhZ6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SwCpDlpP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DA6606A326
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 22:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DA6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SwCpDlpP
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 321DD201898;
	Mon, 14 Dec 2026 23:06:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286002;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=SwCpDlpPvkIaiCGviES1sF4jYlpt2jjAu2HU92SjMKCJZkhhBAXCNEkimBx6VaM+pXltX7
	7l8J9ZWc6EMf3UBuhcjKeQuiJtXqWgSbXbN0VZ66v+p6qaVZHItCCym5O4Jf3mAjfq6NGL
	1TWtVihYgMZ9/b02n/vNYko0gyeJnJIqwpq5bLHOB5d+kSfpqT91zOO1X7GtQJHs1y1dCE
	ZUNchbvpMhwoM3rnLFU0AIwVj9cmSiGxmlI9necLr5k0Mt9/r7nHtN12ST2+yRgUUH9lFz
	pF3tSjIu/A/McIgWNbvwUS//vK3dAdWes8Kk2UcNwT+zKZlrRRa1KV/KFPXoiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286002;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F6P7FSUiHbxBqF00wz70mr7STgxmsLdWeqo1HGbzfgI=;
	b=Scc9DdxakeukaNGSj6AcsJOJp/bnjnJ6tyEkG7dSWn70UKxwVkBBHsrnfRaLNpLNCKsVI7
	qIbroCN2g54ZKpzzWl7I1f7OjPkYJutX+IT14AbQQhyapOPQpnhPMW2XNDDL8eVzewFPqV
	+F1maASPYm0cHU1B2Q6Gk2KZR77YTd8QW4lQIGT/kdQ2Hl0dh6a8bCCmq0ahebcIahNvWd
	W2q0jERYzTglMNcdnrmJ+LPS4EiPaq5qQXxkIxdIpYmYtVdp7f6G4Egr2yW/Ox/e5mc6d8
	PPCcm9806tdg0HP07FMkISjcsR4Jh2KI6TuoJ+nsFocaUCgzIOo0tz4jcIhVuw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797286002; a=rsa-sha256;
	cv=none;
	b=Xs2f9PD2lrQv2SXehASr25sTXoD23jYNHF6s+D6aVe7ArKy0dsATLQNOYij0YqcOEF4jzs
	DSoi2IY8hHShvakMgUTVVvylDoOm/RX6v/egTEvxJB/3/cYOgX0ttZ5Zd6YB+zUT2CY0wx
	hBX6mvkt3LEj4qcW5dhq89RjACQ1U0gSVvv0Qq4cOu87cXJFaFuPWKRi1wpR61hMdUMqHK
	mc58VP6XBMOc8ET/MjLBuvL3NJpvZCF8IoVTBwKyqY2BvKRksy6cSNLLXcza3sZXLJcWjR
	ZlTk64vlQIquRzQh75uiV+QaM4G+SRfKbMGUJ4xLa+zZ7p9DuVLZWcAI0eXBZg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 23:06:22 +0100
Subject: [PATCH can-next v4 1/8] can: gs_usb: gs_usb_probe(): fix return
 value check of gs_make_candev()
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v4-1-df155ed6db9b@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, kernel test robot <lkp@intel.com>, 
 Dan Carpenter <error27@gmail.com>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1098; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=1MPm/yHXImb+A41iYV2rCQk7/DBCYtFL7IiZQ9RJeaI=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWyEhuib+/aN1pmy7DTKFjS1y/LNWb8VP91HyXgs8uN
 wTM+xo2dJSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAixVGMDG/2SpY1RO85dHXX
 rCz/6ZvmCCmxr7hXLNZkMuF4S+ICPztGhplcqQtWmUYLS0pPKxbNtL/dN+nTwU2bQtrdvsbntij
 LcQAA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

As gs_make_candev() never returns a NULL pointer, don't use
IS_ERR_OR_NULL(), but IS_ERR() to check it's return value.

Reported-by: kernel test robot <lkp@intel.com>
Reported-by: Dan Carpenter <error27@gmail.com>
Closes: https://lore.kernel.org/r/20261130164854.GxDvgW5x-lkp@intel.com/
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Link: https://patch.msgid.link/20261201-b4-gs-usb_fix-return-value-check-v1-1-693511dd12b0@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index a09cef3491bc..56325a38875c 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1625,7 +1625,7 @@ static int gs_usb_probe(struct usb_interface *intf,
 		struct gs_can *dev;
 
 		dev = gs_make_candev(i, intf, &dconf);
-		if (IS_ERR_OR_NULL(dev)) {
+		if (IS_ERR(dev)) {
 			/* save error code to return later */
 			rc = PTR_ERR(dev);
 

-- 
2.53.0

