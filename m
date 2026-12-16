Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390590;
	b=wiHe9yikBRWrrvVFkfWv86JWEuD3dUxXPMuOAITbUXjAGATX5fYaJT/TI3eDn4lTJWRS
	 4+lBrVlZxLHMNVafBUL9zXTpZjge0XLe3Rdw7lmgR93xvBvW/W+a9A+e17P+KagTG3bDu
	 9aTMU0nKJTcpRw60TA5+ihONCYKPagTJG9xWn091yidsitJQ+S+9Zzt59yqRh+3yKsexf
	 wA756+9ChNEVB3D/A23NLH21caWDovGbxXUKyryAOjKew508fQHihJvYGz6+WMsQvAVtK
	 KSCzSt+d2HxEca64DA/nuNrhqA1Z80oB/7EZdQ9y8Dy0amqEhlaW2/7F7T6yU71E+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390590;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ngozymuG7237AESzthPonZ0WJABCaKwSzJ8YJKFGlUI=;
	b=Tizo6oZqVfYmC48gQeXNv9WhO3r1bSDW5qodGtelQ3EPi79cLEOSlFqiAzrVMz6kXWmL
	 4NqQBm7vdhgqxILu7kkgsFm4X3wAusEqWsWOpPXYDja/zYPC6dbdgFBJNEHw2I2PR7Vpw
	 inyE/Qfx2k6CF+y4LOPvwDpNqVg/Zi3UIRx9qpHC77B6mt8xjIYNhAiODPhmL4JTKNBVd
	 F0NP09Lyp+g/p59CEh2/OviMykr3HHWRIY9K13ckbj2P8OfLh99IbI5LMwlohGKe3YuW8
	 buhQA1xkZ5U/MGReZYG4BIghgZVUcfzS/TCF7+mquBPT+yIGOUh2uRkW4kM/LNPA7YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="thIGVzN/";
	arc=none smtp.remote-ip=115.124.28.194
Received: from out28-194.mail.aliyun.com (out28-194.mail.aliyun.com [115.124.28.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E59606A31F;
	Wed, 16 Dec 2026 03:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=thIGVzN/
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797390579; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ngozymuG7237AESzthPonZ0WJABCaKwSzJ8YJKFGlUI=;
	b=thIGVzN/OBMba398jGMKFIx3ik66kP32EkVN9RfGGrjWgDvhC08grnE3xf7nSeeEkwKUO56g8xbbCPVHrOExelWRTzWEyN9mah0wS8zins4YsykpIilhPso47WrYdE8SJ4O4e+RTrMQMage2CFNu1AXZJV/3oWr1t7gw6vOiXQ4=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08188173|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00695041-0.00176912-0.99128;FP=16007655338505421170|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kP-.AQ7_1797390578;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kP-.AQ7_1797390578 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 11:09:38 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] can: kvaser_usb: reject TX acknowledges for idle contexts
Date: Wed, 16 Dec 2026 11:09:38 +0800
Message-ID: <20261216030938.283389-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214082231.52693-1-zhugl3@xiaopeng.com>
References: <20261211090612.1807248-1-zhugl3@xiaopeng.com> <20261214082231.52693-1-zhugl3@xiaopeng.com>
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

On 14/12/2026, Sashiko AI review wrote:
>
> [Severity: Medium]
> Does moving this block change the order of frames for legitimate
> acknowledges, not only spurious ones?

Yes, it does. v2 kept a spurious acknowledge from injecting an error
frame and from recovering the interface from bus-off, but it also
changed the order in which a genuine acknowledge delivers its error
frame, its echo and the wake-up of the TX queue. That is a change in
behaviour for every transmission that is not needed to fix the out of
bounds read, and it was not called out in the commit message.

>
> Could the idle-context check be done first under tx_contexts_lock, with the
> one shot and restart handling kept ahead of the echo handling as before?

That is what v3 does. The one shot failure handling on hydra and the
bus-off restart handling on leaf are back where they were before the
patch, and the only change is the idle context check under
tx_contexts_lock, right before the echo slot is read. A spurious
acknowledge therefore still injects an error frame, counts a TX error
and recovers the interface from bus-off, which is what every
acknowledge did before this patch; neither of those two blocks reads
the echo queue, so the out of bounds read is still closed.

>
> [Severity: Low]
> This isn't a bug, but removing the CMD_EXTENDED block leaves two blank
> lines in a row before the context assignment.

Fixed in v3, the block is back at the top of the function.

>
> [Severity: High]
> This is a pre-existing issue, but can this modulo divide by zero?

It can. Nothing in the probe path rejects a device that reports
max_outstanding_tx == 0, and both acknowledge handlers would then
evaluate transid % 0 in URB completion context. That is not introduced
by this patch; I would prefer to keep this patch to the out of bounds
read and leave that case for a separate change.

>
> [Severity: High]
> This is a pre-existing issue, but this check relies on tx_contexts_lock
> serializing echo_index and echo_skb[]. Are there writers that bypass that
> lock while this handler can still run?

Yes, and that is also pre-existing. The reset of the TX contexts in
kvaser_usb_close() and can_flush_echo_skb() run without
tx_contexts_lock while the RX URBs of the device are still alive, so a
late acknowledge could race with them before this patch as well. The
new check runs under the same lock as the echo handling it protects
and does not change that. I'd rather leave that for a separate
discussion as well.

v3 is posted as a new thread.

pw-bot: cr
