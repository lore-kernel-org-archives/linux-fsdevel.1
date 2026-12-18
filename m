Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629524;
	b=B1cdIVgsYwOPbSxbPKTdcqotyHSAG3apsIpPlVI7+oZgv3JdHhwVvFnDGuytghOKBOOi
	 q3nwin0JObegGsozP6WiurGJqUEvaMsPzhMcne/xxtOMLKhzugApgsWvIt7hA8Ij400KP
	 2GfhVb0cYNMG7T629G3twJUMPMXFHiUMOtHy6ZPfWfIKUePxZ/qJe3/l/HRAS2Ip7veFn
	 +fJKG9H4UHs5+MPASEVMBLJgNVa8dwcr66tht3omGNE0VDkvI2Kqn09B5J4SLvs48W7Vn
	 XoBHbgkD6l0dStPzPGxqIPdaa7N2d454xXCrfNfOtIap838nmQGppo3Dutvjjj6ga7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=P8wwbo3N1HteqMTWpzj7IhDBAEmQ1Cu2VsqmgCK8ZnvpHKl3jswh6sHKyv6IBf2eQfNz
	 6QDUeQZ8/GUClJ042j+Oj7qpgG5CcwWVGYHZI2/0yToFhmk6ICyFb6sxDRtG/+0dZsOBK
	 cCknH0U/RoEK7TXtp9RFysz9Gn/kenCC7HTqCpbtptnQko7gWRTCAC8jP46cBHaFwmekN
	 zocMylIBqomIpeVoGRois1LQLpEtTu3EWULxceN0oS9Lpw3GuRFvjxhc/+9QJZkez67Ry
	 ILRQcHaz7vgqpwXjQO+QBfrWSceHgWqUnlyyFk+vR9AtHiTjk/FYH3eoyWNs5FQww6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LRmpgd5o;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FBB606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 21:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LRmpgd5o
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2799230a12.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 13:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629522; x=1798234322; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=LRmpgd5owbeU4hlgmonhyY+GC21LM/2sqz9BgPUgbdzZX+Qxz5pllvJ88inlwOfqCA
         7yyZXsgfzZ5vtBUNEnpDu98Lhwi11JTXbNNPbXixTxN6FJlo4VXVyCazIwO/kYfUkjZA
         5OrCsITWj1Lx9m2BIEo3KSOR2ea4PXjfGW98w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629522; x=1798234322;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=1XjVjaqrmeNYrjzh1jL9SpsHG4+9zf/YdgiBHbTGmeAFPSV9zdpC2AF5ZdvGC7VNxr
         ceeLPkcI10SWjUqf9DiAPGw1VWJp2d7HBrvR4zsNfwU5lMekRHlQdeXG829GrTuGiDAY
         570ovuAvAdAd54wf2+1YAZLKZlFSSeYQ7uyFm1n9bbaf0fV/697iViPSv+7RQxsG6iF0
         BhUZQsg052FFv0WGVBbMy54uYk19or1O1RY1QpVVRI6IVwoHxu+3uyRFvpUwmb8oaHOr
         E39CAlscp8BXMT32HQ8WzFhoTlY/PfIzuL2Ue2+mXIjiFT7cspvP8qxSGY5lmHuath/c
         Dw2g==
X-Gm-Message-State: AB4q+uG5mX8DV3jy9SprkKOkmcapcYGP5HJ8Pd/u7xxrvC8rz0KMbaPh
	ciIz4flzhdC8U1timor+N2FkOUgl2vo8v2PYo7K8D1T5X0y10zj6b95TcuagviZgQ04ex6DZ+3N
	X6yG3LLmm8g==
X-Gm-Gg: AZFdTZfSF3MedTcvvEoXqFGxse9VlspPe+Ytpm5KGaWhm4+hEUEPpkS+p64pSvbASRS
	MA1if78VlNGMnf/MwVhIi8nVfp3CYy2UqjvnSXhjUDf8HNDNHsKbkUN1zuj6TfS3ElwqxIt2pFP
	WeMUsVME5xjd0Va9Fojtlh7XwW9dp5aVyjcsxm38gy/8cS3ROvqlM0P3JyWP1rf+75qDAlyH1Jd
	yJV65yVerhThbq5eM6/FF1ZH848BzeqSmbQNpEKoaZa9DtvaTtOsFHCkYrw8eGBT7QWwN9Md9kJ
	6oZT6sKI/tCm/FJ9QbgYgasS/ttoIB3dMmIMPQbIbE05zUquks7rUU251VIdf7YMR/j6SRmnmLS
	OPDq80LfhzjTt9eZvwCAXYt1/Unv/9O/5qNUCMFboVY1FpzE8i2bWTGyz3BOXEoq39Gpd9/zpz3
	qWa9ht6eBZlg7XiizIoiyhZlk4eDKWuJJ/LvNcXwrk4qQFOSqAPps+9jiYu3rAL9/3b3K4y7Cga
	DEF4Ly4nYpDjKj2QV/sIeFBeIT3cqXzmbeApueqgqtZdpzLPnVMZn+gfHWm1PsKlRUKEQWHVFJm
	2PHCU0gXq9jIshX/K2uB5k/2lmsCZ3Z5JDk1WDxpyBdx3ln1ULG6dZ74eo6c7S+8hjfl2jUavoU
	AT7kfno4i8Q4CGez4wrUuioLF
X-Received: by 2002:a05:6402:c546:b0:6b5:646b:2c39 with SMTP id 4fb4d7f45d1cf-6ccafd52e7amr1446720a12.30.1797629521692;
        Fri, 18 Dec 2026 13:32:01 -0800 (PST)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com. [209.85.128.42])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28459sm4320878a12.15.2026.12.18.13.32.01
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:32:01 -0800 (PST)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso20198635e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 13:32:01 -0800 (PST)
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
