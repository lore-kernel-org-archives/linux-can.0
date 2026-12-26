Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284537;
	b=v26Pjf7PngqR6HdpIqiuYhxbqQpgCO1SeYZB2Q8VTeM9DNWkhsEkRPZAzVtuzcgtI0W+
	 zg2Kio5j+qxikp2+xqEpXzL3VegWbkkgM+VtyJKRKQ25JTSwZaEOMjqf60Alw730VW7mC
	 yb6l3gXQ7AQ1ydrbIkc4SoF2zbxwyD7mr9LSwzQLr5O9RMWDUF7FvKnEeOg39WFJgVvWT
	 6+HQ10FKNOLxi6X5Ijde96HIKaQ4h2BD2jUlgpYBweCg8JjHgcLlQGdBnhdxSMrzTKnwN
	 zP7WwpFeUvGYQZxo5Aq/T5JgEs2HYA8wX5TiIVGAp4m+q2wRHtyfTGvTl2Yd+hbY7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3n6fXvfAPoq/vloiSCMhqvpCPOKMFO/J58sg8o9bNCg=;
	b=5joAL6woH0/Nq8Wgmuxkiruq/6ZFt7aRlVWAv4sK89qUE6K1PKVzlaVXEgp0C21gG2Kt
	 uFxuV7xZFg/zuqI82LEQyHvIFEYEoZTSwFkSfhDrGigkde8xol6rxZiQffePT85vR9UPY
	 yxxrGXeELlOeXVo9n3H0mx/HOMR2CZAbBFROCx7Twdp3gMPhdyouPOYlHR/bT0veRWCrc
	 R8SqXxi5xOPcbQGzLV0O0P3+H38VFaBrvt0Zw3sZBDRFfx5Z5lPWgn+DqCQIhc5RkTyX9
	 ZqiFG2FyIy/3kc4Ru0RlHLBqjanvyJgHpqjlyaA3GQvxbt/n3WlGBlq6b5J3EniVZFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eh968rDS;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F14606A31A
	for <linux-can@vger.kernel.org>; Sat, 26 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eh968rDS
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so4083182a12.0
        for <linux-can@vger.kernel.org>; Sat, 26 Dec 2026 03:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284536; x=1798889336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3n6fXvfAPoq/vloiSCMhqvpCPOKMFO/J58sg8o9bNCg=;
        b=Eh968rDSpBK2gJMb2KxvRtLdL+x1yj28XsnWc/rgGvy0VJIESoBZHyu2OXEXbWXHOL
         ben2kE0PKbuAdvrG9rfg2gUOZPDbeDT7EG68tSDx3JxSyizXKC6IWHlcvb0oA77/LPVp
         LtQNOZiS4WlVawpgcNbAvWzQEGO2Bg2XnvD6Bm5A7YNb2VVboEtL2hPB17udnX9oQQFO
         x8G3TJQqQduIjpda3GBtUAK7v+UbTG1pwd3hY4fnXuKyHgkfujA3YcAMFlRBwhK62EYD
         PU5iIaQRpXWNWPWchvdpOyW152YZIgVxZGRqIsNHfZbE07XnnKIB/+UPlrJEEzCAMLHY
         HVAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284536; x=1798889336;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3n6fXvfAPoq/vloiSCMhqvpCPOKMFO/J58sg8o9bNCg=;
        b=1iW4ZpiCDDeSK7Gd9IX1EHO+5U8qlKsgVbJ3iXwuxHSFdQXVOnIbj7uYYKjhFP8+7C
         hsmPTglI3YgPeZfs0THMT4/aVOB6z41OMO45tQmPRbakiONcjuFwmKz1iRUgZTmi9GtH
         qsvo6Y/WyicIzvl5qWU1mzlq+7xJZgVUcBpXlvQxJnMXRh55ODz6yzFkdGUDt74it93R
         CTdTuM5mhQjMp2ZElXlonm3L+h6dd5nVPr7sQaxqIE/idgOBSShdSPXr0lAeso1MJwq8
         /JshkoDG/eRqhjZDylPWC104v8rbSg6k50a9glYpo7dIJdbVAb0LriA4fgGkN21t1idV
         HmkA==
X-Forwarded-Encrypted: i=1; AL+hErGZw2GlNjXk0ii6ENEzCkIkRoFM7zuw7+QWpqkhTFZaWCMM7w3ci2enQFop3GEiY7VyiF9lzTpIQKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcZfwWaWiulwUssyQiMRAXbVO44BeerIG7OZ/bF8duFOpDYb8n
	J4gX36NfFHuvhspFVyyt2POYv22DS7wcB1tAY31B3R04JpCPF5SjSVXL
X-Gm-Gg: AZFdTZd2Uy0WOCOqpYhO/Jph7MOq6/2pL1fGZ7y2aVOflc6ZLGFe30FSLo/JMft3SUH
	UpML1tSEoY7NHKooee9oVVcXB/kKIEUPJAnQsLUBjavI2iIsx1WLkWNcAPF2I5dfoUOTa0kug6k
	JLR5WtGuBwGc5pVbqVZfdVr2ZvC394cG8xhakeixCYtpA6CWvA6/7OX4zCdClQe5ou16OB56MSG
	jnVuFTE5e4mrSGo9PcdVfOQywOUuJTeQgAyEOaGn6KOVkSZekDwUPOHIOf3VnhbgtR4AhP6apoL
	m+jhS0WPgP7tdb5i9TvJGs9YFAqCAQUWkn+6XxYkMxECMVu5+MuD0VFYH3yoX7oB2WjlLIvoKlg
	jgaMNLdV6Xk6FSXC4llM+jiHKNOkoj859iGxhGIWRssepaY7bMviVDg0FTCz1UW/Pai4SV2Z76T
	EM79i4Ow3cMH42QAiAy4LRTJBsSzo/RMB/gipxMfiofyivAbH401HoPp1VY3hHeK+dGrF9Lh97C
	E1+B3S1k6AJ5FVs+HAVJa7Rfe3qg2b4o9RgfUrKIBdfiD3+iKMkhipqclD4krb/043kHvshKFFP
	lQikkeSZjKZuunVy/h6Tl3b3wyVGVQYWvVjuIDmUP8Y3aKZ+wEOt5Rc=
X-Received: by 2002:a05:6402:2809:b0:6b4:329:109c with SMTP id 4fb4d7f45d1cf-6d2fcc61715mr7549540a12.4.1798284535482;
        Sat, 26 Dec 2026 03:28:55 -0800 (PST)
Received: from [10.165.118.96] ([152.233.51.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm5055361a12.32.2026.12.26.03.28.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 03:28:53 -0800 (PST)
Message-ID: <ac0bec20-42e1-4625-b990-9084dd85905b@gmail.com>
Date: Sat, 26 Dec 2026 14:28:46 +0300
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 09/10] can: ems_usb: Prevent double-free of RX DMA
 buffers in unlink_all_urbs()
To: Lee Jones <lee@kernel.org>, Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>, Pengpeng Hou <pengpeng@iscas.ac.cn>,
 Sebastian Haas <haas@ems-wuensche.com>, linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261223143500.2034586-1-lee@kernel.org>
 <20261223143500.2034586-10-lee@kernel.org>
Content-Language: en-US
From: Pavel Skripkin <paskripkin@gmail.com>
In-Reply-To: <20261223143500.2034586-10-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Lee,

Lee Jones <lee@kernel.org> says:
[snip]
> diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
> index 2d31f0b86859..cd68d7e8e785 100644
> --- a/drivers/net/can/usb/ems_usb.c
> +++ b/drivers/net/can/usb/ems_usb.c
> @@ -752,9 +752,13 @@ static void unlink_all_urbs(struct ems_usb *dev)
>   
>   	usb_kill_anchored_urbs(&dev->rx_submitted);
>   
> -	for (i = 0; i < MAX_RX_URBS; ++i)
> -		usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
> -				  dev->rxbuf[i], dev->rxbuf_dma[i]);
> +	for (i = 0; i < MAX_RX_URBS; ++i) {
> +		if (dev->rxbuf[i]) {
> +			usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
> +					  dev->rxbuf[i], dev->rxbuf_dma[i]);
> +			dev->rxbuf[i] = NULL;
> +		}
> +	}
>   

There was a similar patch [1] and as I said earlier that just papers out 
problem. Seems like calling unlink_all_urbs() on close() is just wrong, 
since urbs are not reallocated on open().

I don't have that device nor I have understanding of why unlinking is 
there, so I am not sure.

Yep, that patch is not making things worse, but in general open->close 
sequence in ems is just broken

>   	usb_kill_anchored_urbs(&dev->tx_submitted);
>   	atomic_set(&dev->active_tx_urbs, 0);

[1] https://lore.kernel.org/all/20261119085329.539894-1-alex@becholey.ch/


With regards,
Pavel Skripkin
