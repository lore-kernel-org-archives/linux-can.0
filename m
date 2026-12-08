Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717721;
	b=rj9osR197Ami+0o0oyrmRo3L85MqXNKKIkhwQgdL6QUAgg+/nSTq37BqftFuu2CLDp0o
	 ZQLbyPufcoIn2tL5JanFUfSmmOGxm+//CPX9VH8PXWCrd8MqDu/kWzrpqBfA8LkqA1akd
	 OybTSBB/9MONulww/gcb8h2gN4EyNsCcYyIUCRSl8UqvoXdnddygXi2lXhcvzt0RL6tJM
	 qhG7zaMVAwcAAq+8nb7WqRw/2QZvDKd9wShTHN2vzSdtqWzGMKuC6NnJ6DYx/lFi5nDAX
	 nHRMCZxuZIBNRFVVlDOuXTklvAOBLJH2xx0sVYx+jslUhjpxMgafvwJMfdZVktoGJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717721;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
	b=U99VX2Tyg2HCOX4LjcwzU4qM24o3A0RO13836gb0xYzJ68IGzCXgEMeHKrOo5AlL++ro
	 u2MZXySCQMgCRPKOFEF8nzwSspkTmH71v9HHtr3TS82k4O7ChBo94b2FuBR5Mf3nyyAuz
	 FerWlNcpgDmpRu7Weypb+kpHurHn2/AMGFOopaztV+exzGbX0A+OwjnqZ6nTV2skRV2Ce
	 fDYzYalBO7VQY4KzajDQjL3cuQeAQYGLTUmq4FXLxRdZusnCnolD8hIvPM35+DU2R8mji
	 aY1ETeega2CRTBKWBCj8tRuUAcCDcT15o3cCaimdag3huEp6T1YHBFQ4lbwvU3x4rXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Te8sdebf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ERCFkFKu;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513B3606A32F
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 08:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513B3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Te8sdebf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ERCFkFKu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796717720;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
	b=Te8sdebfkwfLDjEYDMjQpLnL51etJTtcbXYo4ZXO790yMyloN/MqcZpOUIivrruo5r32+0
	jgf3mMed0J370+3uFsU+2hb5Hs+rbzE/W7e1ohk0mrYMc8zlUMxHEx/SaAjJbEIjuXvHG9
	J8IPg+/In/LBfW1j99dkztl5HS7DVYM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-171-NBS3O3j5NY-DlDkGh85RSg-1; Tue, 8 Dec 2026 08:15:18 +0000
X-MC-Unique: NBS3O3j5NY-DlDkGh85RSg-1
X-Mimecast-MFC-AGG-ID: NBS3O3j5NY-DlDkGh85RSg_1796717717
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4deca7972c7so153501f8f.1
        for <linux-can@vger.kernel.org>; Tue, 08 Dec 2026 00:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796717717; x=1797322517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
        b=ERCFkFKuM5FDflDuYUpk0oSz/FXigq/5eJ/r4zog0XPPQvP98CXMiMpRiI0XjRNjM4
         ZoEIuX3QrJcUK4I/kDKNqWh30cTQdD3xwS91aGBhv/M7fSR3kXrkd2g0cCkNat7WbzaP
         wxsADwiBuipmOBrmaBjx3iDHBdfKSsJRn1KdQ66MFIfZv3yLKytdJAGlkmg5lHfcq9En
         taW0Jk0GRQp9KFyi6/jfzvPluVKg4oClPdUP9t+KdOPxGnBtrqPbMFzdxtpcikY9HOba
         YSnLmhzKl9yEv5WwUqHfczeAWzbNYDai3A5cTX/BWRcZjZUuOntMM4aDOcxFTImT6qt3
         PC6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717717; x=1797322517;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
        b=l/N1AH1NCKveqLRiiLo/aFD/jAZolJbwJ/4hPUCdgG3ktzY9HOGi4wkAJHaHNyEKZS
         lXdR3cNJ3pGI8aXhBir7G1beNgdNt/7CRAPGTyYdAYDi5L2EQ/SwQkFW7O0piYxVvJpU
         0uhuqzXknEHIrMASvHxIo1UA6S1R/5eUBnX0Kk+0XHeLh9RhJsNjQBAGDxKx7WArfER2
         BKRYbAG5ZTc+Dv9r35afwQV5iSXAdPrnYuI928qsdxqUvJaQQbPURhr9qGo87u5X2O/F
         hFzNDXwpNV83IKv/drNsrzCXPVfPPTB1K12mtZAtvPgJbebFqIiP7Pr0cPLQxOX0WoAz
         wvLQ==
X-Forwarded-Encrypted: i=1; AL+hErHehX24HjJ8HFsy5Nc+eCKiceIr0CDIFqHeDwvmtJbFuDCyjnf6aU0zOUVon22HlIpUinTPm6gsX3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFugiMrlO58lJ1PVPugVOisxJXlghV4KcZVOMJjXHgFFH8Kn2e
	zyfLmYX9h++qR5+EEMPuYgxApAn3A2uoF5IOtqlVfq5qiQq40AkOzu4OOSh2PhlHT1Ylro7gUSM
	6Zumb0w2ppcUEaFGbzEF3Ju2yFn8HgwIZp7DjI0c3INl/e2EdV4jbMmC1uyvfcA==
X-Gm-Gg: AZFdTZf/aboiEkpGFoHJQ8KWKjqwNP++2ZX8cYGhc9stXjjsqOUPpCL9LpfXhgA9ZhC
	o0RS5tLYMnZmlh1jhcHzuK1ZzyYxqbBfUAFE9NiM86HV3SBqgy8jWh8lSPbWnZx8ZpX4mXNDAff
	mH36Cr6+RqVFXVXiMIhARTFQWm8ImFHKXp+oOMPlXxp7YXMipIwAyUuOD/I7xl3kr7WgmDEsxR/
	EIDm0+WQEGhma85Q9j6TUfnJaD3PNu3dRcuRCgDo7CgdDP4POtoNWJJJ5FIyWjPMBaqYrq0lBYr
	ElJ0auLn72CtI98fU2r8ByR91xcJ47AU5DHLTnRIoro43YuB8406Gjh0OqlBCpVUplgfkg0l5nT
	RM0Na0JLz5zcrdJQgxaDZhJnvRto1Fm4ouH9veBy2/XKiyYXS0e/FKwct7wReim1JovXEezzBZl
	XL6DC7mI9NxLlIssXWC/fOJLFn+JZ8b1TXkkHtDRAoQEE=
X-Received: by 2002:a05:6000:4b1e:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4d1e89e5b45mr24189575f8f.17.1796717717034;
        Tue, 08 Dec 2026 00:15:17 -0800 (PST)
X-Received: by 2002:a05:6000:4b1e:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4d1e89e5b45mr24189527f8f.17.1796717716580;
        Tue, 08 Dec 2026 00:15:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm30866284f8f.38.2026.12.08.00.15.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:15:16 -0800 (PST)
Message-ID: <31c314c2-2bf4-40be-961a-107a45475220@redhat.com>
Date: Tue, 8 Dec 2026 09:15:14 +0100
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
Subject: Re: [PATCH net-next 0/9] pull-request: can-next 2026-12-07
To: Marc Kleine-Budde <mkl@pengutronix.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, linux-can@vger.kernel.org,
 mailhol@kernel.org, kernel@pengutronix.de, linux-kselftest@vger.kernel.org,
 fmaurer@redhat.com
References: <20261207190408.3269333-1-mkl@pengutronix.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261207190408.3269333-1-mkl@pengutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Marc,

On 12/7/26 20:02, Marc Kleine-Budde wrote:
> this is a pull request of 9 patches for net-next/main.
> 
> This pull request consists of 9 patches by Oleksij Rempel that add
> self tests for the CAN J1939 protocol.
To be sure I'm not misreading this one - keeping up with the
incoming flow is hard.

This obsoletes can-next 2026-12-06 that in turn obsoletes
can-next 2026-12-03, am I correct? Note that you don't need to
resolved any sashiko reported issue: when/where it makes sense
solution could be deferred to follow-up (especially for net-next)

/P

