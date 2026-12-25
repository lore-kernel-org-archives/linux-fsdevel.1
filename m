Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216173;
	b=jCXmyffUvckQxpQsVoiB8nXg8v/pqQvj+FLW3IgWIYuivRP4MGJZnAhZgON2BRbPbcHM
	 c/cx1S+VwgC8279j17sjvgOQ6jf4Nwq8DsB/OHyGTMnCGkrm9nfA+USmI95k9tl+BmqRo
	 GGgzP+LZi6P/SlSs2QvKf5Cn5PsZ4rMq1Z3q2It8UQwaZ43L9HFlHoeJYsFv0IlE/g5VZ
	 aJ/yyYQKB1vC7IzZIahSNO3wbtEv7XbTajGOiE/shmwNkE8zRZQnI1cJS9Hr2dhuiV6zv
	 de4KP9+WgD+ZA7P5gDvvXy2VQsI0P5DbU7wwduAnzC/YhJy3VOfRFAO5MouMqUzNGcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216173;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=i4oB96HaCgy3b8FT5fIsU49jkB3dWYu5R6OsyqghfQU=;
	b=C2dhyITa6wi20DcswBmwJblRZJuwtOqZHVD5mY+VVErZOOJIq+MGKBMDXCqTc5vePodV
	 Rofxz9oDBWT9ebb6AveqxM4QbHZQIEkGsVQUGFTzGlxO5C4jqQEp20pJK2CxzxPWmhQjB
	 6AQbPaabQm7iDwe+XHpuWYId4/TAPIutx4PunQYNNzs2C7NoGFiJvUU1cONrtKD17OIUa
	 kYPKXe3Xmz75tkTRp8jfmv9y7tvQdlgf1EhZXjjouNoHoteywRLhD0oUXQHWeg1bHxEMS
	 JShFSVLqsxPj82ejltYhieq+8J2R9PlgZDwaO5RMKlw7Ax5szB2yCPXNCoz1SCqfp6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=p1liC55B;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C81606A31A;
	Fri, 25 Dec 2026 16:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=p1liC55B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=i4oB96HaCgy3b8FT5fIsU49jkB3dWYu5R6OsyqghfQU=; t=1798216172; x=2113576172; 
	b=p1liC55BRk/5jd+O26eFBpKWi8uCTjH5gEP3rfRKbHhTMqCsURKWzeS1B25vaK8cuWf56b1f2Mn
	r9V0QRF5w5BYhXaAgaVhDZIrZ08pg9KU7occS4FH2UBuRseOvhDoUpZWQ2WpM2wq9iiZ3rmL+AaNz
	XOYpj6G1bV1qDryh2miaN9Gv+Q0GmwwMqcN+KWlgfytcMgwfPw6TlUKd2oUmnUyzlkXx5JnE8KK3Z
	cvd6ImYAlTQJz30K5yweDZiW6zika8Je6EKGT1WzWqO4MPia6rsHraxCPmVe55oukuoVQc2yI9uLw
	Y2g1zoM4jnt5oMsFlRK9QJicX2FJA2h1lODw==;
Received: from 200-207-32-218.dsl.telesp.net.br ([200.207.32.218] helo=[192.168.15.3])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <gpiccoli@igalia.com>)
	id 1xh8AT-0000000A3QV-3b9B;
	Fri, 25 Dec 2026 17:29:22 +0100
Message-ID: <3e4fd991-3342-a389-9d09-62b456f614a9@igalia.com>
Date: Fri, 25 Dec 2026 13:29:16 -0300
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH 1/2] init: initrd: add initrd_phys_range()
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-kernel@vger.kernel.org, Kees Cook <kees@kernel.org>,
 linux-arm-msm@vger.kernel.org, Tony Luck <tony.luck@intel.com>,
 Linux-Fsdevel <linux-fsdevel@vger.kernel.org>
References: <20261116040049.434247-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261116040049.434247-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
In-Reply-To: <20261116040049.434247-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/11/2026 01:00, Qianhui Xu wrote:
> Memory handed to the kernel by the device tree (or by module parameters)
> is invisible to the firmware that placed the initrd, so nothing prevents
> the two from overlapping.  Add a helper that reports the physical range
> the initrd occupies, so that a driver owning such an area can refuse to
> use memory that currently holds it.
> 
> The range is only reported while the initrd exists; after it is freed the
> helper returns false, which matches the fact that the memory is free to
> reuse at that point.  It must not be marked __init, since a modular
> caller may ask long after initmem has been discarded.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---

Hi Qianhui Xu, my apologies for not checking this one earlier - due to
human mistake in my email filters, it ended up in the trash folder.
But I did receive your ping from today!

Reading the cover-letter, in principle the use case makes sense...one
technical question about this patch:

> [...]
> +bool initrd_phys_range(phys_addr_t *start, phys_addr_t *end)
> +{
> +	if (!initrd_start || initrd_end <= initrd_start)
> +		return false;
> +
> +	*start = __pa(initrd_start);
> +	*end = __pa(initrd_end);
> +	return true;
> +}

Instead of true/false and returning address as different parameters,
would it make sense to use struct range (include/linux/range.h)?

Thanks,


Guilherme
