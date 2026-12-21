Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846931;
	b=vWJr5arWROqlLm2FWIX0VEggbOl7G5vhHCZYgaXm6Qh1ODEyvzE6YkPbd3qRvEtNB9Wl
	 2wYxVPtV+V/lERjLVJvRil0hUlLqx4fFeCjBFlDxlQ0brWjSowW9G/apkL5txz+eT2ZGr
	 v0d/8BRzBUUjN67iPsWvxWx8w+6DSP6384xdTm5MlVS772WjXBME8e/RmDi4q9RzT7Pi2
	 LSPV3k09pTBuRJlN2HVHrJt2d6SES81xLM19bCOcqjbSdHrCSQ/KoOPLdwZkjEh5ZRSyj
	 t+sdMVoqZIBY92U1Vqrlbh8iUswuqJLmXv63/Em3Zxne8RfDRNnmG548Ks0cWTBQE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846931;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kvpBxgRT6apSf8dmTobe/1BxF7fo2QidcTpgset/qp0=;
	b=GUQzeNT4mpRO1vr25R9Pt5bI/Gs0q5Z4RoVKKaQS42RpZG/AfvpUSv7WzGc+5LOEPeSn
	 3ahtx2RwyIuVlMxUhbLTAXtzmo7ASd+lCqTnhKvV7M2Nk10vmaIXkx/ET6NJaxTU/d9rw
	 XzbOMDELbnWqDzWoLkBBA1gWJ2P1LR6S222g2RQBwTyVsTvt6SOsvFiMiwcZtvhQw4Faz
	 WeHIHxWO1vC43KprUKgMgZD4KCLNV64HVoCvYj5bPPk9FPOKHF1xrjaBBl4kRK/kjgu3S
	 iZTtV6oQKCXFA8siiT6pL4rFMm9cMjRMv33sY186NwGmFjpzjfria0a02snKZddassQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fiWCOB10;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXG0Dal6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D736606A31A
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 09:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D736606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fiWCOB10;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXG0Dal6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9ngLf2695711
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 09:55:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kvpBxgRT6apSf8dmTobe/1BxF7fo2QidcTpgset/qp0=; b=fiWCOB10vLAy/3s6
	Zfs9LemHP2zm3zER6+hykmpTsB4mKV2pXvBRn+plfXM0EU75BIi740BC38EFVFnr
	rLwenUqlzzjoImqEJJBxBd5xIWqiHfINUBjxi+UZXGiKwpfBszSCWG1Xk6L1l08u
	sI3mkYztMsMxwZS0P/Jdw4TZInKqw67F58moQbI9zQ4yPNnQIv/Yf701jkWgvDAT
	2vy8N/YYEps5zUGNafcp4WWTp/XsUBadF5sQ01oTPg01YuT9LBWYLYs9QugeASPa
	CbI3Y4bMs5+YxQBzfTlPxV2LpO5zv0XSpj7wV2VSx0AycjwF+qGJBlUHdetMyeoN
	Qr4SNw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrp4m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 09:55:29 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso2991821b3a.3
        for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 01:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797846929; x=1798451729; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvpBxgRT6apSf8dmTobe/1BxF7fo2QidcTpgset/qp0=;
        b=LXG0Dal6QkjSv4GOgVYNkdOKhW8VWUxXs2ZHSuWcWX5dyQ/gsR1CYTCbc2H9syDT/H
         jBcSESQecxoMC+sp0gCFpQG+R6dwLixvQds2/eqRbtMzvnXGP0xRQoJONcvwwQI+CMl5
         oNiQi7yZJbVhVOnbxsFl9lOWXaKar0pXrT3/Fb+XQBVR2afqDGSa7w5LoGk4xqSOPi+y
         UqJKz6PXZCg5WQ5M0zV46lQjC/zim1xfBctWKoZ/b0iDKrrMI9MHEAZmrxH3OrJJfY+D
         WG9Xz9gM0xoCcvlLvhdUJV7gCTF43nnyCvsIeJ1V8k+gfE4xADSiNoQaBt6tRN6Yv1PR
         xEow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846929; x=1798451729;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvpBxgRT6apSf8dmTobe/1BxF7fo2QidcTpgset/qp0=;
        b=mYGPnOEtC5Qd1SUORLV15I8GXfkd7coOUbMHBU230Y/JCrwjEYbMKpNTxIrjo07L7m
         +nwZoFeaLSoHpaiQ6lcqNTjbahXsRkT+1jeTZx2zJG0EH7svGPpBF1XUTdVySxLrW3r1
         QFDpKQL6SnfbtvqiivuipUgSSk1gUoGwTY6fwgertYgCEvisUj0p7NwNurAFpFqYMCDl
         gd4emBARq0tPeZSEloZ0iPHxa08TxhZ1hFZYwaxQaAzvw1dvNhW1ZUDF0WADfJeU0wFK
         tH1vFdcOVrf/dEjI6pFDnwTVaf6mlbtnjCwP/MJk7bmxr/RRQbrekNkwgzIyA4+bmaOs
         WrDw==
X-Gm-Message-State: AB4q+uG7ujsUP9UaXt36Llm2WB838JQF2NOyGJxInkIhROYfMnJky5M0
	E8EDf1KXbxtDrls+H/1bXvleVhP46hk4Ry9iRHxLQe34jRV/JhcUzjSh6ukeDUyBYYTueMOjJ5x
	hm7pMrskO2d3XjbVbSxJN/CpotV3LxDrbbdYbWoX9QthKY3GRm9EQWSoimC/EBq4=
X-Gm-Gg: AZFdTZcRPLN/pC5hoZgFPnuc6xOme5vMzGETndEto2BTfCHJ5qlQNNTJkqjqJm5VNSW
	+khbCvQKsEpPn+JjfJ9VntmtA+vX49Xy2cmUWIeINDV7dRv0iSMx1zhLEMq5tdDXybuxV6ZY2Yv
	a4r7hoOj739KE5NgiqAyrZfqcaO3e1gSHiPcxBYd8zjJaZK0408hO93nEQ7eq90JKzNczpXSPlL
	TRAnWKSL2x9btR39boWKe6ifnreqiMerCQd/rI2uaG7F1PEI3JMZkextU/+Qd0iLKB3sRoksjgz
	sEOEOyabHz7dhW9surEeFmpFdxD3+1Veb9R6WHUAwgbW3+8eJd3PJWfP9WMIqaRA8mqUr3n7nMO
	g1dIvIHAyNdcclPfeNN+Tf7OV0ujeCWl0izlAOwwHU4iXSA16Ye6WmfJoz1lxotGLSWVcJGUjRf
	oKAsBwpRsICLoVRifZ
X-Received: by 2002:a05:6a00:b85:b0:8df:f053:7236 with SMTP id d2e1a72fcca58-8f246d8c0b7mr4485195b3a.47.1797846929064;
        Mon, 21 Dec 2026 01:55:29 -0800 (PST)
X-Received: by 2002:a05:6a00:b85:b0:8df:f053:7236 with SMTP id d2e1a72fcca58-8f246d8c0b7mr4485173b3a.47.1797846928568;
        Mon, 21 Dec 2026 01:55:28 -0800 (PST)
Received: from [10.218.22.247] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm5072434b3a.20.2026.12.21.01.55.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:55:28 -0800 (PST)
Message-ID: <43cea1a5-fed3-4a04-b1af-834387435853@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:25:23 +0530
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
Subject: Re: [PATCH] can: mcp251xfd: remove the gpiochip before freeing the
 candev
To: arina.kharlamova@mbzuai.ac.ae, Marc Kleine-Budde <mkl@pengutronix.de>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Thomas Kopp <thomas.kopp@microchip.com>,
        Vincent Mailhol
 <mailhol@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Gregor Herburger <gregor.herburger@ew.tq-group.com>
Cc: linux-can@vger.kernel.org
References: <20261129-s2p-d92-v1-1-3344fe3dca9c@mbzuai.ac.ae>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <20261129-s2p-d92-v1-1-3344fe3dca9c@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: KAuh-_GqqfutWQCsAjrEk9n28kcgmj2B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX4nO+ZuH9bdUF
 B9necFpZVxwd6evgnzU3vnhywfzwp5V6Q46K+8aVvGzow3EOf+I6lRve6+XKsEFXQMCIXmhr6HZ
 8NrC31A5cZWIRc+wJUWfJNgw0vBPiRA=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28f791 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=eQaxBaRNC0ls1y8mOHEA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: KAuh-_GqqfutWQCsAjrEk9n28kcgmj2B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXyDfDR2XF/sOD
 2bjMvGjhbqbSrVE4LHIBG0QqxzMk/90B/WcsXfg6prNNfE0oue3Edmybk3J8B9psWLC653zUKfS
 nBa8dlI3qiYes9toaU9XCJSJZSN6i0U3FGqNsK886aU4lQDs6bK3vwW6HmBdYwXB2oGS+ULR8vl
 ui5kJU2BJu1pPPxQrrgjMM4zYZmIxUPm2Hf7YtWri9mKBk0zb1h57L2mzxGi4FUiob6wXx+7gSi
 5+kLxPuNHA23KVrLyYrDGJVdbpIYdhRlcsnPhk20CPNhxMMwJQLxjvk80vnkcj9rCMSV0ob6P9R
 GBLZvdI9EtLSxe+I5lRLK6QV7B9zjl7qXdx2Lp16oVseKlY6xAtt24+G5TziDDX0DsLuyi+W8hu
 kDHpaYtwk9hzQI8AWK1RBDUXdbcgfiCcrIfGUKj1eRG58CfkVQiLstMZhbht7oy+87HdFRSxeq1
 cUe1Lov8hdQCkl67F5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

Acked-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

On 11/29/2026 1:01 PM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> The gpio_chip is embedded in struct mcp251xfd_priv, which is the
> private area of the CAN net_device, but it is registered with
> devm_gpiochip_add_data(). mcp251xfd_remove() and the error path of
> mcp251xfd_probe() free the net_device with free_candev(), and only
> after that the devres release calls gpiochip_remove() on the freed
> gpio_chip.
> 
> Register the gpiochip with gpiochip_add_data(), remove it in
> mcp251xfd_unregister() before the interface goes away, and add the
> missing removal to the error path of mcp251xfd_register().
> 
> Fixes: c6106336ec2b ("can: mcp251xfd: add gpio functionality")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---
>  drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c b/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c
> index f441f2265299..9f9e58fcc6d7 100644
> --- a/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c
> +++ b/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c
> @@ -1983,7 +1983,13 @@ static int mcp251fdx_gpio_setup(struct mcp251xfd_priv *priv)
>  	gc->ngpio = ARRAY_SIZE(mcp251xfd_gpio_names);
>  	gc->names = mcp251xfd_gpio_names;
>  
> -	return devm_gpiochip_add_data(&priv->spi->dev, gc, priv);
> +	return gpiochip_add_data(gc, priv);
> +}
> +
> +static void mcp251fdx_gpio_remove(struct mcp251xfd_priv *priv)
> +{
> +	if (priv->gc.parent)
> +		gpiochip_remove(&priv->gc);
>  }
>  
>  static int
> @@ -2127,7 +2133,7 @@ static int mcp251xfd_register(struct mcp251xfd_priv *priv)
>  
>  	err = register_candev(ndev);
>  	if (err)
> -		goto out_runtime_disable;
> +		goto out_gpio_remove;
>  
>  	err = mcp251xfd_register_done(priv);
>  	if (err)
> @@ -2147,6 +2153,8 @@ static int mcp251xfd_register(struct mcp251xfd_priv *priv)
>  
>  out_unregister_candev:
>  	unregister_candev(ndev);
> +out_gpio_remove:
> +	mcp251fdx_gpio_remove(priv);
>  out_runtime_disable:
>  	pm_runtime_disable(ndev->dev.parent);
>  out_runtime_put_noidle:
> @@ -2163,6 +2171,7 @@ static inline void mcp251xfd_unregister(struct mcp251xfd_priv *priv)
>  {
>  	struct net_device *ndev	= priv->ndev;
>  
> +	mcp251fdx_gpio_remove(priv);
>  	unregister_candev(ndev);
>  
>  	if (pm_runtime_enabled(ndev->dev.parent)) {
> 
> ---
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> change-id: 20261129-s2p-d92-21a54a585f76
> 
> Best regards,
> --  
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> 

