Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376086;
	b=PIEKBhktshqhwrWcvI7zlMSzkOu0uJkC1sNp3EjrxWD2mKJZKKaLpNPsMu/P24f+3dGB
	 NW+BiOx8SpyWUgLZYbo3VM+Js6Mvz4qg5iALnGU8CkT7Pl7g1tyBXYNlRSK/rGT54CK0W
	 VkeVXjAngequdUWuxrC2C6GHGfFSTygm3gn1lXDpEna4iFIoj2kW3ecHbiw6EAKAeyTe+
	 jviNZFbgkMVlxw/PnzMQE+qeShl5TydoLvMO3TCaAp0H+f3YO7nPrNJbg+0lMtJaIFdAb
	 s4L39NzpLeBtaWC5yWIgFzH3kOiyFf/YFQezhAUzQZr7796AJjiFKyuSbtD7OwXhOsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376086;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sIhHXOG3AVuxXGDoFDyFWxl96uscGfAGm6/JPk1GQk0=;
	b=rNOKYXyi3cPnhuWnryP/mR8XHBcrICToMd1/PGtrjZBwI02zQtvLlyVveyeo2rauA5BG
	 lwos/15YodAq9VmtKoKLY/vvau59vp+PYTzSpGPdffZcb6ST5zNfLKxs6d92yQoatRLYD
	 4B+YuyTuowlGufBEEwkLGvgf9E6TMEOcala3nZFt1sxE1uJarsrrJfl+E7XHkNJIW6qI/
	 1RgQS6ud2TSPmcKtV+qXwaxwYplZW61WeHtjlJWwqCmMWZ/9sEBZemo7zv8k6t+rWQuWQ
	 lC96l/QsLvedfM/0fHbmCec+Tf85pfdneJU29AxpgX35DAaj7b9OEcql9Nx66Rp7Mmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Cy6iD+Xj;
	arc=none smtp.remote-ip=212.27.42.4
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4196606A32C;
	Fri,  4 Dec 2026 09:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4196606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Cy6iD+Xj
Received: from stf-laptop (unknown [IPv6:2a02:8424:8fef:6e01:4ccb:e0e2:59f2:f2f0])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp4-g21.free.fr (Postfix) with ESMTPSA id CCBB319F59C;
	Fri,  4 Dec 2026 10:21:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796376077;
	bh=sIhHXOG3AVuxXGDoFDyFWxl96uscGfAGm6/JPk1GQk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Cy6iD+XjZXVKRbKFsvoKNwmhNqx2QXGE4k+yYgCiCRxcy7eo8Hn49s7SQrqTukRIh
	 S4y4RoQ6xs9nuhmcgOOThs9lQ4tCUWZaDm8fSyRvgHHvT5t2HoIEAY0OoVLQOwu6Z1
	 y0eUmYR/FK44CiaGI7v2f2RQKQrfdp9DVx8gelYYut/VCzVfdG+d9NAbgps9hvx/4r
	 EuS4YZsDE61IyEGt/DbGFNtgXmIPKhHH4jUb73YdnPvKIfxH8fQUOd/lmt4gbWp0LY
	 IsFoZK9sP2gbr0z+a17y/mIRH38s828uxdBvDvuWttOiTAe0wbUTxIepJgPcXnzluk
	 YZ1QTZQ1Y8ZaQ==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH net-next 13/23] can: peak_usb: harden channel handling in PCAN-USB FD
Date: Fri,  4 Dec 2026 10:20:52 +0100
Message-ID: <20261204092058.21192-1-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179633953678.3146.7424646048119822986@kernel.org>
References: <20261202230853.2665144-14-mkl@pengutronix.de> <179633953678.3146.7424646048119822986@kernel.org>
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

On 04/12/2026 00:12, netdev-bot+sashiko@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but this test_bit() and the clear_bit() calls in
> peak_usb_stop_rx() only build on top of the preceding commit, "can:
> peak_usb: replace open-coded bitmask operations with bitops".
[...]
> If a stable backport picks up only this commit, would it
> fail to build?

Yes, it would. This is intentional: the bitops patch is a prerequisite
of this one, as its commit message says, so neither this patch nor
"reject records for unset channels in PCAN-USB Pro" and "register the
netdevs only once all channels are set up", which build on it, are
tagged for stable. If they are selected for stable, the bitops patch
must be taken first. I'll help with the backports if needed.

> [Severity: Medium]
> This is a pre-existing issue, but clearing CONNECTED on every channel
> before any unregister_candev() makes the shutdown commands sent from
> ndo_stop silent no-ops:
[...]
> The only path that changes is adap_dev_free in peak_usb_create_dev().
> The later series commit "can: peak_usb: register the netdevs only once
> all channels are set up" removes the peak_usb_stop_rx() call there, and
> with it the window in which the netdev can be open.

Right, the netdev can no longer be open on a probe error once that
patch is applied. That the adapter is not set back to bus-off when the
driver is unbound while the device is still attached is a known
pre-existing issue, on my list for a separate patch.

> [Severity: High]
> This isn't a bug introduced by this patch, but is there a use-after-free
> on this error path?
[...]
> The later series commit "can: peak_usb: register the netdevs only once
> all channels are set up" fixes this.

> [Severity: High]
> This isn't a bug introduced by this patch, but the PCAN-USB Pro decoders
> still have the pattern removed here.
[...]
> The next commit in the series, "can: peak_usb: reject records for unset
> channels in PCAN-USB Pro", closes this gap.

Both are fixed later in this series, as noted: nothing left to do for
them.

Thanks!

Stéphane
