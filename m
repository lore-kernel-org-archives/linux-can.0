Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164874;
	b=CZAz1BM1hNrJTPrDjLp+RipSqu+HRp3hoMk2shT36NxmpaG7LcyuaOKRTIUROpAQjKj6
	 S7UMyC0t/XpgVXcPhj3anT+FieE19SrJGVsHxD9oQC8nLjxvuembSBRK7C+H2Rg3EOX+F
	 RpEbW6MCqgycA3o9aqMDWDUSNgCuNRHtlY4iTlIuTX8tYBOnGa372GCQe62tM0/o8vURd
	 +dGwMZ+fg6lpBhmyvvh9PQbP0l80youKRDgCma48D9NEadoBv0D+1wNiYO+yBdAMMREAI
	 2kXdObnb6RxPTP+txfY5iPoye1WylPZw8E81iyn1+jyIXZ93/dWw1XaMvjWwDCHA66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=vGoUh1f6DqeOHVd9SHxLfaYbuuGy7Gjfag6ZkeIxdI8=;
	b=V7txvos0yqlwrUeUCJGQwEfE512t+ejbCMWJfZgifDpqXG9hbfLId1yYSSuEx099/w34
	 yR+vDQgbd75PzlOFOyzAQ/f0Ea7rl85a20dXUYIK6j9o9bIthGunRZLG3lS2MWo4DVP9P
	 6j/+wWX19P8FrnajT3rI/KCG9rzUsCsfLDHqkTPDratCSq4Sanokc3yYXQWzySGtpzrs4
	 1iLD1wfQ0+9F2eYGaB1711mQiz6Fvj0iBcollveWAY2YQ3nDTKNueaSmQyRx2/SN4Hb4w
	 8CgSQKe3pcvJyvxMhzqEXFa5/qTecmdvCZocWxv8ro9QEiNxTr8eBgIyE44W8dQpg9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=Red26TOU;
	arc=none smtp.remote-ip=46.232.182.219
Received: from out10.tophost.ch (out10.tophost.ch [46.232.182.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98818606A31A;
	Fri, 25 Dec 2026 02:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98818606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=Red26TOU
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter2.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgup4-000yXK-Rv; Fri, 25 Dec 2026 03:14:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=vGoUh1f6DqeOHVd9SHxLfaYbuuGy7Gjfag6ZkeIxdI8=; b=Red26TOUM5NO
	wqbR17DuQONj5lO6CRli029lxCwQx8YWd1odO9VQRGPuPWD2FIWujn987hlwUFVQ5IlQqkwCwbSYL
	MaIBJRQZ43bqH4bvlDXQejJ0brYnRqMvUIRF8ZUzSBsVdmpbQ2AE795UnnpExANhxJAN/Wp39T6mG
	bHyeOOZIUGhu196fnfUvaRzCRM1Z29ZmTFh/fq+Pr3gmCJ0DSDB+pdM/5wUTs82nJfq/Ur0XwWS/8
	hEN8nqFsFJQwiBPKuVUAelWalETKxqHzDya5WykbR11MJiVqf06Oh9Xh3M32RQX5RQN7+Y4NLsW9Q
	u4PhmXCCSiY4wjkSmJm0rA==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:55522 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgup5-0000000EJXw-3PUS;
	Fri, 25 Dec 2026 03:14:23 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: sashiko-reviews@lists.linux.dev
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH can v2 2/2] selftests: can: add a test for vxcan with can-gw
Date: Fri, 25 Dec 2026 03:14:22 +0100
Message-ID: <20261225021422.2491622-1-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-287694@kernel.org>
References: <20261224205231.1118914-1-benjamin.aregger@kognetwork.ch> <20261224205231.1118914-3-benjamin.aregger@kognetwork.ch> <sashiko-outbox-287694@kernel.org>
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
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuVRqZ8wjmoEerWoZgjocW3RLph/MrIM24VL
 O3ZCbWqeuCu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMVsqg8nKx3lBy3I0ytyTfQMBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKBgVwOH
 o1Q5P5UfOQIL6Ibpx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/fSXnG9UVGwwG3TVan7mvtuGUA53b3S89drsuiZrSO2FVRSIb04bobyHuqWZTHywtu6zIOPaj
 B5CC9QDxFce+qd06UBc89/7GJ6vCcz+zUcmoM8sTSElbeCX3VDiiTdJ+H6N7rQRJuFdKcNP6rW0x
 shSd0iw8IRjLX6piKMyIReG8igmRjv5dGtiu2OPrxGc7z9+4dGWVKKMl6HOn2lNc3tLYPTjKO6H0
 Y0JUWlf0JMe2ffZKtB/URBoPhWryccXDuYGNA+YuKnSV2WhIcduth8UlV6C1CvSbfcnLEoRHRKnS
 hJ5I1OOma/AHQvXPkYYHh1el4W/mY5pZuUly87ruzXksSO+s86+ymbsWFk0r57BT2Vae/dje1dzB
 Od3OVjFSyfjP18degZoXnQBRD/RrWVc+YrdeA+pylPP5pLyydfdhia2EG8sSuOUO1WOu+eDA4GUw
 GJO2w1vVkt7yEhj8aTzCCXYLjxP17DXik6CcEpoWvJ9rhSvfZnrfvoBlR0nWLlnvk3gOlL99qvl+
 ntLuGxCHZq7fyZ14C0BmAvd69eykjg+2u2Xq0vi9ODklDvf3Zb1qlcpH8gIXYbgJEH5y5DbJb9xy
 S+tAQsTIK1PXnWt33cYHfcrpgTJ1rurefAJ1kZcKwm/M1AxzYvCn/OhvV2bjO41FyBEqIaDudcVp
 lPElpx9Q3IxHTS6xjKudMD+cgurQcG5UQlYc9I5Z1z+TKZ7jST2mBQkLOamDGl3psRizYU/11VHU
 BS2mW4MU2E3YzE5TcgbaV5E/XB6aXHndFpXFKBkhLmvwPCxzOrp/hGz0lpahH/ZgcFPupfo/k8LP
 Mrwa3YLyWrtzWGxMLlOgfcVu4SzjDcsgMgu8rgmvI18=
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

On Thu, 24 Dec 2026 21:11:43 +0000, sashiko-bot@kernel.org wrote:
> Can count_received() exit early with a false pass if poll() returns -1?

Yes. In v3 it tries again on EINTR and ends with an error on any other
failure of poll(). The script now also checks the exit status of that
helper call.

> Can add_job() read uninitialized stack memory from reply?

Yes. In v3 it checks the length and the type of the answer before it
reads the error.

> Does trapping only EXIT miss cleanup() on SIGINT or SIGTERM?
>
> In bash, an untrapped SIGINT or SIGTERM (such as kselftest/runner.sh
> hitting its timeout) terminates the script without running the EXIT trap.
> That leaks the created network namespaces and can leave can-gw unloaded
> (if killed between modprobe -r and modprobe) or stuck with max_hops=2.

The leak is real, the cause is a different one. bash does run the EXIT
trap when one of these signals ends it. But the timeout of the runner can
send SIGTERM more than once, and a second one can end bash in the middle
of cleanup().

I ran the test under the runner's timeout command on a debug kernel, with
limits short enough to hit it while it runs. With limits from 0.5 to 8 s
the v2 script left namespaces or a changed can-gw behind in 11 of 14 runs.

In v3 cleanup() ignores both signals once it has started, and it also
removes a namespace that was still being set up. At the same limits this
left something behind in 1 of 14 runs. So it is much rarer, but not
excluded: a signal can still arrive before cleanup() ignores it.

> Additionally, unloading and reloading the global can-gw module after
> no_jobs_anywhere() still has a TOCTOU window where concurrent jobs or jobs
> in unnamed network namespaces are deleted by cgw_module_exit(), and
> concurrent rtnetlink requests briefly fail while the module is absent.

Yes. A comment in the test names the window, and the commit message names
the namespaces without a name. In v3 the commit message also says that
requests to can-gw fail while the module is away.

The check for returned frames needs max_hops >= 2, which can only be set
at load time. In a normal run the J1939 tests have already loaded can-gw
with the default of 1, so without the reload this check would always be
skipped. If the maintainers prefer that, the test can leave a loaded
can-gw alone and skip this one check when max_hops is 1.

I will send v3 with these fixes once the review of v2 is done.

Benjamin
