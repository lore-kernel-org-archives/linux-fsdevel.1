Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772198;
	b=2r4XSzPlO//PVY1t9Ub/u+DezP7+TMydrs8tFdZ5mf5tV9AJUyP1czyiDRMQp7xqsFGJ
	 FXu6eYUsq0twl++SITMvcinUbCjmvuDdbIjFpPcVRCXTUyW59LWGWaGCKLRkuaAbwdCma
	 wZy05MhfCnO0rvxH3K1TQiWpzx1ZLVC/w8+RpogDVsrKYLrIOME1wNbtCXlfTbshYwMvH
	 yoRI2qOsp/9J7UVnZf1bTsd37tzAzY7pmcNQbjU3N94f9RuZgDtTyt4KnbaONBea5bQYp
	 yMNjvd2nAVf0T07BZFpU3/JYLe1xMwsDO4pnatsNiSGSZLO4rEcYRfvSGu5UX+v9hNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BJmhDwRmNWOvQKLzLsFQBl0dsvPdSbAozJuySWtYvqA=;
	b=2cspBBH+v2lJmqAI6eW1OlY+gre2JyG8lrMM0M0mGS9Gum+5BVHB1O4aH+hghKCkQvpd
	 hw6T0+SYhW1sqPvdsPcumqhLhzF4xrfwrRzKZBHBDNvkuIeOwMov0XYJb6a6OugA9B89E
	 0S/YMRCpJeQO+mrn/NNr09A4xhhKUCwWYLFI3K58HaK43bhdh4Ail5YsPYAmdYnuGmk/J
	 1qHaClrLmXgp7zcgCeuYrr+ZbQAly8GLWn+7eIyMOt8sbktZGMG6DGhoGFnTj11K/DUor
	 8yPHPdbTISV1S9MjaKzPQu3UcYeWZGUlUVs4mnu7XldJ0yVoaLxv9uYq1XjSxpGjYdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OdGp3prA;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D0E606A689
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 23:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D0E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OdGp3prA
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c554563b826so70673866b.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 15:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796772196; x=1797376996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJmhDwRmNWOvQKLzLsFQBl0dsvPdSbAozJuySWtYvqA=;
        b=OdGp3prAFuWsGFBa8puRjtGN2JqJ/80EQ3CVlUUFYuahS+7/CNjld5nCDruny0eQwV
         /Sv9pJKYk04Bcz9VAgUElhrtOe28GsSnA6PVJSpW2RziPwxFxbBTsK68x6NsH+4fQQ8q
         urh1HoOhH3J3KPQc2HD4bneKv21iFWclsbeINzLQSuQRgRNu3xK5E+HUvNd/zxQhOVMK
         ZjJEz2QeiVsmG8UKNgEDHgEJRqwoXebb2q9x46T1bQ0D/l5z4tFTHE8TiTqUQHXzYR3u
         DiF2egj9hQDDCZFoKtbKtYTsMpi0bFhUc0PKXviqj/Az6lj7XCiiLBPqRjX2IqBjPGmQ
         MsyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772196; x=1797376996;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJmhDwRmNWOvQKLzLsFQBl0dsvPdSbAozJuySWtYvqA=;
        b=WYMz4G2i8RglhuUIzbqiDGA97TGCKoeJ51y8/iP0nC32+KkQK/JS3MF2YdN7ub068C
         yqXMITVbIsLQ4vfeIa7IVRTDzKdrRc0iJ08eyBF0NNbHMKUtmJ9N2UTHJQ29dWU3nEGC
         PCgcQiVgFHFlFkET6rpDGV4rzaSqGB9TJrkTBHHa+/x06d/S3yAtqxcHGM7LEppFp7on
         bkjaO4jAnMr0vzbepA5iP2VOi5vTAAUJOik12KOPsc53Q93e1hchGxIzfVA5pDOjgcCk
         hNOn0GEUJ39BFQflzKqyU9cUNcCcq4ymoAacj7CLuzDzfVEHEpIIiYhsLa9W3sOQjZyf
         qjDw==
X-Forwarded-Encrypted: i=1; AL+hErHapiyUA2+LgGcg+g/PC9E7VWzZ/BxRCITePF0bmrc3Y+KrH+g+MZJdkOXuHyTAwwcjOCqwMZP+7l3v/+Z7@vger.kernel.org
X-Gm-Message-State: APuU4Z+G4vFBtjt1qz2LdWHCfRVzZsegK2Jy2fpniszBZHhcvSLvHUVS
	VuIn1R+Y4/ElqoFRK+2BYeO6WjXrkPW4o8dostglu+ys/LSHWyrBZrD3vE37EgE6YKqTYUngoi1
	llMfpDYYX3w==
X-Gm-Gg: AZFdTZcgJTrKjAcCTCtA/Vhaey4L6Bh9hfDXETBN9SykXKhPu9Muz1Kxvcut9v/nXWH
	UM/bsSLV0SuMxbaAE+0kpw0ezcyyoAX00JdhYvNDucJW5GQDvRCxrV9K2Ab1tXdJeZFeVJG0ftM
	MkCdFEEB7562NAUhBC+Oav0cHZ91gdmhKSpfge6V63IuZJa/0GfltVs2BmPKwoflTgYZb8PaMua
	GNXcH9/iHCqgghntkFwZG4vGmm2YTQWDbgulCRgAQOLk/DMt2gYFMhxkT5wnyaonJJvgmPqdnN4
	Z/y4jo/tnPpV5bdekH84lBwcLrIp1e5EeL6TRXH8HEXbDsYUgnmaeJb6Va2l6etFZ8iFD9LFtEv
	xsM3cZB8JkenBg37IXFbBwstazLqylt89xV1OYBSRuRoGJM5MS2r6DDwNlsfzU9L1GLUYMRGHFN
	+zg4hYvl78Uaw+j+s9TyOdzfGCcXYxx9XfvVlj53uB+oxaGgwuElY4s/kXvkJ34D8T5SyIBuopz
	NxpdlW/3xibMXRHjgyRf9R7AgLXHvvVZXWiajLE5z2M6KKLdJWRm61jmwzlcJwchggqdGBZiWt5
	fLTSy+4FE4m+TPQIu2hJ
X-Received: by 2002:a17:906:d54a:b0:c25:5159:6a25 with SMTP id a640c23a62f3a-c5576f7b4acmr320085066b.6.1796772196001;
        Tue, 08 Dec 2026 15:23:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873440280sm258254a91.3.2026.12.08.15.23.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:23:15 -0800 (PST)
Message-ID: <1a79d045-41e1-4e52-9151-f5e793d39d20@suse.com>
Date: Wed, 9 Dec 2026 09:53:10 +1030
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796766946.git.wqu@suse.com>
 <f6ee4c839b499a55b74425ab554b775b3386e4fc.1796766946.git.wqu@suse.com>
Content-Language: en-US
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <f6ee4c839b499a55b74425ab554b775b3386e4fc.1796766946.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/9 08:49, Qu Wenruo 写道:
[...]
> @@ -541,6 +547,14 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
>   		goto unlock_err;
>   	}
>   
> +	/* Bounce buffer allocation can block, only needed if we really read from disk. */
> +	if (!write && (flags & IOMAP_NOWAIT) && need_read_bounce(BTRFS_I(inode)) &&
> +	    em->disk_bytenr != EXTENT_MAP_HOLE && !(em->flags & EXTENT_FLAG_PREALLOC)) {
> +		btrfs_free_extent_map(em);
> +		ret = -EAGAIN;
> +		goto unlock_err;
> +	}

Sashiko is being unreasonable recently. It previously rejects the early 
check, mentioning hole/preallocate reads should not be rejected.

Now with the new check it complains about this check is too costly.

What the heck is going on?

For now I'm ignoring this review comment, and I still believe this is 
slightly better than even rejecting hole/prealloc reads.
