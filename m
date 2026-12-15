Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348147;
	b=ZIhrfsSfdMKbq4rRqfRzERqrANEQfXjVbmKDFsuEORAeLjOguK9dOVlIiXbhrKMfjcWA
	 0xovR6F1A1XPV/ZpNkmedf0EgyRaqpvAMTBs9a8ldM4HVuXa7oTTjnGFMev4wvooAqtqQ
	 EFsfQ02lt27IBeTy0cdXxavQ74I7fO/g+5ZI4KHgVDDmYPeoRgUUGdyc4B7HS3KUIZl9d
	 EK3MexP1QaukIbC4N6CSpzEmtYENyHD5chYK/W/yI0WFwnDw1UQ1WG1tj2JG1fJw/Sy5k
	 TMERsAoOp/829Oa+Kjue9X7ZLmzlzTA8+tXzDyXTeVi7MNmeDykmCAYzYv9AiUYioSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348147;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5BTFJMUcf8UfvGdzHxGtBnszLP3+EAu3mzWwQvxVKsw=;
	b=E57oJqzr2vBH4XAhrisCjWG4IH3dLjN9ujhTP87it88FYhsPziTqLqLw2NbBM0Uoguv4
	 5XH+/YcmZXt2snz4e7q+WAMo1+cWCX+pvVD3QNPpuqhc+r/lJGsfYWZxJNnmLchBmCdh1
	 qNbimxuIzDhZoDSRanBQTYryobNkPaWKhh7Dhp/G8hqf26TKgmS200oIzK9G+l+OzP9r9
	 umsF9K0Uwu2oPlKLxFd47jBVH7ESY1OOKteHyZFjI7eEHfequPFa8B2LMXjbAZR9zpVVz
	 bom4sdb+I9skZ+JP54vGbbefP1ZJbdQA0zISZHTnJ4Y1HPrD91pQyqONYefEkZJng6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Y5Su+wQC;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F19606A31D;
	Tue, 15 Dec 2026 15:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Y5Su+wQC
Received: from stf-laptop (unknown [82.96.140.143])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id E046C78035B;
	Tue, 15 Dec 2026 16:22:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797348145;
	bh=hfCe6oYXdxBozMf6jrHcF8lIBMmxqL8N28HtTDKvA+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Y5Su+wQCbkgzBZ3gh9z6t+xQisEBmSyErlkd9vehmzULIUjePDYFKi4VKnq0XSws9
	 eakTrltf1QOdKtXq+2kbHUdjdayTnA7pb5nWiLlhg7eZC6JMVI6qiA9DINxylc1Kvq
	 nXutqko5S5NFa6VwvhuOYzhTu7CPEfGPViQjioiCz4eaR+ZOT1o3BSmsx4oGmpPm5I
	 hWkNbsRDpcLNRI55O68nm+IqbfYx13ZJVuaBi1mWTY66DdypJQ5LLAH48FW4CzyMYW
	 S2gRkmgY2PYIQUXSstKsARK0VJRejHCJERr3oI3V0qb/bR2mmtSLGVm0WFm7/0u9o5
	 LqF1uIBGF4jog==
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
Subject: Re: [PATCH v10 07/15] can: peak_usb: reject records for unset channels in PCAN-USB Pro
Date: Tue, 15 Dec 2026 16:21:42 +0100
Message-ID: <20261215152145.33087-2-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179713761751.3133.331873182762176585@kernel.org>
References: <20261211-canfd_check_channel_idx-v10-7-dae38e6429e4@peak-system.fr> <179713761751.3133.331873182762176585@kernel.org>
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
> - [Low] The commit message wrongly limits the scope of the bug, and the
>   patch has no Cc: stable.
[...]
>> handling in PCAN-USB FD". The window only exists between these two patches
>> of the series.
>
> [Severity: Low]
>
> Is the last sentence accurate?

No, it isn't. As you show, peak_usb_create_dev() registers the netdev
before dev_init() in every kernel since d8a199355f8f, so channel 0 can
be opened while the slot of channel 1 is still NULL, or after the probe
of channel 1 has failed.

[...]
> Could the message be reworded so that backporters don't conclude the bug
> only exists inside the series? Would a Cc: stable tag also be appropriate
> here?

Yes to both: v11 rewords the commit message (both cases exist since
d8a199355f8f, they need a device that sends a record for a channel that
is not set up, the patch does not depend on the rest of the series) and
adds Cc: stable. I checked that the patch applies alone on the base of
the series.

v11: https://lore.kernel.org/r/20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr

Thanks!

Stéphane
