Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074894;
	b=044wTHx077SoS8vcYo8PJLm9o3wzuXOmR/v8wuAYVJ9+L5/xcjGhoErThdCKx1R2CsM1
	 fRo2xE+bnjuCufiJM6WxCYW0YGpZmZFKx8w8fXY8YZhWQ4V6DcTvQStDwSsd2r6vrQOzZ
	 qNi/9zMdhdRkLBGsmPElOgAR42OaWYyIsYPChkMmOmoPwdfj6UxAf0bueP6wt8Ralf5Yt
	 f0pTbtUrFOQ2fgE5+sjiFys89tqRfo4k4RVBGYcO1Ay7pneF0AXi3LbF0N9Lb9h8WZL6F
	 sN2HR1+Ayk3jQ0g0ovA26O18UC7UeUOaX5ASMMHW2jojzn99kdLEYp/nlqznYAhS7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RBU2NeS2a624WyaodfZqfVbJn+YM2yFtUHG9Mg6ulkc=;
	b=dNMnqANJ9anJGJlyH+JfbdxD8yN25U4uGNOGp7kfUqapujwrKg9pXhpASDgpmIC6wvyE
	 EWIYnFGtIBKCK6YdJp46NZ6B2xIvwb/xOZ9zUdZoNHFPP3v7FoYZ4AkOWMOnGCk29/iK0
	 WBF67RTiy/S+9gcUD7tJdJZsMOOBUdFBaQatL0XNgsM6/jOLtJL5/3JfdS6MBQWO1K2j3
	 ocidzF5FdNQ5kr1Yj3qyHNUzNSqiKpO5+KeVV1PFKkKvm7Tpc5CtkI1112Hl3C3ULVupj
	 maHqUuZ8ofPl8KRYh33A3MUZidHiRZJHCrkh1M8bBTydqJxODtfBGTu0gHxWgoxj6Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Usd/Foao";
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0831606A31A
	for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 01:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0831606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Usd/Foao
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-731aea7597eso2053251eaf.1
        for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 17:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074893; x=1798679693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBU2NeS2a624WyaodfZqfVbJn+YM2yFtUHG9Mg6ulkc=;
        b=Usd/FoaokudSmbkBArFNoA/buL7TpwJ9ECSvyAxVne9Dtej7qMXvyPBls+1+inwUSa
         YFmIqEsq4Ujz/peo4EoSL+8lIIuS2bi6O8QwollRxv6GXaXb5QQPLjAswyBopPL9O0WZ
         r2miWVp4eKgokS0hHX31H03DsJmgJgtzAhzG6kXw8rhzmDY3n0nHzSkLep+phNaRGQet
         ERIB5avueHxZ37G5Iha3FB3kFWsVg+HPcSAOG7d7dZYyC0Bi4VueH1oCUKJR768ViLCO
         UW3JR1Mw20NXclbmeJDMes1Q3WbK1hsSeZu2kq9Sx8UgJuVIsZxDzIl/2/Zuy+oZstBv
         L2xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074893; x=1798679693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBU2NeS2a624WyaodfZqfVbJn+YM2yFtUHG9Mg6ulkc=;
        b=aTaGHaZ8AauyMIcrNqgKVGbR3R39M27pXhT45p7wFZwpmDpEGj7ocQY5aoC7u6s1i4
         yiwz6w7NnLS4f57zqQ/eHzxa/WKFjkvLNYEMZaOvo20au56fR9A7UuOIXkGkBT/KRkRv
         XZbWiG0J3Ue6gfTTikMg/93VZ5/alOTNSXZDeiBR+ZBYXRyNmOu8iKpUrEQbNyCHiagB
         0Wx9yUvs/Fz1ddeLu7plRioTtuZyFjP3GwCunOEpvy+w1DNuGpaQ08mT7KwvLCpR7dYw
         LNGf4tYJkOqkSn+3VC/rViBG9dTYfDIhDhczP4fLSrmsYqtfXe4BymspoT/e2wXcdRV9
         XPcQ==
X-Forwarded-Encrypted: i=1; AL+hErGr67fi1JLm78tVl+fbkJjxnhkjZqrI/o9cZXoScNv6MtafrlcUNzke49wwCHRmK1LHY08HeTkyw6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEriV8yn3AnmOjsozPOv2zYJ1ftifmbF7763VtzFUGgaPtQNAd8
	P96bVO8avwC3YSUU6RXip606Oufl5N1Wwhm7n/FTnXt6B7oXRTVmxWIC
X-Gm-Gg: AZFdTZeOMlqWIdIQGRNiGa1D9FKPsXe6VTBb5XQqlX7AHiydRyz6HTYr9qOahn2AZMu
	ffq2/yQ17hvRt4KFy/oZE2dvEXa5K62z0GEIADKYEU7jJbvm2jZhS6uqenwQqNWbgNrmAnvFJCZ
	fUV3KSgff70SF8H4SwtsHAnhNnFUh++lZhe4YxU3NDgB2inMf1au2aTfwP3sVk5OA0iy0BcaUvK
	4XFyhJRFIvadVU3jAE5hs9QCRzw7Hvzx4/c1xz4h+VO5j04i72fe0XP7Z2HABl783t7hu83UV+Z
	f/v0uctfcjwdqgHiToCIsW+kAvZsCxLl7Yl1rjv0zwhlsUDbPtAhc2zg9cSFssfmVlxsI/gHuiu
	WvBNr1QXQbCIyC/mZ7c/Z3aYyccmwv7rHdPR245RWsLwFqoVY1AkxfgQUIH+ZtJi/YANVf2gBNx
	8gleKARGHPbjyiQrfH+LMIfjgGpcgY07pAVQRNQCTC9hjd8GicptEeQBiTVvbOBv7ld6QQBHZGN
	uykISbYjFNLFyDAwIhepzC+2+o7T7zH+iWe+KYXK87Huj9HxNWUGE9/PQ3xNV4XwQ7XZJiWiSGH
	5ticpI1yzHbI7QtwR9L6OiulNLf0oByon+0QiXcVpP3ZWx4clXZ3dkfUU7pz+oJY17SiJb+n6ch
	dcQHLLm0m8g==
X-Received: by 2002:a05:6820:4d02:b0:71b:8112:ff69 with SMTP id 006d021491bc7-73ac63990ccmr3607525eaf.37.1798074892655;
        Wed, 23 Dec 2026 17:14:52 -0800 (PST)
Received: from rain.luddy.indiana.edu (rain.luddy.indiana.edu. [129.79.247.43])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm11893947eaf.5.2026.12.23.17.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:14:52 -0800 (PST)
From: Gengda She <sgd1818520@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Marek Vasut <marex@denx.de>
Cc: Luyao Bai <bailuyao1997@gmail.com>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH can] can: ifi_canfd: report the transition back to Error Active
Date: Wed, 23 Dec 2026 20:14:27 -0500
Message-Id: <20261224011427.3594365-1-sgd1818520@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When the controller is back in Error Active,
ifi_canfd_handle_state_errors() calls ifi_canfd_handle_state_change()
with CAN_STATE_ERROR_ACTIVE. The switch that fills the error frame has
no case for this state, so the frame goes up with CAN_ERR_FLAG and no
error class. No error filter of a CAN socket matches such a frame.
CAN_RAW sockets receive no error frame for the recovery. The new
state remains visible through netlink.
ifi_canfd_handle_state_change() also counts every return to Error
Active in can_stats.error_warning.

Fill the frame as for the other states, with CAN_ERR_CRTL | CAN_ERR_CNT,
CAN_ERR_CRTL_ACTIVE and the error counters, and do not count the return
to Error Active as an error warning. m_can handles this state in the
same way since commit 3d9db29b45f9 ("can: m_can:
m_can_handle_state_errors(): fix CAN state transition to Error Active").

A static analysis script flagged this issue. An AI assistant helped
review the finding and draft the fix, test module and commit message.

In QEMU, a test module simulated the controller with RAM-backed
registers and a simulated interrupt. On returning from Error Warning
to Error Active, a CAN_RAW socket received no recovery frame before
the fix and a frame with CAN_ERR_CRTL_ACTIVE after it. The warning
count for the two transitions dropped from two to one. No physical
IFI CANFD hardware was tested.

Fixes: 880dd464b430 ("can: ifi: Repair the error handling")
Signed-off-by: Gengda She <sgd1818520@gmail.com>
---
 drivers/net/can/ifi_canfd/ifi_canfd.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

The test assumed that the controller reports one state at a time.
It did not cover Error Passive or Bus Off.

diff --git a/drivers/net/can/ifi_canfd/ifi_canfd.c b/drivers/net/can/ifi_canfd/ifi_canfd.c
index 9eecfe5a87bd..5eee06c78286 100644
--- a/drivers/net/can/ifi_canfd/ifi_canfd.c
+++ b/drivers/net/can/ifi_canfd/ifi_canfd.c
@@ -480,7 +480,6 @@ static int ifi_canfd_handle_state_change(struct net_device *ndev,
 	switch (new_state) {
 	case CAN_STATE_ERROR_ACTIVE:
 		/* error active state */
-		priv->can.can_stats.error_warning++;
 		priv->can.state = CAN_STATE_ERROR_ACTIVE;
 		break;
 	case CAN_STATE_ERROR_WARNING:
@@ -512,6 +511,13 @@ static int ifi_canfd_handle_state_change(struct net_device *ndev,
 	ifi_canfd_get_berr_counter(ndev, &bec);
 
 	switch (new_state) {
+	case CAN_STATE_ERROR_ACTIVE:
+		/* error active state */
+		cf->can_id |= CAN_ERR_CRTL | CAN_ERR_CNT;
+		cf->data[1] = CAN_ERR_CRTL_ACTIVE;
+		cf->data[6] = bec.txerr;
+		cf->data[7] = bec.rxerr;
+		break;
 	case CAN_STATE_ERROR_WARNING:
 		/* error warning state */
 		cf->can_id |= CAN_ERR_CRTL | CAN_ERR_CNT;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

