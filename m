Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859611;
	b=Qc+Dd3ciZrHQKFv0ma8JoyST81u4OOsOSurowSc0w//LnfEagJItaJQ/Hpk2W7TYH5s2
	 OHC7CKYdO49SsrDTtPg/LjVuA1FEPaaElZzy6Mf/Ysx3NSyjyMiTbcFk0ahhO1/+PG7pb
	 Ae4wYrQiOBS5ybqnA/6hf46yRVUsQerlLFIdNhWk/uGNW/B+yWiVxhBZ7KlcjjXZKXbBE
	 8Q2auJcjVIqBr7vZTYJZcoqsFycmTIP5bcKY2yzHi7eEmknq7sZy5Kkx5glzNW+6emYow
	 M1QCnytw5xTE8xyfDJJ5P6o12d5EVdYg5iWp+LlllIHy+W/qkQ4P8h6KGMJSyN2NsBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
	b=STLHXrLC9R/fgbF93JvrsX3ZwtmMUgw1iteVjoatI+W1OqMKpm+bYlpyLvpXpd6dRa1U
	 X8pA3Dv4k6VXSiI4k9TYl1IRwtgY+Nv4gxnkayz9clBY9XJd2KR0OXWXTtvffJAveFxMz
	 A/ftIa+nXiFalvOfYvw8YZvBOYHAl6Sx+Op7nNRI1pChCVcG0Dm7L3JJcCjLgE71ovxdw
	 qoGlSzT8jcXv4TwB/4I+xW6kytP9ZE7hiu/1i2pz7kd7aooT6PfMbTNt7iH3rlVc70+el
	 2lvhQzEhb0N3aQUBv58b8kjNeqvgV2eWqu9mwhMMTPWL5y8k5hfQ25muqA8r1fbaWrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc81sPt0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4506C606A333
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 13:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4506C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc81sPt0
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c56afafd76so151691e87.0
        for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 05:26:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797859608; cv=none;
        d=google.com; s=arc-20260327;
        b=i8fJBN9Y3V1T0uhVxcyzExxV7oOnHO9f5DWVXKRuOpFtkA+0qUmDIpvHmfYW6h/Ysk
         TPTxKKhqrkngQQvz5o2lvnoNQkvu9DvYkGZIX6G6Kb01A9/RJMsNH2XeEc38DqycM72/
         aROpoGuY0oYxSyZq6wJIe7lTK4PDxODlzQg3u5p8QiLyZ11dPN0baG3IAH7et935Tjqf
         MuT+VTerA9GTqBKJwgRoS98wHhssEWFpEM8PsxA3wqJocXkY7usFzt9YyHbcPe+Ymnbi
         lnAcfeOxe3/ot9rSv1qdHnlH5n9QTJ5BCaeob3DZf6kyBOvu/daTYNB68trU7g+XtN5Q
         XMkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        fh=kWRcgGp90plMB0lHxyGStLOOWKjnXUWASE5WCoaKt5c=;
        b=b3u3y94Bk7Z1pthr7lwsqxee6lZC9kKONTkmnwMNROoZCIBuWNLoO0++oZPG3KIzm7
         BVhwlmjGKgHOfNhwCOAAejxtvyzIBTvtzvF+18p6DvICuI1x8IDTODLaMi3E+4iUCkMr
         GuZCtJZyu9yUoLxKQJ6e54wOId5gdQMWV7wGMTvjBuQWKJdGj9weY5ujmW8j4ugNI883
         dzyH2pNfWNS8wScozmVKZQBMlkq/shBpS8yDViTJM8G0q1SayoxJNn37Wo3yVVN37yg1
         U9bRWMUHaa91etYYcPoWxYyg6urlifjQ8IQRXTSyQGhJ5sPr1PzGK4E8Iy40n3ono3RV
         G3FA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797859608; x=1798464408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        b=kc81sPt0CFWwlb3NEw8zdDFsgloOSZ5oboPjstq9sVQEl9tFAXpQiRSN3vPKux2WTB
         qe8NzUqDpkS+Hm/ao7twv9SODSCbPFqqanb5IAUvkgrjjePU09bDoCvsmS/riSOYAXvE
         +yUf715tttRGWuYQf9cAIQT5YJPKyUOWJWt9MmXAngHltV4vu5HpAckmmIeoVIFpeO7+
         fLjFJkITdC+a3SnMeoRpjy1jg71cIY8fHkhyfeyFB5wDVH7G8mMbwqOzVJvatPZT9iyQ
         qoS+qCnJgMLkERhD6IEYXPpnQLdar7OjlAolubiRT8K6LgokuIJYpq5Wpt9bFHvKdeuq
         Oe2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859608; x=1798464408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        b=ExBKAd6nZuoF6t/4Yew10KtHZ9eN6kgTIeyDOjNJto3xdrraMw3XWvlLV5ynsHWKzg
         vWbDLLJGsCpTwQinCpG34YZFy+yjPb7wBrmsMLstVVmZUUskeS2fiQsT/PJ0NPFOYukR
         tkzfNPScaKbo6JHWrPdZbF7DGRukR0YZBgXE1NY0r4voNrsg14Lq0ruGIXL0pxsEMsCM
         HuQh3Lz5p/hNyv1lqq2Oafx6GF20ZmEEWj94RwWCIh3XAcSfNK6k4QDxqsh9NRpPiBQ1
         Xx9SPoW2XxXLXamr5Vi3V/nTMLhORe0db/jnRcXZqN7fTF8eeNQnsA1WXpRvivYnxlqR
         CjJw==
X-Forwarded-Encrypted: i=1; AL+hErFPAqhRKER2flmDdvca1hW+v4TUPH25vHKJinH3ZjcnWUiawtRYaWLV7OLVoxsZO17oml7Fuf6ougA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQmRYeYMtYp2EneNpYlLLGMsBFBHXaEdxNq6EAsxVQc5Kocr9l
	3FWjc01Z/ogYLWNqf+Nfe7Utsu5RCrLSVc2hJ7El+EvK4cq+UptVMPusF8hMJpgOnGc+nbNwCKU
	ZxKIGm/YlTk0WInkDlauHz6axaSzipL4=
X-Gm-Gg: AZFdTZdP3UIh1GIMUT+3/d/hhfOOXYwdx4BUzotSGWlbuZxAY580AZDyUe1wIPWIxu+
	X+qBhTyxCPTcTv1mauIyiRWXnLMPhnqfey6KIV4idWri3aarhxLoyCrSIrPchVHvdx5KqwAfzah
	tHT1Jy69LIK2nIT9tYysqv+i3mTia6W81Lvqpau80/dGDNEdxzAuF575lT04mf9qheUiNwepiNg
	ItpBEl7ha482Rt9Yu/MG2H3KM0k1ZH+gEKL/nVwkmI5VzLf0FGFTLHSMEgpwfRePUR6zLk7Pmke
	LnbaJh4S0RIdqE+kvWqYLLfeYwZ394rClAFprhbB1MU3ki8OF/+0MJr5CI/PVOAgAKw67H32L14
	nrfdyLphb9o3WGyebZXLUfkaqq6ixJn9pp7ZWfxtiMAyLSx1joDnVMNatpukas2mqSrZega59h/
	uOgpI0yweFhdUuAQRz
X-Received: by 2002:a05:6512:2306:b0:5c5:827c:5e4d with SMTP id
 2adb3069b0e04-5c5827c6061mr1160285e87.38.1797859608078; Mon, 21 Dec 2026
 05:26:48 -0800 (PST)
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
In-Reply-To: <20261221105315-GKA342804@kernel.org>
From: shun peng <pengshun2007@gmail.com>
Date: Mon, 21 Dec 2026 21:26:10 +0800
X-Gm-Features: Aa3M54pWs9VJw4FbRvSHHT-xlWBq1oTzS68R1u3duhi6McTdrcZ1Eb-L_Dcxm5k
Message-ID: <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Yixun Lan <dlan@kernel.org>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yixun,

> Could you clarify the actual reason behind to choose clock source 0,
> or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?

I did some experiments on CAN0 to check this:

I switched the functional clock between 20, 40 and 80 MHz and tested
both CLKSRC settings, keeping the same number of clock cycles per
nominal bit. I also verified the CLKSRC bit by reading back CTRL1.

The FlexCAN TIMER counted at approximately 250 kHz, 500 kHz and
1 MHz respectively with either setting.

I also removed fsl,clk-source from the live DT and verified that
Classical CAN, CAN FD and CAN FD with BRS all passed internal
loopback with the driver's default clock source.

I haven't confirmed how the two inputs are wired internally, but
I couldn't find a reason to override the default. I'll drop
fsl,clk-source in v3.

> No need to repeat above, I think it's a default policy that to have
> device status set as disabled, then enable at board DT level.

Sure, I'll drop that paragraph too.

Thanks,
Peng Shun

On Mon, Dec 21, 2026 at 6:53=E2=80=AFPM Yixun Lan <dlan@kernel.org> wrote:
>
> Hi Peng,
>
> On 16:35 Mon 21 Dec     , Peng Shun via B4 Relay wrote:
> > From: Peng Shun <pengshun2007@gmail.com>
> >
> > Add the five FlexCAN controllers in the application processor
> > domain. Each has a 16 KiB register window, an APB bus clock, a
> > functional clock and an APBC reset.
> >
> ..
> > Select protocol clock source 0 as in the vendor device tree. The
> > driver defaults to source 1 if the property is absent. Leave the
> > functional clock rate unchanged and use the INT0 interrupt for
> > each controller, matching the vendor configuration.
> >
> Could you clarify the actual reason behind to choose clock source 0,
> or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?
> Not we do like this but copy from vendor.
>
> > Keep the nodes disabled so boards can enable the controllers they
> > route to a transceiver.
> >
> No need to repeat above, I think it's a default policy that to have
> device status set as disabled, then enable at board DT level.
>
> > Signed-off-by: Peng Shun <pengshun2007@gmail.com>
> > ---
> >  arch/riscv/boot/dts/spacemit/k3.dtsi | 60 ++++++++++++++++++++++++++++=
++++++++
> >  1 file changed, 60 insertions(+)
> >
> > diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts=
/spacemit/k3.dtsi
> > index e89d2cc5ca8c..716c7515d777 100644
> > --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> > +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > @@ -1276,6 +1276,66 @@
> >                       status =3D "disabled";
> >               };
> >
> > +             can0: can@d4028000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4028000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN0_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN0>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN0>;
> > +                     interrupts =3D <161 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can1: can@d402c000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd402c000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN1_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN1>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN1>;
> > +                     interrupts =3D <163 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can2: can@d4034000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4034000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN2_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN2>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN2>;
> > +                     interrupts =3D <165 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can3: can@d4038000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4038000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN3_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN3>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN3>;
> > +                     interrupts =3D <167 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can4: can@d403c000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd403c000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN4_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN4>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN4>;
> > +                     interrupts =3D <169 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> >               spi0: spi@d4040000 {
> >                       compatible =3D "spacemit,k3-spi", "spacemit,k1-sp=
i";
> >                       reg =3D <0x0 0xd4040000 0x0 0x30>;
> >
> > --
> > 2.56.1
> >
> >
>
> --
> Yixun Lan (dlan)
