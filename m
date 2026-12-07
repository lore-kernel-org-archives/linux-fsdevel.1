Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677772;
	b=cOLyKV4p8HvDmNN8QmeTIEETBhHm7bp7UeJWlfHx7FG7fQsnpcDF7RncWAMZei7HKzUn
	 j6ZttiOTnUoln8kB9kA6hXhK+oT88wN16MVoxr2jJOL1wWIByBAU/V7qpZhY1CYYtqRZb
	 1p0XUuuF+Yi4KtKiSMJez3AuR8wrl3MsU4X2C3dMKMnr9JJoyRd/ppzt3CIRY5jd6Bvtl
	 gxLMvnHonNqJOi3Y4QHNeSS4EzQoO89K/Ft2gEMqOZkebynL+UPvVVJ874sMAMf3d2nPC
	 6eik1vDbCWfR7Z7Jaxo2rCwtuIlT+rvExo/4ZofZvh/cnaUXvr+u0eqcNn3KmetqV1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d6DZ8kYLf+ikO710dp+zAFg3Y/+DYYOjExy6qVsXzEQ=;
	b=DOQ+TKvUgVtKJ4UuJrcFZ1rGA/L6shhGTaphJZKgImSd7WTScDoWi4P9T7E3JCMSaHMC
	 lCwQM2+FRZZPpwu3rVMFrajQLLoZK38vZYo9RW5be4xGWgey8r1xyyEyvhBt3pbUhz1VF
	 qfIlIaHFQ9VWbScAHbSMyDrX4KeW8tgfcBx969YjXdcTOG6ka5nd8M0bXPZNs6u7/2fCe
	 nUs03jMMUfWY6qHcyMYmV0+27zLNWdoa+gmnjBd0JDqYoKGpW33SDtxyPgSnQhbJwHt6U
	 2jDeg6PxZcUcGRSzla67dOX5bA7hsK5xSovw6gauNftD4ZItbVf4a0QrRKwY6WXKhiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aA09cN2w;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F08A606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 21:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F08A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aA09cN2w
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so355090c88.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 13:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796677766; x=1797282566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d6DZ8kYLf+ikO710dp+zAFg3Y/+DYYOjExy6qVsXzEQ=;
        b=aA09cN2w69IMYhGAdRHafZy5yePEiwfJh2orYf97mRaieNkApeB1PU8qepZqj5Jwyv
         WbZcx2FEJgUhsbuOwSyUeYNdSSp0RqxBszYSkMG4zprUQBHjPBZbK617OMcj8HRufy3P
         yjFICA6lV/CMZgCZPXB95rlCxvXVjzNLnCM/WdUocNVcFtHUF09jUhCizVEnwiVzGFeC
         WnJLqeQytdp8R/HoKkuB1lnmJ4BNVD29hogp6rhcmdJtQ91pwQE2chl+itfWy4uOduxL
         mhaBJEthWDeR7m1CP0SFhtM0QP7gCGmXyjgx919eJGebTSPGYrtUBxwcX52ryd62DS4+
         1ljg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677766; x=1797282566;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6DZ8kYLf+ikO710dp+zAFg3Y/+DYYOjExy6qVsXzEQ=;
        b=bCBbTQ4NZ7gPi3oJrmjpotDROSK2Dj7vOxgLuLKcvoedPw0WA+Cc6k3WwdqxQRO1Mi
         ITNUXB5roHJ8e5YPdo1aPIB4OqFcxOHinM5mxzU+EDWCnpPOcuUTeu+TtjaBhjcLYB4q
         9SBSQt4Qi0ad9NZDbVOcK5OujR4yl+fB+J30/njo7SU1MG0DMckpCUKwSlzg9o02uVup
         ksXbVyTq53K+KfsCASJOaTE1MlP62+7dLGV6/ZLlPMXTQMmYEOr5jEwohWyPDiYVnCAe
         fiqvtrErUQV+frPKjZmjnPFO+XEYVfgstUil8BGcoGItOC8LXE2XAhOGqdX3AhBIxYL1
         zUWQ==
X-Forwarded-Encrypted: i=1; AL+hErEc+IvNcmJcw6tnO2usdq03ihjO4zs/ZfxhCOgQL7+oKZTilRc+ft2xGAQv22px3+DybXrdWxxkjrHUYE4r@vger.kernel.org
X-Gm-Message-State: AB4q+uEywvNrqktD/O9G5oD+xFSAEMyyliaGetXutWFF4n1AuLEqFrKD
	j5OAvG4VFwkXKoiwkmWJGCOyR/b2oEL4Vs4IoQOV6XJldhO+c1mYy232IM+PeR8dZ08=
X-Gm-Gg: AZFdTZdC6Gr62BMaGAP+qStl3/gPSRfAb7uVrcXyEyP+4bsTfYUB8KXOOD4DcGgJYXU
	a6R8/Fv2rBjpqPK57Zzr7dA6hY9/+TwIx3Yk7waMC9wVQzssArb8rtjjn6uy1AcG5/gJ+skp/F1
	emeHnwAggLwBM2ddPC0K/IhEfHQgZMZRDxlGv29/uRyYfIeTETkuV3G06qLC0hyewI720KY2oI6
	4D1wC2xCXZzOVTeu8skxKt8CtnaLmmeJrH5XUBLgf2YngoYIw0lIhHVtI3o3cGwW2sahoFrErU9
	WSQvS5qiVp/qM/im+fVHk+W11dk8bNUBVgeHIMscc57pUA+k0EjcgHCOxBcq0XdW1Vt/iok0p5r
	oBBgv58ULMwbPCSKTX9NjfidUY7KWJ4mVUT5Js+XBiNNky3s+o3sbhmtbIeYOubT9ukabPUsUGu
	e1HqJEJqXLj7HhYT3O4VAPjupiqcBEALxO6KSaVbTOyADIOEobnqwPzdQLe5bKmvSwoB/kms4gE
	E7/v/coFsB5y8Jm1lmDEmf1fRS2LV8YOddiJvcPHSDo1717KXMLn/sBchXqC7o+FHWXIv8BA7sK
	H2z0yi4x8qmVtFV2vdKy6F/1Z14UdYEA7zOisTfDBmD++vFWgCTG5h5inKxEDwXaR3OQmVxBlt1
	Dd6t59l8OdghqpYQVBBCmaHgxWEWmv4dG6kO4Fvr+ejlAE6E=
X-Received: by 2002:a05:693c:88c9:20b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-38752127c2dmr13169215eec.20.1796677766194;
        Mon, 07 Dec 2026 13:09:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm42092666eec.29.2026.12.07.13.09.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:09:25 -0800 (PST)
Message-ID: <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
Date: Mon, 7 Dec 2026 14:09:24 -0700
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
Subject: Re: [PATCH RFC v2] io_uring: add support for copy_file_range
To: dahankzter@gmail.com, io-uring@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com>
 <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 1:56 PM, Henrik Ma Johansson via B4 Relay wrote:
> +int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags)
> +{
> +	struct io_splice *sp = io_kiocb_to_cmd(req, struct io_splice);
> +	struct file *out = sp->file_out;
> +	loff_t pos_in, pos_out;
> +	struct file *in;
> +	ssize_t ret;
> +
> +	WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
> +
> +	in = io_splice_get_file(req, issue_flags);
> +	if (!in) {
> +		ret = -EBADF;
> +		goto done;
> +	}
> +
> +	pos_in = (sp->off_in == -1) ? in->f_pos : sp->off_in;
> +	pos_out = (sp->off_out == -1) ? out->f_pos : sp->off_out;
> +
> +	ret = vfs_copy_file_range(in, pos_in, out, pos_out, sp->len, 0);
> +
> +	if (ret > 0) {
> +		if (sp->off_in == -1)
> +			in->f_pos = pos_in + ret;
> +		if (sp->off_out == -1)
> +			out->f_pos = pos_out + ret;
> +	}

Let's please _not_ touch f_pos at all, it doesn't make any sense for an
async API. Both conceptually, but also because it can race with other
users/writers of it.

And then the usual complaint on requiring io-wq to perform this, but
probably not a huge issue for something like this where you'd presumably
do larger copies.

-- 
Jens Axboe
