Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911876;
	b=Olr4qB68beUEH5emTLAYlnB1CnAFcK6v1HIZKe5HBaBiiEl0Bk6JOcAxkTntnIr6oPhz
	 JgKEQBLb3v8kYFFMQjczgY1cP3Z5h7crqpeX2H5QqafmdfkLXm+F4/YV5pNZKYPeeiNHY
	 jTIvR5mxn+gCKotDsGsjrrhdMzAaBO3Vo9bpk26zmUIxjt9GgDaBrhoGKVegju0kWoJ1F
	 rfoyr2Re+VnBUUDjTL4jPJ5AtuqAxUh/9s1X0Y8LDlwHjHIyy4rLlb0+xoMYTFuf19QPN
	 4YVPLF+4Ze9DOmaKlJgJv5JTD4LHRxMlSjUN2uYAUxREVxY4Y2QKfjBBvfM9BgyID1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911876;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=sbhH+sA0FVC6OhSQPz/dhUxiOiLK9O9gL2RU+kFXVA4=;
	b=Cdh3dxkjR7TIX5VNzrkJDeE1pmcT8C2qk+6KoTLPkdJg/Ue9KzfmAFS1JjeUh4/geaAX
	 +iWed2OclPdQs4gZNZWiPW6UrIj1pFWtLlQdSeAne5avploao1JUY+4mPXIkCvYG0Wf2S
	 L2CQVSrM705jv59+kP0Q3sJjDqtyR02/e8w6eixTy+VG+UQeL6IpzCRepDdMcaJGw0w09
	 kAm9VhAk5XUTZz7WDFmmqGyLtq7Zhx/+ShOO4pZUXhqpsLSk7Rcpvcyl+Akw6fH249fA8
	 HGk9wdWifCD5A2/Szlk3B8UXnQLcJt+vneu9UuUmRahxSjFNDepwdkVKkaqlEOqUj3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=C5R5vqgW;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 701A9606A31A;
	Tue, 22 Dec 2026 03:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 701A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=C5R5vqgW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=sbhH+sA0FVC6OhSQPz/dhUxiOiLK9O9gL2RU+kFXVA4=;
	b=C5R5vqgWWlPm6CEyFa+5CRrkq7N7vrKIYDxhXXbtFYTLtPMGoWRgrd0Rf1jgXG
	H5drhWf2e+OvKWr448CiKsvptHsx9lr82WlOvY5T9KU/k+otIo7G/QkYlwZF0Cu4
	Iz08c58Z0Xq490wq9QawqvNlZ9yFccKWHqHoHOC5r+isI=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgA35h0_9SlrleO_AA--.37940S2;
	Tue, 22 Dec 2026 11:57:51 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wA3P1889SlrgzkdAQ--.2454S2;
	Tue, 22 Dec 2026 11:57:50 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To:
 Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] can: hi311x: fix deadlock in hi3110_open() error path
Date: Tue, 22 Dec 2026 11:57:49 +0800
Message-ID: <179791186952.243262.14859141430025933332@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgA35h0_9SlrleO_AA--.37940S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7KF4UXF4rAFWxtF1rWF1xKrg_yoW5JryrpF
	WDtw45JrWkXr409ws7Zw1kZF95Za18Wry7GFWUt348Zr15CF4rKFW0yFW7tF45AFsxZF4a
	gw4UZrZ5GF4DZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcIj6xkF7I0En7xvr7
	AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAI
	w28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr
	1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
	14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa
	73UjIFyTuYvjxUfSfODUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUJCGspRmUYZAAAsY

hi3110_open() acquires priv->hi3110_lock before calling
request_threaded_irq(). If an interrupt fires before open completes and
hi3110_hw_reset(), hi3110_setup(), or hi3110_set_normal_mode() then
fails, the out_free_irq error path calls free_irq() while still holding
priv->hi3110_lock. Meanwhile, hi3110_can_ist() blocks trying to acquire
priv->hi3110_lock, so free_irq() waits indefinitely for the IRQ thread
to finish.

Set priv->force_quit = 1 under priv->hi3110_lock so hi3110_can_ist()
exits immediately without accessing the hardware, and defer free_irq()
until after priv->hi3110_lock is released.

Fixes: 57e83fb9b746 ("can: hi311x: Add Holt HI-311x CAN driver")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/can/spi/hi311x.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/spi/hi311x.c b/drivers/net/can/spi/hi311x.c
index ae90e6716de5..461f5a773768 100644
--- a/drivers/net/can/spi/hi311x.c
+++ b/drivers/net/can/spi/hi311x.c
@@ -746,6 +746,7 @@ static int hi3110_open(struct net_device *net)
 {
 	struct hi3110_priv *priv = netdev_priv(net);
 	struct spi_device *spi = priv->spi;
+	bool release_irq = false;
 	unsigned long flags = IRQF_ONESHOT | IRQF_TRIGGER_HIGH;
 	int ret;
 
@@ -787,13 +788,21 @@ static int hi3110_open(struct net_device *net)
 	return 0;
 
  out_free_irq:
-	free_irq(spi->irq, priv);
+	/* The IRQ thread may already be waiting on hi3110_lock, while
+	 * free_irq() waits for the handler to finish. Set force_quit so
+	 * hi3110_can_ist() exits immediately upon acquiring the lock, and
+	 * defer free_irq() until after hi3110_lock is released.
+	 */
+	priv->force_quit = 1;
+	release_irq = true;
 	hi3110_hw_sleep(spi);
  out_close:
 	hi3110_power_enable(priv->transceiver, 0);
  out_close_candev:
 	close_candev(net);
 	mutex_unlock(&priv->hi3110_lock);
+	if (release_irq)
+		free_irq(spi->irq, priv);
 	return ret;
 }
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

