Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937468;
	b=T5nj05XsNBKDZcnovOQmnGdnukJ4RgaxOdcZIqVBTHgRM+8hbdA0note2RolHuSW2xuK
	 qaqyfNxbZkAsSiZENynfelCqHG12nJzNzrvtVn6oayf+JYAXgmaz8Gbjp++IScmxuG4OW
	 +b4jYbNWsAWE0013m5j4OG97f8Vl1uKKesx8teHY4MoYe/ZbF0bUSM7+AtaLT+wdBIpx6
	 qrX2QcpTbzHcOlhLqlTgk5El1kxkFqCG52lUmfU0NoGpOBtkewCCiBc4my5/aPxMXD03W
	 inR92IjD9qs44dmZP3xOsW+NEaZL75t5SsXyXuUvUmJSgTZ68QunkcrSuroiNmcnwDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937468;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pt47bUpa6GSQqswaxv1nDOpuhYljMkKvJYW/6w6NPx8=;
	b=nZCtxxxO16tVdfmK31I+gtGsqdO59WF5Twvs68qV6N5JsXVNxW/9jaOTgpCIXzl0P9Yi
	 nAWqCZOrcWkKzua9tavcQecmxXvxGrPmAz/inzuBJM08ShBIWoq9y/kk17/swJwksIQWO
	 orrSVgT56vt8w/KXbh+WvlKVSMJiXxL622DwP16SyOxW7BONRl4GUtjuuxWxTUtBeR746
	 SptaIEyMHrFJIXjVLkEZFkWXclKTOaxwYiY0I4Bv3n++7oYgMS472EzREH6ITAux3zmKB
	 IpCZCLj/n1OGZgp7Lzb1NscZncDv1SfZ8Ss0gS7qseMaRTxMxiK6S41Kmu5DdnNJrGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2z+A5M9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F7A606A31C
	for <linux-can@vger.kernel.org>; Sun, 29 Nov 2026 07:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2z+A5M9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937467;
	b=3ly8oCfvWirDv9zeJ6gcIR46yI2o+nOa1YVB60eFB7tOqoJgj4ncgDm5FUJcXCpgNc2z
	 lq6AXXBc0RRd2SGiqbt+yp+MaBWOVttIUS1jJbyTGvP0y4XAJNDs36Gdx6HXnMDDvcSzI
	 Boy9JY+y7C+InROdQ8BfSK4ejVkG8Ywxw7CdixpyEorSGmsaXoNSo75p1Yznuqdi8qacR
	 0TEitcIwure6Qv0AUb7GwqCZaliJCZPZ9yEByC2StRb/m5qO6wThkL8QCZUyEoJIsfXNB
	 hzTLythqG6yo9un+R2G7lSYvwKOuUEFshnZJbTl6Tr/4pRja45rndHOeoC9NyxGHiXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937467;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pt47bUpa6GSQqswaxv1nDOpuhYljMkKvJYW/6w6NPx8=;
	b=oANIMOVchYQh2PC4bOxAylw/3DySUqZMUzzg6hoQgRF0EiVDKzrE2le8/FP0Ds/ce0W7
	 59+6lrT5hCQJDFuuJNoH5s/SurD8fnTpMW/02CbtPUpi02S5FF8/xq4yD44FcErwznMp/
	 IZvcJXYsOw/iUa5ZJYRfhfMs+X1+egZVmRm0ZN1WsxA70cSaI3ER/+xNaL0/owb9YIzsl
	 4jAEIAbXtXOJYLmC7RW93yPZPYGY00DKn86t4LSDEIHaIXhmfdgNK13yk0EOfPCHHZKyY
	 3d8BIMr7+UqMjC5vtXWDl0Q2HZT+AWKN8lCGY29G5QzG4m4NwLdIERLiYy8D6lv7C5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1C581F00897;
	Sun, 29 Nov 2026 07:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937467;
	bh=Pt47bUpa6GSQqswaxv1nDOpuhYljMkKvJYW/6w6NPx8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=j2z+A5M9RQ4Mbstyo3I+1LcoRT5p05PfrJpzpz9OoZlRdU25onoIDTV4tyOTOHZtn
	 gZBQL6/D9yUA0nmNs3CS8GF2Z47mypKpTSEwlhis8jOR7ys9RIgAou19bxEsdoz7V/
	 n84spfTHzZGIW/+upby9yvKxmOOqYrFeoRDomlP+UjY5Q3iE0L9gZ1lkqEvepus0lq
	 1H5tyRkqrROl6R9dTPvFJ+sNNViOrcYheNGChE+XNE5ELpgNFYMVjDmuuOx6sBcpfH
	 hsmXzX9M/L8RIhA9DycbKx6X6rGxxeS+bDiY+UOUaJWl3+Rivyo2CX8zVTnaZeE47l
	 +U8xJapyOOHVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C5A84E390;
	Sun, 29 Nov 2026 07:31:01 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:30:58 +0400
Subject: [PATCH] can: mcp251x: remove the gpiochip before freeing the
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
Message-Id: <20261129-s2p-d91-v1-1-ba66d8313d99@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3WKjAt0US0NdC0sz81Rjk0RjU3NLJaDqgqLUtMwKsEnRsRB+cWl
 SVmpyCUi7Um0tAN1qpA9rAAAA
X-Change-ID: 20261129-s2p-d91-8967e34a3579
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 =?utf-8?q?Timo_Schl=C3=BC=C3=9Fler?= <schluessler@krause.de>
Cc: linux-can@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937459; l=2367;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=upBVEFWhizpYs3fUH4gRgiToK9GL5KhCFBFcasVvxtM=;
 b=YE2IfMK6Qd1xHNemHWg+GqTL3z0I0PZ4WZZYvazO9RnAGs20/KGtLF7vBNaS/fpgNCKFvAqC+
 fBiyIpSXKS3ARib4uAcYeOT9jDkLypEKWCT1wwSZsUO3FzUs04y1pjG
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The gpio_chip is embedded in struct mcp251x_priv, which is the private
area of the CAN net_device, but it is registered with
devm_gpiochip_add_data(). On driver removal mcp251x_can_remove() frees
the net_device with free_candev(), and only after that the devres
release calls gpiochip_remove() on the freed gpio_chip. Until then the
GPIO lines are still usable and their callbacks run on freed memory.

Register the gpiochip with gpiochip_add_data() and remove it first in
mcp251x_can_remove(). The probe does not need an extra error path,
because the gpiochip is set up as the last step.

Fixes: 2d52dabbef60 ("can: mcp251x: add GPIO support")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/net/can/spi/mcp251x.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/spi/mcp251x.c b/drivers/net/can/spi/mcp251x.c
index 0d0190ae094a..3d7950bd6b35 100644
--- a/drivers/net/can/spi/mcp251x.c
+++ b/drivers/net/can/spi/mcp251x.c
@@ -614,7 +614,13 @@ static int mcp251x_gpio_setup(struct mcp251x_priv *priv)
 	gpio->names = mcp251x_gpio_names;
 	gpio->can_sleep = true;
 
-	return devm_gpiochip_add_data(&priv->spi->dev, gpio, priv);
+	return gpiochip_add_data(gpio, priv);
+}
+
+static void mcp251x_gpio_remove(struct mcp251x_priv *priv)
+{
+	if (priv->gpio.parent)
+		gpiochip_remove(&priv->gpio);
 }
 #else
 static inline void mcp251x_gpio_restore(struct spi_device *spi)
@@ -625,6 +631,10 @@ static inline int mcp251x_gpio_setup(struct mcp251x_priv *priv)
 {
 	return 0;
 }
+
+static inline void mcp251x_gpio_remove(struct mcp251x_priv *priv)
+{
+}
 #endif
 
 static void mcp251x_hw_tx_frame(struct spi_device *spi, u8 *buf,
@@ -1478,6 +1488,8 @@ static void mcp251x_can_remove(struct spi_device *spi)
 	struct mcp251x_priv *priv = spi_get_drvdata(spi);
 	struct net_device *net = priv->net;
 
+	mcp251x_gpio_remove(priv);
+
 	unregister_candev(net);
 
 	mcp251x_power_enable(priv->power, 0);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d91-8967e34a3579

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


