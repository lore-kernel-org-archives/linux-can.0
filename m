Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335615;
	b=VHPS/DVKsM8uYutQuR9lw6q5KlOETKx0EkVEr2mjG1FM58jSzegrkd4atpgv8J4eZATH
	 WT/M5KqJD3XCl2mb62fyKZcByjNjpYraP6RYVCLvfZRdThDrdOqMJdrZvY12CgUXd7iJN
	 pcEQiody4NJLn9B5PTKaqFMZWOwlkRZkAaGkpybcaZPdnvrN+0viu3ypaT5TrBnrov8fm
	 hEdYkWb++fQLNn4zhrP1ALTSbceYv6VFsctcAihTfeYyhgo4G2AvTZHyh53JDVZE5F9t1
	 5CnHPYd80P5ZoRInAOcF7FHiDnKliBFXk/y0Mb/OU7ZRJiVie3PuRFeFBCe2UMswBBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335615;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kBrtyAtK4yATh9/Q8IXbInObyWr3eqPSxYNUSFp6cHA=;
	b=NNL4NDOScD2If3XQSzr5NNB38GjfwgAaPdPsFoJMrUhTZqv4pcF6hlPC6gh+mZITxA8I
	 IAWilgpFIdI5PapKzGDPuNryal+DuERJUWVlEREQDkQVQq0RnPcD7zN56q3JmH4lBYgHn
	 cfDaiGAp8F2+CYcsAA/72WEsT56w+4JciVP7xhS7KF6ecedNeJXcHnDQbetC8zGOnvH/M
	 G5IpUjxi5geVuibxOMJqaAvU62TrR43HExdQn7rLvFV/mOAYrKXZ9P+EEekZ7PqFnrFC9
	 G+uj+KfFwVZuHOqpWZxiXk1xP+icljXaveA3J6g1Dv1JFrDa2XxbzPN/LHrIvvEo2mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WLvMWYfh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BE2606A6B3;
	Tue, 15 Dec 2026 11:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BE2606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WLvMWYfh
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 56B91205C86;
	Tue, 15 Dec 2026 12:53:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kBrtyAtK4yATh9/Q8IXbInObyWr3eqPSxYNUSFp6cHA=;
	b=WLvMWYfhz4bqWakLB/SZf1RTPaEVheKR/0ulOb9VrJ78WcQ42spYTd3BnXlShkmarKp2MX
	ZBh6sSy+FQ9MhM0Z2eFMjUtV/9vJYDZAgo87AiHFNYhWJKWpGKF8FwjQnc3StiZULlc/LM
	nIKZxvR0Jcwz0sv9/b58N1UB15rer3QmJ0QJyk6MMrIZxTsc11RGwahadpt/kovvyQNOjE
	NvmbHRNP0v7xbt9/MY6yz1mIC8WSP13iNvQ/iNC5vTbtEmYqzrs7vs8BH0rROvRbA4TvR9
	j4fBpw3AOXy7lP67E+BxLGdaCF2yJTr4Yv2DSp6OzXoxrYgwMPDNbjUap3t0uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kBrtyAtK4yATh9/Q8IXbInObyWr3eqPSxYNUSFp6cHA=;
	b=fd5uEyFng9DTxJc5oKKDPz2sZ+m1vKIeMSZH9MetOnbDAFWe8qUh0cld7//Nk7+P6WA1fp
	JjCEM9sJt6gw/RsZOH1ekLnPGf1fuKyuA8wLt6+pfFPLk3YHYMr0TU9kpuYUqpIv6Z6r7g
	u7fzkh/nTVgD2uqL070Msr4FzTsPURCUdjYzVuo+0SdGxgBqj+XKZbjLfPVWzXvFDZQmcL
	1kRMIZAuMyBaWTv53A4/dwc0A1y7vJidqjKVluT5iPOehkuv1bf0G9FacIG/HZpkXaKyyJ
	bpyQIi+nbIz8z3q8LyT6JuTlH2D8Lc2fDKFws+X5+fNsCC3heo4ChbgTXAbtZw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335606; a=rsa-sha256;
	cv=none;
	b=B67cGlLXpo5lp3wYQbf+VDWxVZsZgC8Md5aVFBQmWWWq2RdnYFNa5/kvckLiuoKPVoV3QC
	m5vWRv2RFLAM8WNDbO/6pzOF+/duU9m9npMvg9O2KKn7WQa9qaRpzyk5sHtwOq+aiRfXjz
	4GT3fYsfSbA3I4EVaL9+Ryp1OU1zii/y1BlV+t63LnhX/0ECEee4dQIeZtTL5RQ8j7RqXp
	q6Pr5SvL1lyMy8q+11Mj8hj4l++fb+cyqr+wCIr52Q/MqFPvLZPNJJKUxLtW0s2wmwIcCd
	CpTvDUMShRiGlOgTb16N9LnJucNuzj05k60BFju7ZDzXbd7t7Uk0Do5OKCtOrw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 12/15] can: gs_usb: gs_make_candev(): reduce scope of variable bt_const_extended
Date: Tue, 15 Dec 2026 12:49:43 +0100
Message-ID: <20261215115321.429216-13-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215115321.429216-1-mkl@pengutronix.de>
References: <20261215115321.429216-1-mkl@pengutronix.de>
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

To improve readability of the code, reduce the scope of the variable
bt_const_extended.

Link: https://patch.msgid.link/20261215-gs_usb-cleanups-and-fixes-v3-4-a090c9774d84@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 99780208e449..1bff119e0ec6 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1450,7 +1450,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	struct gs_can *dev;
 	struct net_device *netdev;
 	int rc;
-	struct gs_device_bt_const_extended bt_const_extended;
 	struct gs_device_bt_const bt_const;
 	u32 feature;
 
@@ -1590,6 +1589,8 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	 */
 	if (feature & GS_CAN_FEATURE_FD &&
 	    feature & GS_CAN_FEATURE_BT_CONST_EXT) {
+		struct gs_device_bt_const_extended bt_const_extended;
+
 		rc = usb_control_msg_recv(interface_to_usbdev(intf), 0,
 					  GS_USB_BREQ_BT_CONST_EXT,
 					  USB_DIR_IN | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
-- 
2.53.0

