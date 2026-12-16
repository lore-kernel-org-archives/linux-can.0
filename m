Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390511;
	b=pXFwSdthU6chgvUyNqgHQWjNwslyajmzojnuguxH3IkzkWIsR31zS/qncKopyTBEJ67Y
	 DYcGKJ5VbcnWTlH8laqIjVxzHgQ2xrvbhpzEfIRcThYNcEooQOXtL6+wAkH25HxjC4Nze
	 N3D8zPrWN8E+pMxGbAO8huUdffLTHDethzGcbkhlYq2DYk6b/fZJAjm33W7PwBPcYrMzw
	 aac24PsbamIxRSxTodfBnXnWcgxhCxiYiqwwsPTWzif4PkgiaqZpZqytvBvGWOi2ZPS6T
	 OVZ2Mh6zistNzjD/LYU4+TdKOouSKf5flPwiBfiEYjAcvF04BnnBZejtWBQRWMZKvAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390511;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2juQh2jQA+USY+yq4mggmenjNZJZEjFsdO1pkOM70sE=;
	b=20VzMnPhYQ3e58A+0hnk8qRtSl+arCbYM8/ZgtI4XNYeLzWhmVM4Wxjgtca0sHYV2Byv
	 Dsdph58iNUYb8F20B5hjM1XiPXjqEAcjSjUlkzOd2ak5uK8z9hnebrlPcHx1sZ7hTmmCz
	 YWaFPTamOqI4CV6p0SSdlk2GmNlmMBPd3qHaJp1pLaUh+ojSAVXpQOlj+QceZI3R8bvXe
	 OTreSOTO9g39B/lnQG8gfilrda7GMgqMQNcglYUzG2rBDuOQM6xNLXnYuSlzigAsZKakV
	 Rdz0g6F1ZzQb3Ub982+Xf1d9AaH46jd12e36rhpYfVHlnXt2owUZVH31LN2DHCkiLDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq+dhXiA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80496606A690;
	Wed, 16 Dec 2026 03:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq+dhXiA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390511;
	b=LmJhCH7I3+G0vjcVj3y8oKTei3Sj+pOy376CNeS2kQW9EcJRPRuoIGLPaD6xtFFxZIE5
	 UYDi6e7wsm8AiRHW0yXTpxIVYlXIAkxUSrryoSld5BAwqQGESQGh98QoJ031JFLTZHdaw
	 3ZgA+uj1TIpNw92vGOX0TI3xfmpmG3ltwEYZ/1kTjaKb+B6keFJTCZplXhXHTEpkVUNr4
	 0HtnloCzoyDIc0mnpwAHFTKzEb/D5+nVIPX5yX0MAvASJeiQkOuwU0f9zlcMnk0MolYtW
	 Oa20Bu3GRdQsMvlqeqvxjsTFLU4DHZyQ+zixqZHVzwfCqh0y/kfFJ71DLL/pD2Fn87A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390511;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2juQh2jQA+USY+yq4mggmenjNZJZEjFsdO1pkOM70sE=;
	b=LcCYY+JIkOZiWvL/y0LEh2uj+3XKAFhrfT3ZWOAEsGVrvl4X5qeXswRq59bXIJ23YsxC
	 pgjnahR70UiYy+ZxsQDiA0CBm+t8k11uJ+RpvqMQi0AEvp2qYO/Fz9KWE3Lre4Oq4njPs
	 zWbAKdbc+xvCRPlqYAHdUJkKcnbPSU90nkQC4E+EzaAILU9d4DWfOoFteHOxx5uhXgn+0
	 YSzO2l6OepzU/7JpMiTpj5GLmGC201jP+XjYmmE30Sn3PPBXe3LdT/qZegS5OSkCzZueE
	 yNkxWCsDug1Paa9d4UbRjkc0vvgKVCMxmYuGAocPeA5PxHfhlgOqImrgIgvgmm9+w/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4BB371F0156F;
	Wed, 16 Dec 2026 03:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390511;
	bh=2juQh2jQA+USY+yq4mggmenjNZJZEjFsdO1pkOM70sE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lq+dhXiAp5bndnfMPLYfEk/mXZIVdhUEVm4nUoNxSLKWljiJTwsI0i6LgG59DS1Wi
	 oRPMvIRxDUPunn1eWE6q5Q4Pb8Ig7cZtSB+WvwXoj4xgObKeVDPpFDQNSFkUQ2fxWz
	 J6hoxPDEEBWGaTmLyxLt00hBOwV7KYCDVHmoESfY66976v3QkkJjgln4ZGbdFe1gEb
	 l9dcIYM1FQIu+Tx8YqkYYBUlzng7gCEYj0jYjgyCXaGHcCbZ2oiu0WNDp9xAB/7p0W
	 /twhMG0ZHwvYREjPTzdc6k/R5yEfr5OBwt9HndIgsuAzhFPVmhu4dnXnR2XkeBPkS5
	 r3dQmzgzDtswA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A546654484;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:26 +0000
Subject: [PATCH RESEND net v10 06/10] can: rockchip_canfd: disable RX
 offload on open failure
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
Message-Id: <20261216-rockchip-canfd-restart-close-v10-6-5343c16241a2@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=1266;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=EvJP4wp8LEXjUpz2VtEFc2cnnBcD33flTJPNr1szA7w=;
 b=lOm2oIwhHho0uGynjzZOOkWqltq10citVh2jznmC16JIB0hq25e1Xip/4k910tdTrCT1Pmyw7
 pzg2GuCE2YbBQjwXepn+wyP/V7gQyzrEOZ5V4H+orh5TnkzFq1xWDmH
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

rkcanfd_open() enables RX offload before requesting the IRQ. If
request_irq() fails, the error path leaves the offload enabled. A later
open calls napi_enable() on an already enabled NAPI instance.

Disable RX offload on that error path before stopping the controller and
releasing the runtime PM reference.

Fixes: ff60bfbaf67f ("can: rockchip_canfd: add driver for Rockchip CAN-FD controller")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>

---
Changes in v7:
- Split the open error cleanup into a separate patch.

Changes in v3:
- Disable RX offload when request_irq() fails during open.
---
 drivers/net/can/rockchip/rockchip_canfd-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
index 59a79fe057e6..d05264605efc 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-core.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
@@ -747,6 +747,7 @@ static int rkcanfd_open(struct net_device *ndev)
 	return 0;
 
 out_rkcanfd_chip_stop:
+	can_rx_offload_disable(&priv->offload);
 	rkcanfd_chip_stop_sync(priv, CAN_STATE_STOPPED);
 	pm_runtime_put(ndev->dev.parent);
 out_close_candev:

-- 
2.53.0


