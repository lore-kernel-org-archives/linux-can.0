Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390510;
	b=eA70xXJacIMVcxpO6jvcwKDq5dYuQttaaUp0bXRm6kwTHlpspRGjKEexKIG8uKry2W/N
	 Ga4g57eeotSFJgNym1LxpdSCe3+kBsUuVA7m7bBHIP8fMtHcKy+sX1UMi4fHSh8b+R4EY
	 Cr+1rlNQZ4EoDQu/AX0B/BySmKVnpnpy/Ew8I8LDpzaqxPmTHvbkRr0tR0suCSuQtCTRO
	 hHYx5X++7GVn85hW8F62meYyh2WBi+ooE1OfENCKzjCPZBpbOkNysL6JqKNgXEdpdYncJ
	 Tw3ClWSKZ9Aw1o66TQvQrdMSXFV2gx525YPQJoCZImjcvQDrfio++VMPoTUvJOPanIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390510;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f0Fj8me6Y2lFtFDyaz4dRK7oNTqyHehkCuIy5hKaZOg=;
	b=S2vePhpPZetyAqKK/A4R6ZxCvyDlQCh5ICy97RcxKnjfHxY+mTujWUmPbMc6TSv8Zqbb
	 1c99xeEqBvDXl68WWp2kMlTXIDq+1kbNbVRD28FgpeMhV99XwjwNN5nSSS4dGGyA3uRem
	 syZP12uXRDujZ7smuRJnEMn4cBmgF+7Zy3N6GJ0v3GDPgGoTCPCVBRXrOA1gQuNnWcprR
	 n+Ny+WJ3JhkOIaqodp8pf4XDhoaCzPq2C5pD5J3Kq3J8lg1eo48sh1PWPi4F41iJnyscI
	 z/UZH9E/khMGm5OaipodLFF9YFfPzLhNgUMenRBGjdU+sw8C3WZcDQxZdx9uP6YRXYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAYEdea7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93C8606A680;
	Wed, 16 Dec 2026 03:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAYEdea7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390510;
	b=l2MzLZKVoJIGvcVgHPfvJCstWbJUwD5tFypa1QGAK7UMwFo7KTfh/sO11S5b0RkcI9Lu
	 iGRL/7dOzYhBq9Tq530I5aeC+OgbkRXGNtpEPQXmc9aIdlaaz8zWxGrdk0nZ2f+I/Flh/
	 5PWiGuJWa77tzpgJztD3QliXd0Nh0o9v+jAPGL5+8+i2mDyw7ohNFO4WMKWJNxMYZyXoR
	 6y5FwWI3AEhdvZFYYGyyURhIenp9KHIE2scmrjf+e1cFqyXkxmvRFMdfM3R8DCeHz5Y6P
	 zuzb/WbPEOeHat5ha1WPETn06jMEvVk24HJjz46NLPyBIWz7rDF1gkZmeWp/rm/96JA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390510;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f0Fj8me6Y2lFtFDyaz4dRK7oNTqyHehkCuIy5hKaZOg=;
	b=ywx4iKBGRr5DeO07Dy1DWCa7w/lbx5jLfgcAp2/f6tF14lovJWSEVJ7gycW70LI0INxr
	 MkCMA6R7nuL8TWA8qWZAfN/cl9Kg8+QvCVKcY9ywzngft0wT627r17eeVClQ7zTy3AgeB
	 r7I4dSrsUYh2xthVbGbq93abwxoYs1sniW5P7eB+Vxdm92P4pd7ofyROP0AiSBqxMhEWJ
	 M7yCobmcT/OB8dPz4Y8u/HiESEkGyp9BJFpO/qj9po9MBpcbjMkfP7DA6Z4tOH1csYayG
	 wNS0X2ZkKT641JrEj+EC4oGUywkRtZwVHoOe729l8qkA2FaFH5dC+cc4hWdndRCkCRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 463A81F0156E;
	Wed, 16 Dec 2026 03:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390510;
	bh=f0Fj8me6Y2lFtFDyaz4dRK7oNTqyHehkCuIy5hKaZOg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mAYEdea7Bl0UKF4TrViBZnpIXcZuz2YSc2QFUZ/XJ5LqgrChSdLeu78m3ex3iIvVF
	 nBIVgcz53+55FqhERpDHKsDN6XgpYjgq9vtupTKrcrq6eZdECX8BzaKsEYOziCCfxa
	 RFdO5gXqO9DqjJc9ZYR1+46FLrRawiSBfpoXtMaMOQLawgCyQrQSMpoA8zuDT3vTLG
	 9UlvDVcGvBmjcDKdryezwDw4I5bAIlcuQtenNXVQEaqfCzB5ZP+FW+K0gxmnuFueXc
	 lcLj9MRMcuZNHL7b9ZbWonilAIYuESLgttIMeIopFbcNUOlKhrXFTsmm/xkyyeCpCF
	 uhPfS3NNbRKlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7230C54480;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:25 +0000
Subject: [PATCH RESEND net v10 05/10] can: rockchip_canfd: cancel bus-off
 restart before closing the device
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
Message-Id: <20261216-rockchip-canfd-restart-close-v10-5-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, kernel@pengutronix.de, 
 Vincent Mailhol <mailhol@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: linux-can@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=1589;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=BtiH+SpvjKvixfAAj78K/p0c/4nyK+OLusfbTHgtnRs=;
 b=juCflY/AULZWVjWiTrjim7mesCkRr14EtggFF3OCvsci+SZla8C//+v9jZj0uJpP3FD0xueCM
 /W3vekMbGMAB991nanCfx20kESoXX0AqopXvuem6rGgm0srfR5sB+SI
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

The close path cancels restart_work in close_candev() only after freeing
the IRQ, disabling RX offload and stopping the controller. A concurrent
restart can re-enable the controller and interrupts after IRQ teardown,
or requeue timestamp work that accesses registers after runtime suspend
has disabled the controller clocks.

Call close_candev_cancel_restart_sync() at the start of ndo_stop(), while
the resources needed by a running restart are still available. Leave
echo cleanup in close_candev().

A bus-off IRQ can pass the scheduling check before close, then queue
restart work after the early cancellation. The final cancellation after
free_irq() drains that late work so it cannot survive close.

Fixes: ff60bfbaf67f ("can: rockchip_canfd: add driver for Rockchip CAN-FD controller")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>

---
Changes in v7:
- Keep close cancellation separate from restart and open error handling.
---
 drivers/net/can/rockchip/rockchip_canfd-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
index 1cae86973da5..59a79fe057e6 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-core.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
@@ -758,6 +758,7 @@ static int rkcanfd_stop(struct net_device *ndev)
 {
 	struct rkcanfd_priv *priv = netdev_priv(ndev);
 
+	close_candev_cancel_restart_sync(ndev);
 	netif_stop_queue(ndev);
 
 	rkcanfd_chip_interrupts_disable(priv);

-- 
2.53.0


