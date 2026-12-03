Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268275;
	b=XjUpjjATY0+iv7xRXWsSkGaQTf7TKzD7mf43Ghdvfj3Pv/VX8Y4t2L7la4j6gYTNFNmZ
	 OwTxpNREbNb97my0hXuQkAfKAZkfIqoMcJNzjxfXE8qMJ90DvH7jCYG3eQosmBZVahr0u
	 Z+oZRmbGwJ/RNUc3UkBTl5jGZ6eTQZ+4Md44D07kZjj2ZOUta721r7fPnTARiSzPtCpj7
	 2m5Z6SQ+kbxw95wmrpukMWZSN6cwTzS57NQ3r8TtqiGDIwNftm2ntRcmZTMlOiaM/9I2i
	 YCo5jnYcpId/y1dkm9yRaQD+2SmU5j1Km+1JYgv5rcZpNPW7jiCQKX6OC0PiFQTEcyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268275;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=MTg1O9Jimj4A3v/SBhGF8XIG6eZJ7byQtpAKKNr6ytk=;
	b=lsFIO+krPCMuwioGbLTHiJpw2OYxEvtpMDLh+wdv7Yfxe1U+K7Z4C3dxjVJqsm4C+tZU
	 09ajNarj0YiTori35rLq2lmuDLWJEO08iex3LPKKPqav5wSCtjafP6T4HaeexyrEYSihK
	 SO+DqH6C7+NtZTiRlqqpxMjaJsLoRgPZx62Cr/+zSF6ucSb0KF6zvWoK4pDyPhYgjGaF4
	 hskmXjkB3ao2Fp8bqAOEYHh4ufGvUIwjdoWgk4Yu8Z4ZK9ATuoQLwAup6yTxaAqHpclur
	 R20iYIBGHoeh8zC1Np+D5TnVJ6TkFvVeTuhHhgNhb0kGRL1wOUZpdSHV0LVrs6tNVpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7535F606A336;
	Thu,  3 Dec 2026 03:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7535F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAC3wJHs4BBrpXhFAg--.1606S2;
	Thu, 03 Dec 2026 11:24:28 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] can: c_can: Use platform id data when OF data is absent
Date: Thu,  3 Dec 2026 11:24:26 +0800
Message-ID: <20261203032426.53529-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <akPwf-nq2vTAlITA@monoceros>
References: <20260624054927.22851-1-pengpeng@iscas.ac.cn> <20260625054152.68413-1-pengpeng@iscas.ac.cn> <akPwf-nq2vTAlITA@monoceros>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowAC3wJHs4BBrpXhFAg--.1606S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYV7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_JF0_Jw1l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr
	1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYx
	BIdaVFxhVjvjDU0xZFpf9x0JUD-B_UUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Uwe and Vincent,

I haven't identified a platform-ID-only device that exercises the
failure I described. The platform ID table in the driver establishes
that the names exist, not that a board registers such a device. I
therefore can't justify either the fallback as a regression fix or a
stable backport.

I'll drop that claim. Removing the unused table, if appropriate, is a
separate cleanup from handling missing match data in probe.

Thanks,
Pengpeng

