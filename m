Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036271;
	b=YNisLsr5lTsGCHZGPGLlcYY3yqtMzLtKIu0cL7REBQQaMfQGlq4OBKMd07o3CdVbFAwF
	 92hqimlEkq8ldJINnZSuly+GORwI+MTYL2qSxmxvWYi956mep6mH0vWI3fYpA5He7Fktc
	 7hnGur489da25Vgj0K5VE+381Vcbo4Z/UZsIqsir7HpYZya9AyA26fkReRKClAcFqrwPq
	 N30d800Td1eGUp8L7zVYSwfaSUuArC7p14Tmxd+xVhBZjBQzTf5GErqcu0ia5ZL7g8JDl
	 +ORhqzfs44fztlFe7v/l85f3aAYUheVury1QhHXTI4ShKqqxuhxBZLfFfTL3DNGqANQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gHxYWJC2qhfTEgx4uZnMLB6lwc3dnOR1v+qZoeFLuj0=;
	b=Q9tGxdKPEDmm1XmscX3EkJ+lFE4qYZNwqMcdB230OeNwwgHqcpoI8XQO2ejOZA+0ons1
	 ilDYbeXSrmPcDxIVC1qt0CJ/us4an2ThF2/GvZ3TzG/xlHrHRWI3W6B4bvlIZFCjIhRzL
	 rK8J7FR67va91UiaBV6Qjrse0HlsS6Y0UcuVeCrhVcli11vc+O3CmMUnSGvXG1DWfwahJ
	 DQRkt2ULfIQE9RS+U2ZXeZ7vgMy/pvoRC37A4UgF9HUVHC7U/+czZQ/vc3eatvdzxm7me
	 BkkryFad+OEBrEzTruBxfZDgvGDws8l4UjNXrs6kUZ3uX8PLsOpO6MCib3rl3Bi7iVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=fDWt7+A4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4665606A332
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 10:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4665606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=fDWt7+A4
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4395d31228so1775448866b.1
        for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 02:57:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036269; cv=none;
        d=google.com; s=arc-20260327;
        b=X+A9a6LuY0cXa40iFx303Zi+pN+XN5oQpYkTUOJeJFpLlwGpOYlh3d5DuVs+DM2hQQ
         lzK0IP3AuxGOae+Lz2GtZR1iWG5ILP2LSTuJQ6a6XJIpYtddcZl9f8FdBQ1OgfKyub/Q
         LuGZYhFPrNlZDKwyjIwkfeck3o4Zje3SEzKyCt9biCXV2VmoMt7XRVVfhg6buUm2l4uZ
         auAz3efW12pJnyUTE5ToSuuytbhSv/Bs/EgSQwQ5ksITng4avR8repN/fd9j+n2yAced
         ux0nerKg2GBx1ei5Jd/pf5Wb9h/evAdDtJoJht7Kk4hJx4mGTJyJMf5huTFHRkYMzu2i
         S5UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gHxYWJC2qhfTEgx4uZnMLB6lwc3dnOR1v+qZoeFLuj0=;
        fh=w9Zj/qY7+kxFk50g7A7UiZboP4IySlxwHw6aev3p71Y=;
        b=E3KStfEKuxRapFLxpnGlBPFmlmTcfHx1tWHuWlESJdNC54xMkBAAZ/wRYgkXKUcDOe
         l9NK50e1NBByuYG/+GVr5srvdKY3AqVuMl5nVKMZ9gMtY/0vWhKIw39O0eep9ciHKHGN
         YS7X0yOzh5LW+iP78fNEcX/Foqj8iJVCHmpPQQXlBTp0eS9bylXsxR7dJu9DhDapkoWD
         5EcL7v3SotqINlfKvvICyV6tlsfj6m60+b+pRqA75Ftn03JqEXYol306tXItYiagpuDs
         l433xVZM569+umHR07ACgPK8R22hV9A7+l9ip4gMgtogoOmAVGCyq/Dju1jogm9Kc6El
         xxBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796036269; x=1796641069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gHxYWJC2qhfTEgx4uZnMLB6lwc3dnOR1v+qZoeFLuj0=;
        b=fDWt7+A43C9kfjLLPzI/SXwxsLTorAdUnJzYQ/b9QiWmCswZ+V2ywT0kc6zA0i6OLt
         xNJ4ZzkPROJV74qdwcHI/vOO8fQAj80NgYfgWBPHuTdHQigAy9Fggy7LYqHmsK6V4jdT
         0/6hroxN2H4g1SXSXlKwZ2PJhnkWLsRXepwi4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036269; x=1796641069;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gHxYWJC2qhfTEgx4uZnMLB6lwc3dnOR1v+qZoeFLuj0=;
        b=Mg7L3SThCcevbZQBRma9rcHP18VObiTOfvnIUBYytGTCWAafuz3eeYbQcUTimsOSCB
         eHhbJm3U0G8wbcVADGvC8NsN8aP+klLkBmHkhM4lyZbsel5pfL/XCwFSusSndKvO1EE0
         UE0Up28403rp5x9KOncwnjcmiL7YG0PPq5dJgyCvN4v3GuE9twNnhgTF4k39oARcXW63
         rrSsunLxfX4m4YqVclIz2Bcnp3WhdBBGK6jd31aMyFsDRN+KGIpWFrUWCIjD1uU6tnG9
         BsUjy9Xe38MT/CgJ9ONk2hmSjXxHbce6nSoBmrerYjoRQYixgNVGVnVH1Yga7JHVLHWB
         IOkg==
X-Forwarded-Encrypted: i=1; AL+hErE7EXf0Xz0wjGonqqZOhwCmnB2KCeLhSDTB19TMf9TvlTTRXUd5WAfCcEd51MQZUlOB083GwUnFUY0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UzB7Azg4t2GFpz03XrqjiKWCDfiV/4s9jgF1SJH/jdcdf4wJ5
	FcGtbUMhk93nK2UeiEYJ88mEWOC8oWa81McbkOYVsepJLgku2mKNGQsGL8qwPpMIFRCRAashAbX
	6/A+LjP6bliVJSSF5kuHV3PBvIJxytElSTtomcb+ieQ==
X-Gm-Gg: AZFdTZejmqEO16cCzv0dDaSpksN9UeRdZoYq3n/kyY+L2Kd3AJcPdO3NS8fTDjHU+VB
	lS0iHM3axjoKLhOiLzNwzNg7vG/YQdmyivoq3fFOJAICkemxkD+cqkx5UfHZao0cHxyJ+/CKGko
	IHsEK6BICZh61QX4cnbz/jdIHAacQ9MnhAKAJ2SwvreMphMguoxAK1POjycZjKX8+KOftxpXF3T
	1O9KG1a9M65YzKk6xYsATpjkSREyjzSCBa6pqeWFfkAZKMyhEdm+9hYJTtMd841XCb5arMdcAVo
	gCd7Od+qjLXrk/Q4QrQCZ7aFoXZETU4LBHjSo3sIW2wS1BCVZPEtwI1IBeCMYngqM9KmhkmdNeL
	NTAYyIXHJziml2kLdOlkoxxOLfZ+jRzRHtx4901FBtiV3PYuOPYQRPbbHSvZdIj95wl83baNHQo
	SFIZeBr3ewirENqss8j21xypgGWwtSFIqDQP3FG4mjPPAsMAMwn0grD5aE
X-Received: by 2002:a05:6402:510f:b0:6bb:bf76:379f with SMTP id
 4fb4d7f45d1cf-6bbbf7638edmr4468003a12.31.1796036268975; Mon, 30 Nov 2026
 02:57:48 -0800 (PST)
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130033422.2143435-1-piyus@iiitd.ac.in> <aw0qLO4QmE5Kg_ux@pengutronix.de>
In-Reply-To: <aw0qLO4QmE5Kg_ux@pengutronix.de>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 30 Nov 2026 16:27:37 +0530
X-Gm-Features: Aa3M54oo5u4WB14S8TRdnuhyYPAW5Uow98crkAdjDUAjDQ4qoAOjQMQoB4PPs3o
Message-ID: <CADq=QSxPyEMnXH-P0rxX0ftC5Th2VmzuwNh98_cgCe13M-PCcA@mail.gmail.com>
Subject: Re: [PATCH net v4 0/2] can: j1939: the NULL session skb, split in two
To: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Robin van der Gracht <robin@protonic.nl>, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Marc Kleine-Budde <mkl@pengutronix.de>, linux-can@vger.kernel.org, kernel@pengutronix.de, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Oleksij,

Thanks for the review! Both patches are out; 1/2 first, as you asked:

The NULL-skb mitigation:
https://lore.kernel.org/all/20261130101232.2464732-1-piyus@iiitd.ac.in/
The DPO range check:
https://lore.kernel.org/all/20261130105233.2512536-1-piyus@iiitd.ac.in/

The range check no longer depends on the mitigation - it can be
applied before it, after it, or on its own. v4's 2/2 did not apply
without 1/2, and that came from a single hunk in
j1939_session_completed(): the message lookup there uses the window of
the peer's last DPO rather than offset 0, which is a separate bug from
the range check. We split it out, so it will follow as its own patch
once the mitigation lands.

The range check is also not the patch you saw in v4. The Sashiko AI
review <https://lore.kernel.org/all/sashiko-outbox-240339@kernel.org/>
found three real defects in it, and all three are fixed: it aborts
with J1939_XTP_ABORT_BAD_EDPO_OFFSET rather than
J1939_XTP_ABORT_FAULT, it deactivates the session instead of leaving
it on the active list with no timers once the ETP.DT frames that
follow the rejected DPO hit out_session_cancel, and it ignores a DPO
on a session already waiting for its abort. The details are in the
patch.

Thanks,
Piyus Kedia
Kapil Vaswani

On Mon, Nov 30, 2026 at 1:17=E2=80=AFPM Oleksij Rempel <o.rempel@pengutroni=
x.de> wrote:
>
> Hi Piyus,
>
> On Mon, Nov 30, 2026 at 09:04:20AM +0530, Piyus Kedia wrote:
> > Posted as a series rather than as two independent patches because 2/2 d=
oes
> > not apply without 1/2 - sent separately, the second one fails to apply =
for
> > everyone and for the bots.  If you would rather have 1/2 alone first an=
d
> > 2/2 after it lands, say so and I will resend that way.
>
> Yes, please send 1/2 alone first.
>
> Please use "can" instead of "net" in the subject prefix, for example
> [PATCH can v5].
>
> When you resend 1/2, you can add my Acked-by.
>
> Regards,
> Oleksij
