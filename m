Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937472;
	b=uJ7wMjjNYAJJg2Az+C7RD9I0yrbEsY4Iu9e4d3007bomEZk+VYGXI+uHFf0xV3XQ6dRo
	 87VO6yBmaJBB5+qgWX1pRzfwd8FhWb+eiRjEH5mqMgw+T5K0TkMluxjVmphCPv+X2qfpU
	 s817HUTqK1T8PEsnQ+qRgGHM6kc2u4nY5YrvVZnOTi80HiQkKNYPF8uGBmk4WQTMmRC1d
	 EVNUmdXkQ1fGD65xua2QjtxAXbebdukPwNphloJTL+xVpClGe3NucpxLsVxUR5Zes4KB+
	 CAQEqQ9gyQWgNm+th+EHZCp7UIfUuR21kGyLcgoBedE/m63XukEvIPKrKHhComLRsVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937472;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i8uGRUpomFAwx+1ZAqS6jwIoKV+oObEBoU3KiH/a6iI=;
	b=C0Qj/2pqQltg8XhDAnrHqi95YYxOChmkdhecfOcVOg/uOqDy3qay6hi3O9q+3F7npA4w
	 Qu0MIUm3lagQVZeA6Sd5NvFubDoY3JjuLwo5eUuFWrG0QO+Wd/np4t0U4Ze/nyRJqMPpJ
	 RrVSVDwx5gUQ0jqSlhmv9pgz7PT0vaT88TbMxekaXmSpwgEenpvZN+fqrc52nyUpKnVLA
	 tpLdjynU+x0Kdrkb8B+HnC8wGjVebDRo8Ji+Dv3wGPOtSpJa1H9pPUuUNrOur1pWe6Fge
	 UDpPY9tmmuZo/7EhCgybz+l2Cj69kcYBt0z7UKUHG98PMS/GJw0glnDwME1MqBDtNmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnEX6d2n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C53606A31C
	for <linux-can@vger.kernel.org>; Sun, 29 Nov 2026 07:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnEX6d2n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937472;
	b=tnv1YPto5W/9+KaYAX09flDS4DKzALC9ZBL17uvCOTM+hxRBFFqWAZdesKEPo0jB14Nr
	 oLjNwmgvTucJs1uZzgSuB9UBbMUuTHFFJmYRI44ejdAvlX6UYV3ozIGIcsXTwtTEU7/YR
	 hh8/qMwQ9L5ZFXyBLdXkOKnf8mppetprLw+mjPyuO3J0QNdpQqTpUF+4pQaRb15DuuyXj
	 9PCPGX2QZfytYgAL+hxur13m9/J2r7NFSMzn5cnEWuDhr1543ydsrEvjv8tqw8FHoTGRJ
	 wuUwpYXmZCNM/GVcPOhn6+8vGA3A+qXiojk+hwX0qHXnJf0hhrf0AN859cXSP6E1uTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937472;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i8uGRUpomFAwx+1ZAqS6jwIoKV+oObEBoU3KiH/a6iI=;
	b=u+ClWdNCkx8LILLNvXcrq0F/pLu+RYWiuiXrhlHbae63X5Ipwf6Fo8uNWgmDZujYO694
	 c3ScsNyHGjeacTE9VjeLFiAgD4XLeY4TjBNJ/N/sq/LPDv0zx7Y5R2NBAkDxiJ0Hj+JhE
	 iwIJpXq2pl3hWp0OnL+FNd82XLW0zsljGGOXsNISm1lCbphyKhbptVvY2JkmZtFdhQb3f
	 nrlfy1O2uIVjHPjbfq9oTRjqEI1mlPYv7wbO0xJ4IUivH5O/DKaKQgcYjupPtLNe1HEjH
	 F7eL+82jnH7vIyGqhazwCyEJKC0kcIdZjcxba8ZntQBT58qeiatgv5pK2Kf5W6/iZ0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EDF11F00898;
	Sun, 29 Nov 2026 07:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937472;
	bh=i8uGRUpomFAwx+1ZAqS6jwIoKV+oObEBoU3KiH/a6iI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZnEX6d2nf2eiLYHMh32vmJCVXmughQ3W9SdIIKQYp1arN3Hqb/gZvKBnTvgwqn0Z1
	 GmvN/LUtBjCMnJ7McThGUS49kEM6zQx/lCRESVbZYUvvO1JORBlVi/xDBvuwTCa7qH
	 TGCC8dc662V+Nz5UvR4aLPW+SQYeyY4hdgAeIghv3ySxmSxuAxgxeuEasHezebigAb
	 bK+87DWn0Eo8hAt8ZKjp93AUtqDyWXFRG3tyx30cxrTd4nKEytf1uloPi3ZE/zBMvW
	 9zKO56oT4eIQxbnFPGPdiPifUSypH8peX2xYS2jPmOhza4Su2CuYGEcBnpAJNJ+WbK
	 hcRn1blMPlzfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B2A24E3CE;
	Sun, 29 Nov 2026 07:31:06 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:31:04 +0400
Subject: [PATCH] can: mcp251xfd: remove the gpiochip before freeing the
 candev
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
Message-Id: <20261129-s2p-d92-v1-1-3344fe3dca9c@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWuiE3V7FbEoBmOBdBBJ490Vy
 y/5z/Eg5JgEqsiDo5OF1yVAxxF0k11GUtwHAyaYaY2lEtxUX6JCbU1qTWGGPINQb44Gvr6nuvk
 tRztTt79zuO8HOLBYnGsAAAA=
X-Change-ID: 20261129-s2p-d92-21a54a585f76
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Thomas Kopp <thomas.kopp@microchip.com>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Gregor Herburger <gregor.herburger@ew.tq-group.com>
Cc: linux-can@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937465; l=2591;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=0aACfgX58NKdEwl9lWSohTFJiQ9rodaHQLN2xKqKhss=;
 b=mMWYuSEhXje3kID4x96JF/9oeclB/z3EkukRR8Cpk30rnd60aJHmemGrPBZUecIb1kfydSYSv
 fqXPVOgq+EIChRh242g3l6keHRhDA80N2llAPv2eR7rBF1tM0TkazGl
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The gpio_chip is embedded in struct mcp251xfd_priv, which is the
private area of the CAN net_device, but it is registered with
devm_gpiochip_add_data(). mcp251xfd_remove() and the error path of
mcp251xfd_probe() free the net_device with free_candev(), and only
after that the devres release calls gpiochip_remove() on the freed
gpio_chip.

Register the gpiochip with gpiochip_add_data(), remove it in
mcp251xfd_unregister() before the interface goes away, and add the
missing removal to the error path of mcp251xfd_register().

Fixes: c6106336ec2b ("can: mcp251xfd: add gpio functionality")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c b/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c
index f441f2265299..9f9e58fcc6d7 100644
--- a/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c
+++ b/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c
@@ -1983,7 +1983,13 @@ static int mcp251fdx_gpio_setup(struct mcp251xfd_priv *priv)
 	gc->ngpio = ARRAY_SIZE(mcp251xfd_gpio_names);
 	gc->names = mcp251xfd_gpio_names;
 
-	return devm_gpiochip_add_data(&priv->spi->dev, gc, priv);
+	return gpiochip_add_data(gc, priv);
+}
+
+static void mcp251fdx_gpio_remove(struct mcp251xfd_priv *priv)
+{
+	if (priv->gc.parent)
+		gpiochip_remove(&priv->gc);
 }
 
 static int
@@ -2127,7 +2133,7 @@ static int mcp251xfd_register(struct mcp251xfd_priv *priv)
 
 	err = register_candev(ndev);
 	if (err)
-		goto out_runtime_disable;
+		goto out_gpio_remove;
 
 	err = mcp251xfd_register_done(priv);
 	if (err)
@@ -2147,6 +2153,8 @@ static int mcp251xfd_register(struct mcp251xfd_priv *priv)
 
 out_unregister_candev:
 	unregister_candev(ndev);
+out_gpio_remove:
+	mcp251fdx_gpio_remove(priv);
 out_runtime_disable:
 	pm_runtime_disable(ndev->dev.parent);
 out_runtime_put_noidle:
@@ -2163,6 +2171,7 @@ static inline void mcp251xfd_unregister(struct mcp251xfd_priv *priv)
 {
 	struct net_device *ndev	= priv->ndev;
 
+	mcp251fdx_gpio_remove(priv);
 	unregister_candev(ndev);
 
 	if (pm_runtime_enabled(ndev->dev.parent)) {

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d92-21a54a585f76

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


