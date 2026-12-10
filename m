Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796946720;
	b=Mpg+EeFQSvp0DB31DBYhB5ckjkxt8J2WqXTpn4FczIzKs/r7RU3Pz4Pka7vFmiU+LWz0
	 x370oQ7Fmds3u6CzT8tQ11jTev0go35kbbxDAkeO31YnVxnGLA4bv16H0w9e9sPCnObr+
	 LNXhLpdWeITFYiXVLY6ZdnyatyghnmsB3AaD5usanCNx39QVcFdplx2uRdmxpBMmj2S07
	 yPPZl8nBgtJyhKz5C65/larFIDeYqQhlMyUj4exGph8NQOemBRbfujkTnNTTGRl4sy/+y
	 dMw4M9yEoKTGX7+QFJ7INnOCogm+gfDp3V75irhb97PCSKHVp1fkLPbhyIr9FEMs1Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t3adtMz8IM9lzCLxHVWHxM0qF800v9DEacFLF/xdkgM=;
	b=R/0/iAfmWQ65jyvGROahZUmtfcPMjdmxflaPTjg10aSRIBK35Kdmbhk5egomxsVeO10M
	 IPGcp4yhD+YEM6aridvfqBhv2hwAHxoYp4dj9TpXOWoFdh7TU3UjjRgzDthdSzlGm0wSw
	 3BvzmC3qZ3w5ZSEuM0Xzw+aunQfx+aq3XCbDRUX24NWzf7xY7yLfKap2R66yg5TtJPKV5
	 gZi2i8mF0TZo/fAvLXc4+X0D69vuiXIszGzh9DtJwAxfjfmv39l0VfTaxVWuf8iULIi95
	 +o35++CuCBGuGpguCkACi3G6sHjmO7S6HtbivimBCM2zoaMW4tBLOhucCWvDlvAKIIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9iD3wIQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D501606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 23:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D501606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9iD3wIQ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso22980f8f.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 15:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796946718; cv=none;
        d=google.com; s=arc-20260327;
        b=YV4OVQYb9ogw7T9Wgc9gWum6ZKYJT1D7PPfZv64GaugHHpZTfsnnK08CulT/h7Qhti
         hIm1UarTR3LnRoqDE9DZj31d0rLRfXkg8e7ofQF1qo81+7YQEYKUkEGzK4NS1z2aZR5g
         eUhIbAdNNXYV5+v5hhZWxjvkMsBUWPn2MLGw2XR9tZ7Lsj65Otp697eYIWdwXTcYMQNY
         7sXVD4QO9pmj578rYUl7Vob0BLCt0HFbo/AlFigzfFtzL9Iz+zTvv9hLc0or22z3trRI
         0gJdHlOPE0ZNlIiKHNSonSaL6pJUGLbTDY7R+YhNqqViGeqkbY6Mrre6F0uRcJ62KtDo
         sbAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t3adtMz8IM9lzCLxHVWHxM0qF800v9DEacFLF/xdkgM=;
        fh=0liPuzaLiwRp8g174Jy4zQXC9yBhLChvPUPDxPABaoo=;
        b=gyNebfo982w7Dc2Yn7KCuzGc4WDAyfpgVEhf3GJ1ayYYWZQJCAa5ZIRYIAczHhADnb
         hViO8HA9wV/cFRgQEXTWZqbEl4hioOwsILVWFlFKYphS/3yZ31kJIHWqFoGsie3BSnjK
         qWhpB7rcM3jWbPRqj/BL7bihdhUwOxqJObvK6vjWaooQ9yDOHPXKujqfCtFbDe3DZwG0
         xzcGQHqQDKR40z7TGZZ18jCn30oOcsiSWGT9Dj134MtUBp0rOFKcGpLn1wzW6XMqm2kl
         8Pb/UXUHfce5nijFI5Rn1wir915tQ14NXtRSj4ugRsUsUbZiF3e2TwT16z/Ni4Eo+ln9
         rbBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946718; x=1797551518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t3adtMz8IM9lzCLxHVWHxM0qF800v9DEacFLF/xdkgM=;
        b=K9iD3wIQBBqZ2oljjwOW2q0fh0IOShW1CxoR/tH4tMSd2XXnSBMxcQF+yP4IxmWXGO
         iQl/YHt9jEICau19aMWTM7fk/K/IpVzCJVW3fpeDt6fMZs1tHluA+J5csrJh43yVRszi
         Uj74TGUtjdtwxR2TE4iL0w5nFJCl1WnMYIY5t6iDJkwNTD6vvrb6d1HC3DXM3sgLlaIW
         wcoig9TYESSQb99015virpd75h+xC5kUftMuI10ofshXYnlh7a8tPSp4fZqImWQWbdYs
         XDzoc3hp6gzTBSO+alk44eHRDRUw0j0b/VV7yZS8ZJKmyU5TnJL9PgIBiCRgMWLF3sZq
         I9+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946718; x=1797551518;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t3adtMz8IM9lzCLxHVWHxM0qF800v9DEacFLF/xdkgM=;
        b=bGkZl8DdIZ6FEC/yi77TRe9T6qPuRlLMXbRU5UkTp/E7pQz8MOXGwMqSQZMD7eeAR9
         stH8IsA4Ft/z9enPCb8z+O8AWnhBNXn3iOtRCWqpCxW6sRxQgy+5RIhAfRBNaALYpcI3
         BXvx7UOLFfWm/jdOnVspnhI9P81Xk+RD39KOm/ULyNK3obUmLW47NcWblwj0wtU3+Ldh
         XO8OMgY1vflmFtU40kp3EnlcGJuJrWoKAciIs1rbsoSC3M2ugDcMqZOfeMbOHE4Gdhh5
         Nqt/wNGxbrCCou1jsKKRp9FRFk31p2t0t3XG2oCFFvSxgWSkV7JFn2rMtjeNcMkebCOb
         5R2w==
X-Forwarded-Encrypted: i=1; AL+hErEOYjqOX/2E3Hp97Td5Hi3k1FvRafh6GI0wRMShTbZceg+ZCs0XHeoc4XCApezFvb9mGvUoH1HmlQvLSiqT@vger.kernel.org
X-Gm-Message-State: AB4q+uF0eewXKyRI+s7l6+GqazEA5kGRif6EUDSYLPQtZBbS5A9fevlt
	VqyHwy7PXb6lnLUzdaL2Wr/64QOySTUPGfZvcQ5y1zQhBcV2PF0+M5/gfgDAtXuJmFbcqIs0r+8
	fM2GSUhclFO9Isn6Xt6TqkUF/CnZQE1M=
X-Gm-Gg: AZFdTZf5K+6OFk5Yo3w1DMzjF+EzmXdWR/jiajbaRnEujorla+K8HghSmjNsetfbwGz
	8v4P4oetugksRoeiS8mzI8DdmIk6I/tL1sLZjbff8eT3UlmzP4EOO1laTGBqh85ScljnAnYYYGj
	mKLpwjx5FeYDRi0rmGO8cEGhK5PkARyYlhrQzZ0h1A1eG2Fpg0E8QwGSJHX9VN7ur80bJmia+oN
	Y26W6pbJ/q+2YLYDftwiA9edLqAlTRBwdSdgwuWsYrs4LMAZWCzZos6lDTkxuwqP8OKXXJa1WP/
	LXNSXeGvM1k/kblWYZrEubyDdYBGdqsSX478t3U7c7myMjpq+LcRevjLyBVbSnybYMcp/z2fLPM
	aLF1jPedCtFRGIKquS1gxhc1inycwGfZafKahyinrlkHLIy2cI2WeghoC5mFdMVW+i1ppzjRNZE
	N6himDAfjtLHgIjOyQYvk=
X-Received: by 2002:a05:6000:186f:b0:492:b1c5:6db6 with SMTP id
 ffacd0b85a97d-4e3907f0352mr67811f8f.6.1796946718379; Thu, 10 Dec 2026
 15:51:58 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210163016.3875630-1-hch@lst.de> <20261210163016.3875630-3-hch@lst.de>
In-Reply-To: <20261210163016.3875630-3-hch@lst.de>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Thu, 10 Dec 2026 15:51:46 -0800
X-Gm-Features: Aa3M54oPzaD9oFd8etrA5ztycGw-HQYBKvrfp6TErUVAkt7C78KHFBs884gjjVc
Message-ID: <CAJnrk1aOFDM8svcNwDroxfyf+kN2oQQ2n91FCzMXBTKcDA8Tiw@mail.gmail.com>
Subject: Re: [PATCH 2/2] iomap: move optional ioend initialization to the core
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>, Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:30=E2=80=AFAM Christoph Hellwig <hch@lst.de> wrot=
e:
>
> For various features that require the file system to hook into the
> bio submission and completion, and ioend can be overlayed on the
> bio for direct I/O and buffered reads (buffered writes use the ioend
> unconditionally).
>
> Move the code to do this from the file system to the core iomap code
> by adding a set of flags to the direct I/O / read ops to prepare for
> passing checksums from the core to the file system in the ioend.
>
> Signed-off-by: Christoph Hellwig <hch@lst.de>

Reviewed-by: Joanne Koong <joannelkoong@gmail.com>
