Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592408;
	b=w4ugIOwVUFvLsbeDzzGSTeyFbTysGJgM+QxM4mU4cWu53S8Ub+n1/lIEHauAR2aYGzlN
	 nBn9fCjq5RIy137QeM5PREEsdEF8qQ9WK75thUhzMC7IUynOVv0nXHWALUXVL98zErH7d
	 GMb9cJUjNV9mnlbEFOPYUjwn9NW2uAnHKiTWsXJxce6lW4mxvdiVz8lskIVZ9abfPoyHQ
	 h/bhwKNgA43MqYMnwn1rYKXUiEyqps46GtRygVkjijJ39//GPAR7K3rxDjLCFlDk9psOq
	 1BT3rnSyNhJu4atVOBr5gXP8AEmt0LX9iwBExdtmW9Fh2+PwunAZjLGE25e4YjCwqEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592408;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EG/5CbAkbO7PkB+46rjcZJX3+ottrFw4plJMKws+W7s=;
	b=v4lWiA/dOFU/kj0d2NifpWVWiLdqKDFR4rRLryRmgbYvQ8oYy1dp/HdZVokPT6F5v5ZB
	 4c2Df2iIdUWK+meEcC5G/gpl36n2iXkMZHimrBZWKwMI94ohTFEYPTyrDSzOtMOJa2PbY
	 T/5PYbRNtSn5IjNEQ+Mbd4M7TADMb+GgivhE+f8W3VoTC7d+VaIeZGTq1DV1eju/uwpVC
	 aJnmEzr7KU1V/SmGUqODqqn48Z6YMx6Vs1LN+Y5iUgbRWpNW37G9fiLU+sYz4HfXF6zF5
	 k34cX+jaCpfA7ljOCDecZqzLpa0OHtmdki1oAsnNqK7ADmqCsyXIFoH9JdkS8I5/MVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Nicvm4In;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED97E606A6A1;
	Fri, 18 Dec 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED97E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Nicvm4In
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D21CC205BD4;
	Fri, 18 Dec 2026 12:13:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592404;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EG/5CbAkbO7PkB+46rjcZJX3+ottrFw4plJMKws+W7s=;
	b=Nicvm4Inq2CieHP9yD1eoAkuQYCOifj/egF6PlPy6zaXmJ0FKVMDqqWKL9ZxXguOPiz46z
	nZ0T80TFuqzWBI0WDkM+bjgR65NV8Pe65hfvUAJA+eGxcLSnntQSwFbDkun5tYrUGdeEY6
	XF8gtHN/Qw8ZaIzdU4x0qibRKabKeGAQnFlhKCFHPpzaMKG1u3ZwCHZQSDT5OqVYqb4agk
	wlUsy/iIyDwiw75HgwA4dQeSJHiH8McvWZPKtKv/OhgBWSlOrpghH4WqFTEKTji8vFwqy8
	Q/dRZeBUEG0C7SeI9m2W2suClXB72kUJW+uPPTPhaoZZa/ZPONhRNx7eCdtMzw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797592404; a=rsa-sha256;
	cv=none;
	b=CJ44suuwY7SP5yX8SYi5vgFRBDk6ChTWfhW6194lL5bL5Ser2Gm8tiHtyRa8qv6uCDyIxc
	sSjRki4uELah3LO4zxqd7zUIR1wOdEGPoG+3pnj3BSai3YQa7dMswoShrMQXxYG/InuEjA
	E8lrdGAFfle9cw9smXWSfQleQ//Cg+H913n5HkK7Y/O5pOgK+umuw+8JftePErPWvBCe+n
	OUJd9ZqzujbyjNRqY3PGBRRgtqn/W3tbFbGa3pMRQLjHmONohZJ1oAZ+pFFL4QbfVR3Q6K
	m5vF00tYq7hOYKEbaP7DyPy4ExNrgffNMI2WQNJQjXa24GefRZb8Oob+VhaPYg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592404;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EG/5CbAkbO7PkB+46rjcZJX3+ottrFw4plJMKws+W7s=;
	b=XF52BGjzdDGe4QXsnCU1gwLIAmqOdxaTL7BhB7m6MDA0RVL4FfBT1xwCrGtS5yvBokyndW
	BTOJt16/AjjSRtK/26Sbo3JZoPYsWOIZlPk1Dti/h5r4LYE0yBKaZOgDwcOS8IYGKdiaXT
	uCf8czexlLsR2FRywQu4Bo4pKPiQahiE3bz0i76onb4cgI6UQorbiHjZTmNpN+Kdglxrlo
	4cBd8slJ1oLaWQaZ33/myyzn/6iLIH6RWgVh9WaPWspJgBf59W6l63T0Ogll4RQwWTu3ph
	TWjBKG9etwIpS/kCTaFv+TfnphJZS0kKxVqgBbGWAx9awOFCtLpg8mAzMGxvTg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Xu Rao <raoxu@uniontech.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 6/8] can: bcm: Document cyclic transmission failures
Date: Fri, 18 Dec 2026 11:46:00 +0100
Message-ID: <20261218111320.787409-7-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218111320.787409-1-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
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

From: Xu Rao <raoxu@uniontech.com>

The CAN broadcast manager continues its configured cyclic transmission
schedule even when a CAN frame cannot be passed to the configured
network interface.

Such failures are not reported to user space. The failed transmission
is not retried by the broadcast manager, the timing remains unchanged,
and a non-zero count is decremented.

As a result, a TX_EXPIRED notification requested with TX_COUNTEVT
indicates that the configured transmissions at ival1 have been
processed, not that they were successfully sent.

Document this behavior to prevent applications from treating TX_EXPIRED
as confirmation of successful transmission.

Suggested-by: Oliver Hartkopp <socketcan@hartkopp.net>
Signed-off-by: Xu Rao <raoxu@uniontech.com>
Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/75785AF83A9D9B09+20261118091938.3365557-1-raoxu@uniontech.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 Documentation/networking/can.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/networking/can.rst b/Documentation/networking/can.rst
index 51bc70748f75..d6289851fc4a 100644
--- a/Documentation/networking/can.rst
+++ b/Documentation/networking/can.rst
@@ -892,6 +892,15 @@ only one timer is needed 'count' is set to zero and only 'ival2' is used.
 When SET_TIMER and START_TIMER flag were set the timers are activated.
 The timer values can be altered at runtime when only SET_TIMER is set.
 
+If a CAN frame cannot be passed to the configured CAN network interface
+(e.g. due to a full transmit queue or the interface being down), this
+failure is not reported to user space. The transmission sequence
+continues as configured: the frame is not retried by the broadcast
+manager, the timing remains unchanged, and a non-zero ``count`` is
+decremented anyway. Therefore, a ``TX_EXPIRED`` notification (requested
+with ``TX_COUNTEVT``) only indicates that the ``count`` transmissions
+at ``ival1`` have been processed, not that they were successfully sent.
+
 
 Broadcast Manager message sequence transmission
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-- 
2.53.0

