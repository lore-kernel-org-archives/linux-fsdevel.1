Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894296;
	b=2KpUIfZcSoBJflpd1Jcw5t1VdmS+J3c8pevV/+k8RgBBSR5Cpc0XjqutzWsITD+eZ5wn
	 YWuEe+7OPrPTj3uh26/67RUMFt8TUBdRQIHrRKe++bLpsTFcUAxed6JQBXNP9BN4pX5wr
	 7P0I37xEQUkPjk2cXzLhs9BLn+HVGPn6k4uX1AOsXEAQ4WGQU5DKfeknojwidWbG2ia04
	 Paeto3pc1QkJ/50hnOEVx33d+WPAcvsQLHW5eKiS384CylPYK5xqlw86TqJXQPlBJ7LKu
	 Wr6MHBax+RCBGq5TuVExjnka+M8SnC2x4g7nj9L6SBXWOsV2B6x7GB5Nrirx3EpnbmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
	b=J8dxHrA4cGJ0JxBeK2ug6PNruce2nFJUjLlEajrj67jvdoQnXp/J9eK+8hk19Qzm79JA
	 Frr41he8eT5eaX86Pp8V3nCmPvOACGKVkYGz4hAggB8u5qw9sGIA5lf8XuwZPBlvsQHgF
	 9xEfha1OHsoJ8Jv74IJOWPXMdw0AvWy1h45ERWedGFXdWpAT0B84lSvTjJ0CWuwY6+Jir
	 Y97nZH2jI6IDGQSngxZtzDVcVwpHDrrVlxBADzONrQXwKrasenaTEFIzXoUwMg+ZRLIt2
	 jtByAk12fcbXUoL1lgKrpXK5Pmi8C/mtDd20OvzZeJecDxR7wRfEe8v1VCNxC7sD6ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3Q61XY4;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19EA606A327
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 09:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3Q61XY4
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc20334795so2828775e9.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 01:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894294; x=1797499094; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
        b=N3Q61XY4bvZRFM2ZI4n+ywa0CPbu5UuJ7KXdQvGacP9od/qu4hUXRbMkuSDtWBDyNX
         YS8W2WfFoysnG0NGcF1metOsbbuvuv8SqxBgMABzqqSWpcLvqJn36xZR9p37plSv1t9f
         qnMxrlrlgoEyIXb9VzQ7PUT93trfgnpDie1ADYdXdOwVsoWySgndHGQzye3nr1OfJmKI
         l9dwXehxUtgEG2oR4gc1/Zj3Ug6L0Uz+HAprxHN+kRCql0nX+Ec9DYU6RnCNHpPRiix9
         jsYDDAksvVmUxooz/iRxdQdG/MotLcGVuj19vAh/GhQJvTgyZktVt/wGR0UPYES+pQA3
         UI+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894294; x=1797499094;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
        b=sOGFYoDsk57cfDHkAL+f1G5zuu1X0GiqFeamAaAIULAvWHJEQbI4qjQJ6OAJYXhfGQ
         eS2PfvYXbaRTqK5E74nSdsfQMgIIJOLlRqCTNj4TiBgwTFmM+sYaQyhZDaeAJEX33h38
         9OSABNmHZJEhxs1TT4ZCZ8hXwEGlkkSk79aCWLz3lbgV4xvVnAD0ybVh0jeYbXsn4tni
         IwIR3sfzKlzIn3roYrMSSeTcDlMiBMc6AYnTRUo25O2YxYk+0GcJQkZJx9GBnOeAIC5H
         iW0GHljFhAKmrvQlb0drjWzcyNnKvOTOPsn0La32Q9Izcv0BAsTRvB+ukLIPoI4gWJps
         t6Sw==
X-Forwarded-Encrypted: i=1; AL+hErGDwm7wPz0ciD++F5xy0+DdeN+NPJkHg636kq4iwyR1ISKa2ZZEekNEyzeMmmXmsVitPKg7Y1BfpNbdZG/5@vger.kernel.org
X-Gm-Message-State: APuU4Z/Wcv2QbGdoziEKYDjQN1uXeeEaoDkOpJUJI54CIvBNGf++qEBJ
	KNK09R/6o0bCL1crr6Xr7zFiiRTFR+IMTh6ztg3s2H0gRiVrD0j3ogK+
X-Gm-Gg: AZFdTZdw+btFVFi5XADQ8MWS6GHKn4kvH9z20INwjeVKUMUFmjzP0wAJ8ADzTOsemv2
	GfqXMSjM8+orpqF5EGD3MDNvdYNjAx2gRbjJ9wXyBLBS2cGug10qkxIoHke2Ug+P1n8WiJybmaS
	n7u+K/vxdw7cZFpvZccT3VNpe+2yt3ymoYoVI3PkhJ/qMJx5g1LbRYVMisdOPR5zG2SuNsvJaaq
	XSIUIsCBmQ8BcwhnwBbRTvfUP9H0sw6rzOhIeXSbBslvjD8fexjU70ETYoPXIUWhCbiZDUuxxCt
	/cgrE0Zsf/vg8k/uOxmkzO1HZf8aTusWN2KyLHgC7HTza3OUfnNQ0LZUXXLOxLptjhejX5kn4oU
	Fhsg2jIu2pYakUJOmWnXTItaVgkVauzKqBOvTeFKu4+HeKP9HCWkP5AloL76KU/lvYcquG9qfLj
	k62oIkbXT1wDowm0WsLVCni9NFsNQ3fiqWKVY9UilSpUw4DleGlnq0E7x5F8OzeUXtvHvV4F/xf
	xa+2LrmFv+902ruua8GDr6LqpFKcBpOnakUm0VWQjlvFvjcsXpxeOZA30JGRFsraL91HZKX7+yF
	9NQtoGGruDITsdEIDaFWCJ21SSkgYsjjIW40MmYtzwCamG+fv818KIV3e7LBF3sKzg==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bc0ed2ed9bmr108066385e9.21.1796894294165;
        Thu, 10 Dec 2026 01:18:14 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm19173215e9.3.2026.12.10.01.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:18:13 -0800 (PST)
Date: Thu, 10 Dec 2026 09:18:12 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <20261210091812.3323044b@pumpkin>
In-Reply-To: <20261208222408.67218-4-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-4-usama.arif@linux.dev>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 14:23:34 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> init_on_alloc, all of it gets zeroed.

The sysfs code may well zero it as well.

>  Most seq files are far smaller:
> on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> status and cgroup files, yet nearly all of them had a 64K buffer.
> 
> Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> A record that doesn't fit grows the buffer by doubling, running ->show()
> again for each step, and a read() of a multi-record file returns about
> 4K at a time.  Both already happen with 4K pages, where nothing changes.

I don't think you can change that copy of PAGE_SIZE unless you also change
all of the other places that PAGE_SIZE is used in association with the
sysfs_code.
ISTR that sysfs_emit() relies on the same allocated buffer.
So the PAGE_SIZE all need changing to (say) SYSFS_BUF_SZ before the value
can be changed.

Even after changing all the snprintf() to sysfs_emit() there are a small
number of files in drivers that need extra changes.

David

> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  fs/seq_file.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/seq_file.c b/fs/seq_file.c
> index f4acbb8f9f2d35..d3fd283fc43043 100644
> --- a/fs/seq_file.c
> +++ b/fs/seq_file.c
> @@ -18,6 +18,7 @@
>  #include <linux/cred.h>
>  #include <linux/mm.h>
>  #include <linux/printk.h>
> +#include <linux/sizes.h>
>  #include <linux/string_helpers.h>
>  #include <linux/uio.h>
>  
> @@ -42,7 +43,7 @@ static void *seq_buf_alloc(unsigned long size)
>  static char *seq_alloc_first_buf(struct seq_file *m)
>  {
>  	if (!m->size)
> -		m->size = PAGE_SIZE;
> +		m->size = SZ_4K;
>  	m->buf = seq_buf_alloc(m->size);
>  	return m->buf;
>  }

