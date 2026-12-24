Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145488;
	b=e3yo0/NzNZnoepd9VZ5ReAn0C+24llI+Ptve9WJ6bz0lUnGnmmqgVtjxmhesTCEJUzhp
	 ne3DehgNzS9Xrz9eT4OIPLxUoWrO81FhOmY0g9dmtoGQYQP2g5IehgOEaBl/UZMw0/cLM
	 jjGiCnNE+X55Wj/7si67i8tOf7lcZTB83gtdc8M2Lk6SsEht0v5QXK/RCGrY/D4+zDbsM
	 oocjs3NqRkqowKa+bTxwVVN6HCQqHiszgcuI74NE0o1s2HpttUkjXtpJ45P7JgL3Ko2dR
	 w1dYrBSwwuWEKjKvK0Sl6MAdFfkDWMlIwf21hG1F1Fi8+ANMh3q1rbAZ/ndPByil/JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=COe4UDazq3GZzBDPjTEo6/LhW1LyOGY+mdqFBl7yBL0=;
	b=ZPJdWvqkssvZErz1bhhUOMLQj9AIixpVPzfGWUo6L+nI3utJsvclRj7r0I1ste7nUgR3
	 /a7jVzlUfS6TjuljGJTTOfbi6V/IeMNDAwfpXKGzVUOnP0SpG11xJDxnrT5tAmtAG2IPb
	 eHs0XrySbdsMzORTvArWOl5h/SFZEqnZEKK7FfnYzqgaEemQ3y2cLJGpUuf1JuQdGpWVC
	 9uituRMRnwHpMZe8bdljhusuviCbecQq7m2BdRNp5fwYRXnNL5gOJMxUG116FA0SKA9ak
	 uFgJG91gr7X8/cYtjaPqfP9FznJUQ+ZnjV4tctM+kH3PZ+gfW4GdU3Gir61Hhm2FpjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=mwCrM5ca;
	arc=none smtp.remote-ip=46.232.182.229
Received: from out20.tophost.ch (out20.tophost.ch [46.232.182.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA32C606A321;
	Thu, 24 Dec 2026 20:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA32C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=mwCrM5ca
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter1.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgpnV-00C2Ri-LH; Thu, 24 Dec 2026 21:51:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=COe4UDazq3GZzBDPjTEo6/LhW1LyOGY+mdqFBl7yBL0=; b=mwCrM5caRFVQ
	1zIfS9PrPIhVFvfOAJUgGqFoaNR2cpDdTNfCgzPm6l/KHNb2N1Syk4Id3AOECwm2JW386zaI2Sv6C
	A9CmnrzHiSPUxHr0s7ctnXvv6abHRJmWK9CjAbZ54yQ+jCYcCmF29Yx+S2uj/zNAL3/NCaSe90w9N
	M2clQiLwgZqfp/Zao7AVmU304l28ERQ7EFx0vt+2AASOdGzr8Uuja+Pq6Vh/sJ2FOjbLp5PtKZe3F
	zlTaVXD15cTJFH3yODuPq/lHzgP4uGlgNQ+xROThoC6KdIw7iRWTZelXwsWBGAbgQMaHPeT3hIzrm
	Lqx/5nxMgcPzs3PS+zHZXQ==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:58210 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgpmP-0000000CgaO-2d9G;
	Thu, 24 Dec 2026 21:51:16 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: sashiko-reviews@lists.linux.dev
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH can 2/2] selftests: can: add a test for vxcan with can-gw across namespaces
Date: Thu, 24 Dec 2026 21:51:16 +0100
Message-ID: <20261224205116.1070846-1-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-286540@kernel.org>
References: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch> <20261223182614.3041744-3-benjamin.aregger@kognetwork.ch> <sashiko-outbox-286540@kernel.org>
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
X-Get-Message-Sender-Via: srv21.tophost.ch: authenticated_id: benjamin.aregger@kognetwork.ch
X-Authenticated-Sender: srv21.tophost.ch: benjamin.aregger@kognetwork.ch
X-Spampanel-Domain: smtpout.tophost.ch
X-Spampanel-Username: 193.33.128.221
Authentication-Results: tophost.ch; auth=pass smtp.auth=193.33.128.221@smtpout.tophost.ch
X-Spampanel-Outgoing-Class: ham
X-Spampanel-Outgoing-Evidence: Combined (0.03)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuXcEmUGg8cOi5uYaF4BeHUKkBhVSaP2ittH
 HjzNESYc+iu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMWEz+XC/umB+etN3+NHiLV6BMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKCCRzxM
 qBPch4y1a9An1moNx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/fSXnG9UVGwwG3TVan7mvtuGUA53b3S89drsuiZrSO2FVRSIb04bobyHuqWZTHywtu6zIOPaj
 B5CC9QDxFce+qd06UBc89/7GJ6vCcz+zUcmoM8sTSElbeCX3VDiiTdJ+H6N7rQRJuFdKcNP6rW0x
 shSd0iw8IRjLX6piKMyIReG8igmRjv5dGtiu2OPrxGc7z9+4dGWVKKMl6HOn2lNc3tLYPTjKO6H0
 Y0JUWlf0JMe2ffZKtB/URBoPhWryccXDuYGNA+YuKnSV2WhIcduth8UlV6C1CvSbfcnLEoRHRKnS
 hJ5I1OOma/AHQvXPkYYHh1el4W/mY5pZuUly87ruzXksSO+s86+ymbsWFk0r57BT2Vae/dje1dzB
 Od3OVjFSyfjP18degZoXnQBRD/RrWVc+YrdeA+pylPP5pLyydfdhia2EG8sSuOUO1WOu+eDAgP7q
 zwRPwlwL881dnk52JS2pjYhUKecK40Op0XuR+YLcWsL4y6YXj9P5tAVme4NRLlnvk3gOlL99qvl+
 ntLuGxCHZq7fyZ14C0BmAvd69eykjg+2u2Xq0vi9ODklDvf3Zb1qlcpH8gIXYbgJEH5y5DbJb9xy
 S+tAQsTIK1PXnWsyOl5QbcO5yU2ytBHGWWUC4KRbGENsa4QNOHd27kjK92bjO41FyBEqIaDudcVp
 lPElpx9Q3IxHTS6xjKudMD+cgurQcG5UQlYc9I5Z1z+TKZ7jST2mBQkLOamDGl3psRizYU/11VHU
 BS2mW4MU2E3YzE5TcgbaV5E/XB6aXHndFpXFKBkhLmvwPCxzOrp/hGz0lpahH/ZgcFPupfo/k8LP
 Mrwa3YLyWrtzWGxMLlOgfcVu4SzjDcsgMgu8rgmvI18=
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

On Wed, 23 Dec 2026 18:40:07 +0000, sashiko-bot@kernel.org wrote:
> Should test_vxcan_gw skip rather than fail when CONFIG_CAN_RAW is disabled?

Yes. v2 probes for a raw CAN socket before anything else and skips on
the same errors as can_proto_missing().

> Can casting these char reply[] buffers in add_job() and dump_jobs() to
> struct nlmsghdr * cause unaligned accesses?

They can. v2 receives into a union with a struct nlmsghdr.

> Can the direct exit "$ksft_skip" calls in setup_topology() mask an earlier
> test failure?

They can. In v2 setup_topology() returns an error and the test logs a
skip, so an earlier failure stays in EXIT_STATUS.

> Can the unquoted $(ip netns list | cut -d' ' -f1) loop in
> no_jobs_anywhere() misbehave if a named network namespace contains spaces
> or shell glob characters?

It can. v2 reads the list line by line and strips the "(id: N)" suffix.

> Should trap cleanup EXIT be registered before modifying the can-gw module
> state here?

Yes. v2 sets the trap before the first modprobe and records that the
module was removed before it loads it again, so a failed reload is put
right by cleanup().

> Should cleanup() also check no_jobs_anywhere before unloading can-gw?

Yes. v2 checks again in cleanup() and leaves the module alone when it
finds a job. The window between the check and the removal remains, as a
job holds no reference to the module. The comment says so.

Benjamin
