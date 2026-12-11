Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003421;
	b=5gb8Ax1fM7jEOHDbj7zqTVyTWotZQhe1buaBkF8IdpWEhdL3z1PwP4NglJBCroZ2nNxA
	 Cr5AlB4bqmVVhKlQePsfYZFODjieDE+vXj6niQ1c/2VLeGWGJUKLu/XPkYneTbPz+zjmA
	 XbPgXIZxxjTgHSLwEEVzJ29iJ0xUSPRAR88ZDWOJBla4Z38h+sAr1op6JBOVUgTyDLFAa
	 hnHtcVu25LQlPdEB+OTX9/b6qR7qTt5BkWLBnw2zF0csWxGqdEyd27vRZV1kdFFG5HIod
	 z8pJnm39LLzSdR1AQxC7LL5kybI1SyPbzMCuIqmGXQhCr5YR1dcm668S//xpOQqtJ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003421;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GYkwP0CHcONykVpKRMAA096pP6Dv3+CLND9ajK5R0SQ=;
	b=y0rX76jq1FlTZI4DSqMIjoNpHO8fRTJ3pgUAfb49T8nsi446yj8zR5oaELqh/nYZyI9S
	 8QBle98tzJGdXWOuzifdG7XLDCb+ObaAHQf74D2FJ+o15kcfp48zKxcpecwOCo4oX8RZF
	 gdvWHvX+teGXapYs1oML+q9fPUA1LBxnuzlDDbeCGGa9/HkQkYjJVlKQQOBGwGAXqGQQD
	 weg06/I8YbbA6msAWIdlUhaQCbq73tpTsDo7jukcdgOJ4P2XI8Y/3g61X6pALBJYA6g7d
	 2/y70Vq3pHBw27q98zIm9tkEePrUm6mObo0GtoR9Ufdo9ohF5A8KB7wfrmbfHZbFU1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Xiw6f53s;
	arc=none smtp.remote-ip=212.27.42.4
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB6C606A31A;
	Fri, 11 Dec 2026 15:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Xiw6f53s
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:5381:8308:68f8:4012])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp4-g21.free.fr (Postfix) with ESMTPSA id 25D0D19F5B2;
	Fri, 11 Dec 2026 16:36:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797003419;
	bh=GYkwP0CHcONykVpKRMAA096pP6Dv3+CLND9ajK5R0SQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Xiw6f53s1piFjCPwH1iv5quYhcOuwVQtpv2zm2gGeMYK7vUp7N0BkCav62ummaJ8j
	 vWSb1OJktTNVhqTpEUoX5tq0Wzm37kpKfS8ekyviFc8SqifNJ6XZPYmDOM05DLhpzf
	 MfitV7hw6EX7bNXpaAvopeKxMlxvyZVsgnGvkOT2fX38FgOdRdsEMyogy9IsBDWxb9
	 Kg1YD7w6AtTfPoX1pIFLcJP5rHO/15MHb1ih/benbLwJ733blvvesvmlkiVAcyRtFs
	 QaN7kkUKtUyiqjPmeoD0JZ8HyttgCme/txEOnTFvJSUqmjBmlteEuSk5aXeRJgvQar
	 r40QHL5HtIQ5Q==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	o.rempel@pengutronix.de,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH net-next 21/24] can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
Date: Fri, 11 Dec 2026 16:36:12 +0100
Message-ID: <20261211153614.102422-4-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179666533616.3148.10996511563907821892@kernel.org>
References: <20261206173931.2992820-22-mkl@pengutronix.de> <179666533616.3148.10996511563907821892@kernel.org>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 07/12/2026 18:42, netdev-bot+sashiko@kernel.org wrote:
[...]
> Would it make sense to return -ENODEV in this case instead, the way
> peak_usb_ndo_open() already does?

Same remark as on the previous pull request, answered there:

https://lore.kernel.org/r/20261204092058.21192-4-stephane.grosjean@free.fr

All the command helpers of the driver return 0 once the device is gone,
and changing that for all the adapters is not a fix for stable. This
patch only stops returning uninitialized stack bytes. Returning -ENODEV
could be part of a later linux-can-next cleanup of these helpers.

This patch is unchanged in v10 (patch 12):

https://lore.kernel.org/r/20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr

Thanks!

Stéphane
