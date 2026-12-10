Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923269;
	b=JcFJlDsjJ+6WiyDsWRHBpF8d+1Y2QFPiyqZ/bx8L8Rm/wXNv/0AW8ugZInxtyMEERDF7
	 GBLtRSLq5FLxKw5B90NL3Hb584F5Y/j6x1gVCg8mD/KxcHqNUdptuolXicXGTjX27FYrH
	 MY+2joQk+/VWhBWkTXMObfqd8xshQnPus0vjAHg5+ajpB8FPlrCwLy2PH2pMvw6CkJ6UX
	 /onXRaQ7UQrzbliQmda21bBfwrPaBE+cOS1b8sLdQubnFfG98FoleLONAltDP8ZzywTtS
	 BHqkjdEhk8YVPFuJv9XUUR5IzOY2Huf2jf6fbhOuADP5x3oc6kHUkFAepMpdMkGEVhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
	b=nh5CdEIhPxwVtMNhy8mEMwI740RMSpfucKelmwh8GGq/0JdW6VexhgEghimOotDmrcUV
	 lufMiTnAQbNBsPlalSpJNFcHK6M4w2vYAILvTJBk9qoz49bs4aOX3EdmLtm+8IOczO1yN
	 jS84MBwTcjP6WmoAZIuCN1s0+ok//9FIHbEfA/3UwpDe+x35OU/2dgN3IObtO/mErhf1+
	 P/J1sdqcDrux1lcXiHYJ5cpFV7WQJcgi5/JZP4J2zuHobQMUxUm7dzCJvdjiMQ09oeGlw
	 A7G9a3G0mlthGjYcYvDrr3cVrSl5onYNRmkAkqHch3UBnmHBTUXKM3+g0QAnI9laqGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QCQNA0Ac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0436606A327
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 17:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0436606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QCQNA0Ac
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2837867e87.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 09:21:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923267; cv=none;
        d=google.com; s=arc-20260327;
        b=kQkAFzUqFlXMKABnZLSBAEF7Tv04TGQx2ONx+5nHekGCCx0mog6qtwEJJyJsIBaOIC
         yGG7oRa1zNE40PPpsdlLvw5BqDfKfBkNdDNTwHXA72Y3DWgDauouW0x8Npi5RtD+cl1g
         zH5Vvja98gLJxVErFS4g4W7A8wSHkjp311A4UGVassU8I2QWLI+nzQiHqCCTrZ6MfsL2
         onadZUgpWBi2/6/PDd/eNhGF/ojou4Y6Q4Dk06E4BVRGswVZQB6vRLQ4Kd2/8VusF6l+
         RSRlsgcL9lCXVJgrUNXtmhSXPOkAu5VtXFaLZi1Q2b379Xuka/w6/u8i1LK7NhdNEAqd
         2Tkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        fh=1WPGQOyicIhjoAL0wF85fsvYN4jRtEuV5M0P7wfv0ug=;
        b=WnlyOoto+Su/t1FyybjwKdLVEfThwiEgoqfpuABIaZ35BtAyrts4EqO5iQhwvHRn+s
         6XGDGCtIS81zZqSj8k6U35c89RpVpxEos0wce6H012st+2ZIRkXI0B99P3JAFxcrUxK4
         j3QL9FS96emqWgxWRzaiu7jY013yXsbXlmovMj/B2SNgmVvNd6sUmY/Xeviz/GONBPFf
         JCA0tnwRnTIWp4D7HHmXGf2D+XxxloLIt+SkGNzCzXWWh3AVTokaHr9D4FGzCx9ye/Hg
         TezZ+Gl8mef04mCR51Qo2mViO+pDJaISIgWFPr+P5DFmDs90Ah89SU+0UyGCygM7Jzdh
         sC6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796923267; x=1797528067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        b=QCQNA0AcVQZR7GCtnz9jug3BHYmaM7advfcc0J4DeTBMOcbXTMdw5gt3mtaX2QuIGQ
         l7zIR4aE+lI97yJo0PXN/lc2GZnBbhwBTop67jGkmZQPur8lTRZO2HtzZ96exd0z4PfB
         s4vTVDpXznelk2/JIom6SmyMLd+8AKaRNlgpLPrKrcQKT6WW3X+O5H10NAMz+0dMkiJu
         994AGlFUR3/KNQ5RFnG3QnkeFZRYf3GxJbJB1vqWrZkexUzAsGFuBHW2MCruDYvV08n2
         HXFb8UvwIIrxVjvIoPk4cKogJvOlHmOrF8/9stqcSvw3RztDfReau6SFH3yV/rcaRDL8
         yjxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923267; x=1797528067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        b=UTStDxEViTX4bSc1+9U62pdaC9fX9Yvm6QE/92h9qi3goZGFcDV7sPa9nZQdyrddeB
         RAAhEd/0iYepztkEG1uGPU4VdWG3zvzA3SWUGQ+1THVJvXeiWW+hOKq/Y8z8+U3anprg
         MvftMsiuyIpCcH/zJeFP/x4v5BOk3yKHk0ng06i3fe5W2w4zfpIwKGG2OK4X6e+2YqjI
         Tib5IccRxxyOZjL4MiN2gQQAeLIDARnVK12s8oVBCzJAh45RMllvXsMRmCW5DGLpwcZL
         k9UXv9nRsEbp4S3OINou3yfsTNHGsldOowMWH+ckFpHbBf3QNjJ/QNaUtp73J2eQzP22
         UdHQ==
X-Forwarded-Encrypted: i=1; AL+hErFKe/3/7eo5kzRrqe46Uhnq4oMEHuNIRESeKgZzLWnY39Z1+gWKtc+xjR6FLCvyAyswfojX6qVL80G3aMSS@vger.kernel.org
X-Gm-Message-State: AB4q+uG7F6bN2+qpfrtBJi/sC3iouM6pZaZGV8DHAE6TAJrLKULIwh0b
	urN9YbcLNiHJmI8wu+RMzLqM1ufujwQi2eQ1NWKyScD9oe+2pHwsPsbqoRVCUO1lBaYyQKZMaTn
	6Xf2LjLOd+ZOKEuphaB6ZWVUJbt/mRz/R0E2ZYqmb7DBGViHsdC7HJw==
X-Gm-Gg: AZFdTZfCs/UOndlafuUNgOqKctdFbyDtvpcjxy5tOts8fgomgNRZIdMbZbm+IsgV5x+
	y4ycmjD04ljlvOW+zA6CEXJuGxyMszCdvlW3l1jQxQjYbZa2c2lgMiBGsZLnnjG5igE/vsy+qBy
	v8oa6/Zo/FXQoW9nzGUZiCg0EpoTOL2bnuVdFOy5Gc+xOgaea5+3uKiUsQkQjrz4NXX7QjHcK1P
	nnWPx45cSBd6E60K43etz/Cl4G4Eex5XmmLRxexIWrikerzJSz1psTM88B/yJdIJRd9GpeCr4Tr
	jGbysuin2Tz++IF4GPYBgW/lzdt1kBp6Ss4BBwRpaodGfJnhqAhZIJCOiK11FgyVnWYhq5haKFW
	sGI7TqXBCHmpVpqeyymce2WkCi1pGdP1rHw==
X-Received: by 2002:a05:6512:a8e:b0:5c3:a0af:b1cd with SMTP id
 2adb3069b0e04-5c3b4c6c36emr1859540e87.44.1796923266894; Thu, 10 Dec 2026
 09:21:06 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>
In-Reply-To: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>
From: Andy Lutomirski <luto@amacapital.net>
Date: Thu, 10 Dec 2026 09:20:53 -0800
X-Gm-Features: Aa3M54q6kmsOpNy2_lVlo28TQOC2EqZzNql7nP2YJpJyBHcdMhjOpYiEp6QafLg
Message-ID: <CALCETrVFad+fNQ6_tfjdxDU8Un=Xp8YJmi4B0Ut-AqUa7KLa3Q@mail.gmail.com>
Subject: Re: [RFC] Delegating network namespace entry without CAP_SYS_ADMIN
To: Ron Harel <rharel@drivenets.com>
Cc: Christian Brauner <brauner@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Serge Hallyn <serge@hallyn.com>, 
	Niv Bromberg <nbromberg@drivenets.com>, Eyal Kazula <ekazula@drivenets.com>, 
	Gal Raifen <graifen@drivenets.com>, linux-fsdevel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:14=E2=80=AFAM Ron Harel <rharel@drivenets.com> wr=
ote:
>
> Hi,
>
> As part of DriveNets' ongoing security and hardening work, our team has
> been working to reduce the privileges our NOS runs with. One obstacle we
> keep running into is network namespace entry. I'd like to discuss
> allowing an administrator to delegate entry into specific network
> namespaces, without requiring CAP_SYS_ADMIN for it.

What you're describing is an "object capability" (where the object is
the network namespace) along with a capability to do something *to
yourself* that is inherited across execve.  They need separate
treatment.

For the former, I generally find that real capabilities in this sense
map very awkwardly to permission bits on existing objects.  They map
very cleanly to plain OFDs (open file descriptions, aka struct file,
aka what an fd refers to).  You could have an nscapfd that represents
certain capabilities in this style on a network namespace, and you
could easily sidestep all the DAC issues by using SCM_RIGHTS and a
little daemon to manage them.  This is also *far* more flexible than
sticking them in a filesystem will ever be.  If needed, there could be
a new way to stick them in an fs, but I don't think it's worthwhile to
try to make them be the *same inode* as nsfs.

For the latter, you can require either CAP_SYS_ADMIN on current's
userns or new_new_privs.  I think your namespace hierarchy check
proposal is both overcomplicated and probably also unsound.

--Andy
