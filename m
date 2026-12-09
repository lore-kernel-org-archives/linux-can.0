Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805636;
	b=RUVGq7ODdejBZDEUZpAfRWa61iyBYxQm4NZgLJnoy1YX9VC3q0l5HotgOp+O1IdrHRq2
	 HpIVs2cOulmlWbjByvgD2fD6RCSTvuUYngShr0ZLPnfF0jWV+i6CRZ34q2ru7zF3Z6k9r
	 +DNC/06WCAHCcKHKqRRAv/5ccvY3PblomHrhTjPTOHYJSYexnRlOiqi3AxCNJBXQAT0mu
	 mSUxjU/0mtzuy75akqBT1/wb69SG0G/mFjIoOlozQaFA84mqcNKsTpSP4c2BiMQ8XhjkY
	 ojFjal2HQ9xfoXAsX6gr2yjzp7sZ1u67ydc7K14nKgwZFX+wMOi8bQu8fHf0VMzSPvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805636;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4XV/3xIb9HrXLC4kRdiYFvu+R4L4MOYnDgHGBarUMAM=;
	b=X6vmQxInBgx3XNf2hMWrmtJVkVEoX921fMZ44Cc5/SxgGx9dW1+C8ZNGIQ1MkWP2Kqm/
	 R7YtzoTiiiqaNKhOEvg5SdTmnrfVyaDt4LfGAlHQYeNkQRB8r6MSCnlybHoJm1fPD7hr2
	 QkebrbKobq9HFHDjcaSeBxBam0J0Bfm3lS32UXbPxDUGAX/nvfjlt2fx8z159ilirCI48
	 ue/w4VrtwQklmKD64wcmQoMtAPkXhoCfc/qfEJKPKzN9HR2+1vNjL/udQashF/vuOXk7L
	 JjljWexbYWHpd5eOU5FkyROndEnxfbd+VuxTn9lc7z0PqnLk63pwKj3Os/GM2rTTJnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMYiJ+zN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8579F606A680;
	Wed,  9 Dec 2026 08:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMYiJ+zN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 744CD1F0092B;
	Wed,  9 Dec 2026 08:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805636;
	bh=4XV/3xIb9HrXLC4kRdiYFvu+R4L4MOYnDgHGBarUMAM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZMYiJ+zNoSPsF+K0CqZSRmMxsD3tkcNGdVUyJMdrLlKs0noIAUjpTwc7aRWWzlVjG
	 EErRWOb9DIVQ5YjpXaKYDovxDE5QDsh6YGrFUaEItNCvG3zrdYX1jV1b+eE5xGFF26
	 GhK1TGe8qdYKr7h9Q0nvVnIVkostZTc3MZquZ5CzzEFAlXT3NnvCjTPwb+hqb8H19t
	 Glu4jDEV8R3MoQpTd4BPzMrb/xzRJnYKcvQfsZlddz3JjU+x+b/90VV7NVC/GcnAJd
	 J4MXKxmGeR5mtFCIwFyzh8jWLylfnnyh/pMrA5GiYW/F7hf8EUAGgRxaVwVcL4QZwJ
	 SXhtUyhj+g7xg==
Subject: Re: [PATCH net-next 2/9] selftests: can: add J1939 test helper header
 and library
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, kernel@pengutronix.de,
 linux-kselftest@vger.kernel.orgd, fmaurer@redhat.com, o.rempel@pengutronix.de
Date: Wed, 09 Dec 2026 08:40:34 +0000
Message-ID: <179680563498.3144.3916092785660013665@kernel.org>
In-Reply-To: <20261207190025.3268261-3-mkl@pengutronix.de>
References: <20261207190025.3268261-3-mkl@pengutronix.de>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fixup "[mkl: use if_nametoindex() instead of
  ioctl(SIOCGIFINDEX)]" left the failure check and the documented…

--

selftests: can: add J1939 test helper header and library

This commit adds code shared by the upcoming J1939 selftests: C helpers
(j1939_helpers.c/h), the kselftest harness glue (j1939_tests.h), a vcan
setup and runner library (j1939_lib.sh) and a small tool (j1939_gw) that
sets up the CAN gateway rules. By default the CAN_RAW peer runs on its own
vcan, and can-gw routes frames between that vcan and the J1939 one.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-2-2491693ccb8d@pengutronix.de

> diff --git a/tools/testing/selftests/net/can/j1939_tests.h b/tools/testing/selftests/net/can/j1939_tests.h
> new file mode 100644
> index 0000000000000..df8604d65fa2b
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_tests.h

[ ... ]

> +/*
> + * FIXTURE_SETUP helper: resolve CANIF's ifindex into self->ifindex and abort
> + * the test if it cannot be found. Used as a statement:
> + * J1939_SETUP_IFINDEX(self);
> + */
> +#define J1939_SETUP_IFINDEX(self)					       \
> +	do {								       \
> +		(self)->ifindex = j1939_if_index();			       \
> +		ASSERT_GE((self)->ifindex, 0)				       \
> +			TH_LOG("failed to resolve ifindex for '%s': %d",       \
> +			       CANIF, errno);				       \
> +	} while (0)

[Severity: Medium]
Can this assert ever fire? After the "[mkl: use if_nametoindex() instead
of ioctl(SIOCGIFINDEX)]" change, j1939_if_index() in j1939_helpers.c is
just:

int j1939_if_index(void)
{
	return if_nametoindex(CANIF);
}

For an unknown name, if_nametoindex() returns 0 and sets errno to ENODEV.
It never returns a negative value, so ASSERT_GE((self)->ifindex, 0)
always passes.

Suppose CANIF does not resolve. For example, the binary might be run
directly with a wrong or empty CANIF, because j1939_test_main() only
rejects a NULL getenv(). Setup then goes on with ifindex 0. The failure
shows up later as an ENODEV from bind(), connect() or sendto() in an
unrelated assert, and the TH_LOG() message here is never printed.

The same patch already treats 0 as the failure value in other places,
for example in open_raw_rcvbuf():

	if_raw = if_nametoindex(CANIF_RAW);
	if (!if_raw) {

j1939_gw.c main() does the same with !if_a || !if_b.

The top comment in j1939_helpers.h also still describes the old contract:

 * errno set where a system call failed. Helpers that return a file
 * descriptor or an ifindex return -1 on failure.

Would ASSERT_GT((self)->ifindex, 0), or mapping 0 to -1 in
j1939_if_index(), fix this, along with an update to that comment?

The macro is still unchanged at the end of the series. It is used by
test_j1939_addr.c, test_j1939_base.c, test_j1939_multi.c,
test_j1939_opts.c and test_j1939_wire.c.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207190025.3268261-1-mkl%40pengutronix.de
