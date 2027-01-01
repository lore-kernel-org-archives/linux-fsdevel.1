Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803315;
	b=L4ulRwm5I323iza9IB1KAWq57/pfSDggGwGHtxOzxbdmxpfJZwyuzEQg03dY1TIHlpKI
	 edzIQXMvfAo2lq8k4OHSKaFx3fIhsyOGPFe+ZZSB0FvAdPERabp17by1aPz9W1Gb4CswB
	 f9PXIsYmSZK8JKbRUQMM1JNRq1zXrgRifKa8SoBPyHwyrP9aQCDVUyZ3hzLw9adNYBZFK
	 fENcSWGDmetroMHetlQU97Tv1WPYih0MoK7DmLCVHy6XRIFVPZ91RQPCsU+W3d7TUnFCZ
	 O3MtMtK++Gq6oJxg3H3AWy6oI4xnEiOP+iSn2AzazUzH5r6DRnp+6bcr5njgPOnXOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8sFBp1+f/FpEmvb/keo0z9hDpj7bjmDh238JWOWnx9Y=;
	b=HugBAko35fnAzd7oeA0FUuUG+fJXnT8XUT7iEn22Nu0gtBPhvw7IYW4h3eMr6xxvu/dt
	 NBmbfEI9+yVWNu3dP7/OJVN/BXD4lhj1SOAeDPB6+e7s1+cKlljSVApsJh7pYL/O1QoMd
	 Ktvmp7+Dz7gDcbK9lfmy7nE9ihfvohev+ppXG117estadmeNTVPLF0STWEYStlMAVSNYJ
	 X1RFcQgaPqXrxO7WlN18S26lQdvj4/bdeOPYU9vAcKS/sEHK36fRd9LX7pA7+Q8dpguhF
	 jukcAC08vqtl7HIPZR2Fcla196z1Bk3nfBO0btxVufPpGzq7ze/oQaVRJy00wB7yI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnhbm912;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE30B606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 11:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE30B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnhbm912
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so4036838a91.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 03:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803314; x=1799408114; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8sFBp1+f/FpEmvb/keo0z9hDpj7bjmDh238JWOWnx9Y=;
        b=gnhbm912Qpn7/E7h1NE0PrxtInC82UzxNrTXut/UwiUJjPdOleeodm1JfsWLiGZJQE
         YiGjaChmJizQRSQPu3kicPZfhAWiHTDsOZMD/OaQb6s6ZyTcdXr6tvOrfgJ8xB/cWiJY
         mEcVNDMwT2qhWacyQ1wPXpu5OHfBSn1SUnX+I1avGXaq3ie3IXL1oAiFBhqwlZNwoTuj
         olXtB3Eol6osFUog2hd1BH7/zBlzNL5oVaeHDZEcArcKxif02acWGq2MFB6n+cbrD2Ud
         Htj9ZnshsHsgr+LvALR7peaGMCr1moSQG33k6c96huDOID1vTm4q+PQNTFrzkjCDDvqu
         KYzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803314; x=1799408114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8sFBp1+f/FpEmvb/keo0z9hDpj7bjmDh238JWOWnx9Y=;
        b=bTeoZ2uISWPKaNqymFvgoMTz21BkIi439jwH5YnXnS2gbhBBRNfDwCo2RxocmGzQXe
         RziyN9GNeHLvoCcqpLDowYPg+AbtUSJXStzP1VVa1TG5ZWOxx9+tiP8esxT3HLwlR8/7
         Fj+cK+0V21QUzrzd9j7ZhHt6kXzxTifkEurdfkmdwSnQWmGEyOpS7locxWKI0rlZFGR6
         FOCQTKFl+X+Zq/dhyWwtssTBOOwiTxqwbpXm93VGpN2meh2WKz7znEbgp9E6bIkvew1i
         aQqAlD96sD5nylXkEJUklzwqlc3DaZ4GVuyBlT7msLh2llFI2Tw1vuEyysCNCQwzWDi/
         Fcpg==
X-Forwarded-Encrypted: i=1; AL+hErES1WWCVk3Mzi1Whzca1Qc+Qb/rFAY1OnvngmgW41KoKgbg0LXlA1a0r5YpNMCV/ttDeL7X5DTy2VOdTvbC@vger.kernel.org
X-Gm-Message-State: AB4q+uH5MsB2rhdAuFfDMHslcxoZz++B5WkImk9nWZ2Db+lqss2TA6tl
	x59XABkBuxDTbK9l0aWC3pl2uw6ENlNw/ErQJkvzrbltCAlZY8p77JXx
X-Gm-Gg: AZFdTZeGL1lRayCCY97BT8wQ41CGhhVKIF/ZEihpzuCN58GS9B1NOGKCOtqEF+x2AKR
	4nEj8vMJEl7ry9rU0XR7M8aTBr1sFDJClx4cqwyeXHwX9ur8qNgcmKszxD96y9o112AHWy86q4q
	zHMR+a2rDDBNR+HWy8OPJR5jbb/8niwI5lLgjE25f6fx3Jr+F0Yggp2+vdwWN0jH+zzPnWGo5MH
	OI+2qafS4TMlMx1uPclvzZuFA86PEG4M+jsRcbQjWiWBAR05wvncrQGUa+qghTflAxPeOGWhL8C
	EggYaIRtK62Tr7bLSJNCxCwBt07pkr4aTClon+39ED/+1ZnW+8IqwP9YNtcPYf/cQpNDdRtj2Gc
	4B1dqXujC09L9e+OGN1qlvSPWy78Ootu24gvxHeN7iH/xp+4XY5FaOmr+9xnN7zdMzCeSFWGaga
	byN5r5R9GkgNG9ayTtFAx7NMifZGqjEFZEY3k80Hx+bYY54oN2RdpudEAC8tpPu3vq+CMOwBeSG
	yMtHkX1OohXE59TXsF6yIdwfhnWsN1Xo+0TUXWbF9hMW1CPMTDNwsO2I/OInpeSkO/FHyp9c/OD
	tIM0j7F6aJyvHl8R9dAOYGpPss1jP9BP3nx6WVsKK5TgBJ4giJv3KgiqFv/qGeaWADIcizFU+45
	/ikCgoLrtVdZ4cnWSsIvNmI1f
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr21794851a91.62.1798803314193;
        Fri, 01 Jan 2027 03:35:14 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm66477689a91.10.2027.01.01.03.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:35:13 -0800 (PST)
Date: Fri, 1 Jan 2027 20:35:10 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: dontbalabala@gmail.com
Cc: Namjae Jeon <linkinjeon@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: refuse to change REPARSE_POINT via
 system.ntfs_attrib
Message-ID: <azePbt8Lq3Qndgcn@hyunchul-PC01>
References: <6b366992.afee3263.5784d.7508@mx.google.com>
 <6b37398f.2d239900.2fb1b2.70a0@mx.google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6b37398f.2d239900.2fb1b2.70a0@mx.google.com>

Hi,

> +	/*
> +	 * The driver cannot create or destroy a $REPARSE_POINT attribute,
> +	 * so the flag may only be set on an inode that already is a
> +	 * reparse point and may not be cleared on one that is.  Setting it
> +	 * without the attribute makes ntfs_read_locked_inode() treat the
> +	 * inode as corrupt from the next mount on; clearing it on a real
> +	 * reparse point leaves the attribute and its index entry behind,
> +	 * and the inode is then classified as a plain file or directory
> +	 * with i_mode taken from those leftovers.
> +	 */

As Sashiko pointed out, some of the details are inaccurate. Could you
update and simplify it?

Other than that, looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
