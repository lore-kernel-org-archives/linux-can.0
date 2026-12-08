Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756477;
	b=5q3sT22uj8lS4EZ0ERpzY07HkhDjetkZOkkz+GCeBI6nRqEPqPZfUiPHQReyaKXyfNuB
	 yR2mKwCcNbtZEUEby+3ATfmsjBqPN1Bu/v+r60XaUdbljkTcF8Kt2Cklq5wVuvrzVJJCy
	 21VdF3oaqXfMQ5Llm3DTBTbOODqC0IvoHHhR9D7PfUL/vwsIof/hIl1uqp4WpGkwv8eu3
	 7ioTmVDixEk+fygmUQnO9s6MQB2eSAUOSp1cLWZ+8AF/QT5s1jPKrQ7TeZ+gUioLB2XEg
	 myrCDR5zazHsJgRjelFqeyw/o5QUiNTpwa7EsihxHttCtVf5GRMqSJ1TX+iDQptx5NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BOWEftAkPy/3w0sKuJXPiy9KxAhuqZF4IIa5TPfWv9U=;
	b=JlP2snNwqwSpyuvFSNo72q7xHJ2R70aC+wPE3nKBxTqNU+RegH8bM7n3ifxZ3RkcB609
	 9i7ZC9Cn3gsf2A6bU7BrUVUVwntg0MX27j/YSExTmkIjBq48smUctDNsB8Boy4cZjxO2l
	 28SGLh1H715FCxoFVfphAU8Zoct9XZ97gRFFkwFyqDDT8R5d8Y0EL8F6kH6FKKbYR9JWC
	 YeeOa9dObGHhI4GQdHmyChsP/dZSKsjd5j7cYjmZt5qfhk4VsAZvv2x1cz8qAkVxJajLy
	 et/IhYQljv4ejEj0DRYwn/7oVLbqfCGQCG1kYkPnkVnkaKBnc7lA/+MGga8Bi/C581A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVGXyeHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D62606A330
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 19:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVGXyeHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605DA1F0092B;
	Tue,  8 Dec 2026 19:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756477;
	bh=BOWEftAkPy/3w0sKuJXPiy9KxAhuqZF4IIa5TPfWv9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LVGXyeHUyiOe9AKA87CYCszD4PM7bUPy0sdQid9tHl0H6g0DKzj7E0vlH3LWp47BZ
	 K618D4Q3qj62UwVLwnbrbQCdzOvlGSLS55CcQ/XvWgvj9NwPmSZOlT9YAahnaG/MQZ
	 dAdztefKP/gyF4kwiBgvlj/ukuKabnloIXo/IZz+nQ3GbtIihJCi/z9E5JrH61jdPR
	 mXMwwJopTh4mLQcgO9UNC9NuLGbFIgojJYiE3054ekD6dPheGTACtjQsXew3eBx75d
	 o9q7rlgRQYolz5VADV97xYgPYwUo4FNapn/yjE9ojodLooomqfOB+WatXkVuSU7Yfk
	 PzcjhakkQxL9g==
Message-ID: <sashiko-outbox-257288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 3/9] selftests: can: add J1939 base functional
 tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190025.3268261-4-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
 <20261207190025.3268261-4-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 19:01:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: can: j1939_if_index() returns 0 on error, breaking
  setup check
--

commit ad1225c8b9c782db49d272e4f3d77798fee5c02c
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 base functional tests

This commit adds a J1939 functional selftest verifying payload integrity
over a vcan interface for single frame, TP, ETP, size boundaries, and
broadcast (PDU2 and BAM) transfers, along with SO_BROADCAST filtering.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-3-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_base.c b/tools/te=
sting/selftests/net/can/test_j1939_base.c
> new file mode 100644
> index 0000000000000..e36f5117a54ec
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_base.c
> @@ -0,0 +1,241 @@

[ ... ]

> +FIXTURE_SETUP(j1939_base)
> +{
> +	self->tx =3D -1;
> +	self->rx =3D -1;
> +	self->rx_no_bcast =3D -1;
> +	J1939_SETUP_IFINDEX(self);
> +}

[Severity: Low]
Can J1939_SETUP_IFINDEX(self) ever fail when CANIF does not exist?

j1939_if_index() returns the result of if_nametoindex(CANIF) directly,
which is 0 on failure rather than -1 as documented in j1939_helpers.h:

tools/testing/selftests/net/can/j1939_helpers.c:j1939_if_index() {
	return if_nametoindex(CANIF);
}

tools/testing/selftests/net/can/j1939_tests.h:J1939_SETUP_IFINDEX() {
	(self)->ifindex =3D j1939_if_index();
	ASSERT_GE((self)->ifindex, 0)
		TH_LOG("failed to resolve ifindex for '%s': %d",
		       CANIF, errno);
}

Because ASSERT_GE(0, 0) succeeds, fixture setup silently proceeds with
self->ifindex =3D=3D 0 instead of aborting with the interface-resolution
diagnostic, and the test only fails later during socket bind with ENODEV.

Returning -1 from j1939_if_index() when if_nametoindex() returns 0 (or
checking ASSERT_GT((self)->ifindex, 0)) would catch the lookup failure in
setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190025.3268=
261-1-mkl@pengutronix.de?part=3D3
