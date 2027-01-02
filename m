Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903203;
	b=lHGF8YW3Bwv7Tyf/FDj/Ychuaoc2/g3cp674O8egYws110IT9lrjMXSmeVQzv7NjEwly
	 cOE86Ed4jyRs/6ytk7HkaQ7HPj4osP0JI6UZAeXkoXRh/uF7FBgtztqEXDjA3g6Fj4IEX
	 tGzptXgYApmVX0rimNCYKx/IvlB+9kg+VpVfwDm47+/JnxQFEqSw9+mQlNqXuQewE8rnH
	 x/c9I1Tv/2r26QHZKN238Vbe1O/Za2wzIvPtS5DUSfvCpOB/Jv2Z55SdUt5pwjzoXxcCw
	 Y7lYrCFy0D9OXGToB7eZ83zIM9A5xAhE/j/AO7RbkBDbOsa1ywl+Lzbwd12W1Pw4PUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L+Nc1MlKLjgW2fnsC9E4CMSOsrxjRkF3RzzqzX8i7Yk=;
	b=2R7o0jaes2S+2GDQAJDMvWS0WOxv32rbsNrrh5aO+6jmNpBIBBVc2PG7qDMBMeTmcPUN
	 4Ha8YcTsO4nna4CBsCcvaFsTWFyxhPeKvpFpVZI+x7ps5Ruc2XZBtPk+DW974jFJc5DnL
	 j3dnFOIUV+XkqK1LVMinygEEL2QuaPoooK7CotKOe870GvI+JCafy1CijKgzY3gLOqjv5
	 PcXc25SwM42/NAecgStsXwItqbqf56jvtpMFv/0X6jjE/SYLWeQTSUVpQwZAn3KCSKqCg
	 HkQy1mYd/nvvZhV0RxbdzvQbC3MbliCXmsaTVRjTCbYoiDUI9hHVNQzO0CXFXcBj7Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kB3+4nrS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF3D606A683
	for <linux-fsdevel@vger.kernel.org>; Sat,  2 Jan 2027 15:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF3D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kB3+4nrS
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-51484a13149so6640139fac.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 02 Jan 2027 07:20:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798903201; cv=none;
        d=google.com; s=arc-20260327;
        b=ead1qz0KqhpgAKJHj+DANfiaVIt7XOEwJy4xmGSPes/99xUke5Ppe/M/ibgKb08htJ
         X+JvndfcQ7YiV21Et1Gyyb4v4dC+2K9Lxf4QBkHig05avixLzENMGZUDOgBk+4pDSqc1
         4zY1hqx/4hwvSrmxb2mPKsosPcHfpFQmxWi7ps1nTNnozG73hlHu6Ts0ve8qXK5SyRes
         ZoF8wDV63O1FLWHyvBDmgZnntWWUuLpEmbOCYq8vNK8v62HoOUiMtwrW7g3yVsYlBu8P
         NWA90cN9VS8zr/rKb2q92v3aqUAL99qXoivUQbL1eDCr/Jj+tpy8ahWRXlMoDIPyLZMi
         SOqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L+Nc1MlKLjgW2fnsC9E4CMSOsrxjRkF3RzzqzX8i7Yk=;
        fh=DzVTk9EEg256qnlIoWpnxOuPnP59S1U4VPsijt9IBoc=;
        b=lwadVPy457U6w6gN2GZhBjPWFAlv/8zDxt2TV1ex8n4dvxMJESz2cfozNpR0h8Y2tU
         rg6K5PTHnjQTCnJKVcrXvIOCKXBZb8jjeBRSIc+cn1qRklK1EbHjjHx8gUOZ8KY3zCUm
         Y4v61lGn35KyaSa7E5yzNyc833NJInDVEa7RSJRVHnZNSjHGHF7ZpiDsYF6i6A50raeX
         bvtcclU7v5ZLKkaJjkyx2P8ni+Y1e2S9LE7yOfx49P0jCY6sd8Ul8zI+P06tHcI5saDU
         RL3evBtH4qHQKsuwSS35d8B2HghQIFyijxHaoHoPZvAQbUQem7iwOxAO0f39ilxAo3Bc
         Ga0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798903201; x=1799508001; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L+Nc1MlKLjgW2fnsC9E4CMSOsrxjRkF3RzzqzX8i7Yk=;
        b=kB3+4nrSsV63n9Wg19NjSA2+jwfxhYNeuDE+QmfKAJ8bxZYt/I0kqUDi+fh8ztkjom
         LTMuV6x6A3D/rPzuyDu8weSvZmxJaAHKrYQxY61IiajejD4mB9I9Cl4J4A7YtJIbPVOd
         b+1EB9Fj6+CP0gNEx4vw/vZB3z4xfrThKQ7pB8VJUiYVuw4kv3ufY+41aKk2mjRHvlsX
         F7CQPCT86FS5fceGz0h1v8PxtLIe+0TeS2ATNAdbi6Nh2RnCX4vZEi0qP15/inAjJ7TF
         w4ZgQVLByTEgvWeJn9B/i3mrCpdBOn9UuP1C8DK3KTs+vSZXSWgG2JjOqyhv85UPjtl+
         KH+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798903201; x=1799508001;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L+Nc1MlKLjgW2fnsC9E4CMSOsrxjRkF3RzzqzX8i7Yk=;
        b=WwWUhbHygLGpIivrOKgfnju4qhfKGuvMLVC2FRx0ZjJ+ShBBOff/8wy7LTnFaq8JtU
         OcgOQ5Xb+vepzfwdR73VU2n438DK4LkxBDpO/Qx000ONZRHZ1d4Ico02hySTb+yK1dHJ
         5mkRXW8fIJuAnUGY5yrdAYArHYZ6XUVlOb53PwojO9+0GktGSDg3Oto9uvjzIfGbXcoZ
         hE5tgKAHXX/7XGyHlk9QaLJKqpkbMkvQ+eLYCllvgyGI4y+vkRPqc9Lq6kb5w/0SAZ30
         +ueAs6xgNtcer1WB5+GtRNNJOKz5oeaaFUgRsLM4U3xJhZVgIciKiq9t77dTFa/1SU25
         9EXg==
X-Forwarded-Encrypted: i=1; AL+hErHY6loWrjjQJ6YxFQeGtIo7Mgi/PTa2E+D108wOPPoonW7umIbrAVsNIXzypx+Rg5TyPrpVnTPJ1hOFdEDG@vger.kernel.org
X-Gm-Message-State: AB4q+uGuPNM6GmR6abiyt4f0I59/Vgdq1qe9QXmkEtDT4EuM0oUql7Jo
	p63iGoWKhp7/TW0dzaMQUY2tcOp22vc88WAm7iropIa79d/oZCroIyFYDdZAU2MVsfX+UMmUKnI
	aO9XcwjqNef1IeKkiADvM4V4pbYw//Oez9pciB5iOYQ==
X-Gm-Gg: AZFdTZcGawb4N1TBup6iZGQM2ipN5xVxh5VEibsyKzf7gw4gVFW04WDIpqqQmXaLF+e
	HGc1FtNp3civxGVbUktEsebLXnReKRjHbkmW4zAnD2qhcTaUM0wI4CKAVO8DIG81U2WZRo6ycCI
	bSWPKEOMj/GRQlDEiBeV+wt/O1xfomeQoVMecsEWZ5I2i8ksOXrNCsC8q+TH92oAd9lAG4zOr/a
	qi6KUJyPzstnUVEoeyWDm1iO4SrJP25NwgKUt7Jn0Ac+E79pyE7L3RxWUxXtbmC8mMKaZ5W7sOh
	rMdYpKnULCl1ZzHed8yJNluNixexIbXHyHJpYildSGbGyHuJLgfm+QSYnLyGUI9Pme1kRri1nSk
	hiSEhuFxDNtP7zhwVULEidDjFqHW/WslYRJqRrz9aB3tyzM6yPPGVmXOUbg==
X-Received: by 2002:a05:6808:10c4:b0:580:4756:3426 with SMTP id
 5614622812f47-5892d1904a6mr21103681b6e.19.1798903201368; Sat, 02 Jan 2027
 07:20:01 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270102052739.343755-1-ejsusalla@gmail.com> <CALavJQEp45ste58kO133uiGTwzF4TNWqSJr7fQT6M4DMgBgCJw@mail.gmail.com>
In-Reply-To: <CALavJQEp45ste58kO133uiGTwzF4TNWqSJr7fQT6M4DMgBgCJw@mail.gmail.com>
From: Eddie Susalla <ejsusalla@gmail.com>
Date: Sat, 2 Jan 2027 10:19:50 -0500
X-Gm-Features: Aa3M54qoUGyO9sHkIsr8jyhxJlPlYLJyySH7ReXfsdmNtIT_fg2czKU4eT577iw
Message-ID: <CALavJQG0X2d7sbRYrdWOX3nB=YR5nadVBjiNPanfxB5adEsgPw@mail.gmail.com>
Subject: Re: [PATCH 0/3] xfs: protect direct-I/O mappings during CoW
To: cem@kernel.org, brauner@kernel.org
Cc: linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	txm20@cantab.ac.uk
Content-Type: text/plain; charset="UTF-8"

On Sat, Jan 2, 2027 at 2:12 AM Eddie Susalla <ejsusalla@gmail.com> wrote:
> Sashiko found valid issues in this series. I'm working on a v2 that
> attempts to address them, so please hold off on reviewing v1.

Thomas Meng has posted an alternative series that addresses the same
problem and additionally covers page-cache reads:

https://lore.kernel.org/linux-xfs/20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk/

I'm withdrawing my series, so there won't be a v2 from me. My direct I/O
reproducers pass with Thomas's v1, and I'd be happy to test the next
version when it's available as well.

Thanks,
Eddie
