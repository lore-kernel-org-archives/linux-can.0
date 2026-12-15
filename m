Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348163;
	b=GE5KB/hJH1e/1siU78xnuJGE+jNpVJohHcEpy801uT4CRA5PfvTaBJ6EwjiqT+2g258w
	 q55CMq+3REZH2Aj/WZQRZmI4uCZ3eFrimQUFsUXkALewRXPVfzrrwMt0dhqkfJqPW6CPq
	 C+9Sa/IcipnLJxqprWzQSP7cQkSHWw8MhSE1Wy21WU4pRXrZZrOXLKK9pxUzvxpDWwN99
	 gXIxjT2ThCWaa7kNEImEqTpboD3sRXQLeYPB8MSL9kQQJ9pL5/j17QQwsCbVw2TCk2s/O
	 n9/30sOeGD2ZC1mV1fbh2EcsMRWIGeW6QpvdC1wCHYVsiE3Qu4c6LVyJi9pqqz87fDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348163;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=48r2qhfyFxauS6MgAPY+A6AbvwDML+f5aM9QSq6oNvQ=;
	b=sMU6YzF+pLvSmYFBveXgwpfmjOUceyCOpU9n+016Obb/5Reir+MAx/1TYG26yQoiCCiX
	 FIixepoE1DgHV6AwegGLug4O4AoF9iotNPBTQcoAql0Wx5XF2gJFjrypw/IzWv8dOJMha
	 KG91HIcMgk//WKRePGbgoZOO4ic2hJ8mfWTErQD9MlD5A/JnWYurWUx/VFw9L/W39vfhw
	 yRPiPTuo6EkBIC+W+s59xKPB5vDiOlw8iDAqf+KeaEBAtA269Lhsd6pMwIT7WtmjZsvjQ
	 bYn6CSgVePHab7+Q5uFEmtuVNXMRIJHzhR8NRG0s/2zfY6o4hqHACNnQb2CVA80dd+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=VqAtBB1l;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B82606A31D;
	Tue, 15 Dec 2026 15:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=VqAtBB1l
Received: from stf-laptop (unknown [82.96.140.143])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 96175780503;
	Tue, 15 Dec 2026 16:22:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797348161;
	bh=NJrolJOe4z9VW6yY4yV4Cf3hg73/e4TpehodxPdX9xs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VqAtBB1lWU/eX/ev0hE5msfzAFSZ/2s4WzAbpo6G1DWOL5FrgPeffW5hDwmoxRZez
	 WMWnudrC2801rlKyGa4HICLNZ1dun2fd2vsD2thj5WGA8amgf5XGt2OCuQKp4CeD5H
	 Di1q3j+jUdayjTzS9gHFk+KN01wd9BK6z64fIv502Glz2FSrgv5A1ascmflIWMP/B3
	 vNjH8Zr2DT7PwnJI9ifuri/JMcUXA5VKj+0b3six0TkcA9h9Vp+r1u7pdlRHocznfm
	 dr9Wl/LKGkwo6GpdZ+ysCXqp4avIno1Qk9s3FGDE/DfnKwDjXq+3xO/0xoQH2BmYN6
	 iZskJbUX/BS1Q==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	wg@grandegger.com,
	error27@gmail.com,
	lukas.magel@posteo.net,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tristmd@gmail.com,
	tristan@talencesecurity.com,
	stefangun@pm.me,
	joasantonio108@gmail.com,
	kuba@kernel.org,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH v10 08/15] can: peak_usb: register the netdevs only once all channels are set up
Date: Tue, 15 Dec 2026 16:21:43 +0100
Message-ID: <20261215152145.33087-3-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179713761896.3133.14123232738441270694@kernel.org>
References: <20261211-canfd_check_channel_idx-v10-8-dae38e6429e4@peak-system.fr> <179713761896.3133.14123232738441270694@kernel.org>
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

On 13/12/2026 05:53, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] If dev_set_bus(dev, 1) fails, peak_usb_start() leaves
>   PCAN_USB_STATE_STARTED set on a channel whose open has failed.
> - [Low] The patch moves dev_init(), dev_set_bus(dev, 0) and
>   dev_get_can_channel_id() in peak_usb_create_dev()…
[...]
> If the dev_set_bus(dev, 1) call that follows fails, does
> PCAN_USB_STATE_STARTED stay set on a channel whose open has failed?

Yes. This is the same issue as the one reported on patch 4, answered
there:

https://lore.kernel.org/r/179713761617.3133.10991727130789855106@kernel.org

[...]
> Would the error path need the same clear_bit() and synchronize_net()
> sequence before close_candev() that peak_usb_ndo_stop() now uses?
> Clearing the bit alone may not be enough, since a sibling decoder could
> already have seen it set.

v11 sets the bit at the very end of peak_usb_start() instead, once
dev_set_bus(dev, 1) has succeeded and after the CAN_STATE_ERROR_ACTIVE
store. A failed open never sets it, so no sibling decoder can have seen
it set, and the error path needs no change. The commit message of patch
8 now explains this, and gives the test of the failed open (a
test-only hook failing the open of each channel 1 after a successful
bus on: with v10 the closed channel still received the frames and went
ERROR-ACTIVE, with v11 it didn't).

[...]
> The later patches in the series don't change these helpers. Should they be
> converted too, or should the comment be reworded?

Both, but not in this series: v11 rewords the comment, which now only
claims to cover this message and says the command helpers are not
converted yet, and the commit message says that their probe-time
messages print "(unnamed net_device)". Converting them is cosmetic: as
answered on v9 07/14, it is left for a separate linux-can-next patch.

v11: https://lore.kernel.org/r/20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr

Thanks!

Stéphane
