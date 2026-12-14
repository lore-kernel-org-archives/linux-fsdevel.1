Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797245944;
	b=L+KMFMrOqyKK/tehhH2y7P5G00s5rjUmkkxo8deqnCBwvaiac1SYrPnwXqFSQwa0rAWT
	 BIvnjX89oMNnCm3EKu34UU/oN5nIdkTLqtHMoEeOYdnBZSIoL6IHS8cn5aR5X91HXOiLK
	 776lsuTlrL7RKxV4li9QZmTpFg+1mxCS8KqJOo3TECNFjbsgDqeuK+U6UlXmwHQniyRoU
	 U8EqLdRF0H5YdkZuQ1xsNVK115SVxTMVVY5BXPBw33oe0EzQrsmHXdp4nwkuAofSvw9Lw
	 2tRlLXQYcI8hLNWP7fAcnhZaQICzZlVu0fQ3DRpQo6HuEjlls7ZDyBFaCyd8XzJsRhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
	b=URQaF6wdICdxZYJY1uEq37JkdzTx0XCLKxK7xHsUgpYgIikas9w4AzJ9raMmqNT7tExR
	 HhV6/XkPQyv3NVLN0c7cUa4Ki9lCtr8konH3SRlB/ylc1LBcYroTH1Hlz+VPGFEqnsaRi
	 oSfVdL24nRsdV0RH/d4Wy233w391eLE29gk+L4GC2I0/n614LXpDqvFgVbFC0yPuz2dls
	 Lxky22cd3T7dTdgPSgYKDjar/g3oxpsnPxO/4rWT/rSX9IfC4UMjwStfLrQXSDwGE19S5
	 fxlb5WqATY6QqYzi7JLTCoMpvMg1RGf4OhdEgvNsPwRQMS2lp3lNufh7d6fLmGhKaOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KCDqSkiX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9D1606A327
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9D1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KCDqSkiX
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so7990068eec.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 02:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797245943; cv=none;
        d=google.com; s=arc-20260327;
        b=bdrsMqp69VQLzZT9mXXZjTRL/cA0LjXp3CO5flkJDxwYzMUq/msaOKFyV9rdC48REq
         ejk9FaXwDvr/6yL+h5WvjnholYBC/lGsG6bDsJ3Tnj/EQ1UgEzqtYuPSxVXBy77wGXFb
         SFWtP+W4aBQCSpu7EU0bCu3Qs/BZw+0B7BvwJVBbDQaDQioZ0Kf11LsekaIATMx6YTnA
         nSSodm5Mky371p73m2+SY06UR9xJR97SWG3NUPg/BXsJi7vzDWno2oMInYKxZatkr7gL
         cFgZemXpVYarde2DxDbuGbSFWg0jD/uesqDtzv2HAxhcGmhCipFbrGt4ypl329aFDFda
         LZoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
        fh=iLdnJoX8nzpVS8SAgOVcv2br/nmwbEOubdX8cDa1Pf4=;
        b=oi4Rip1ngCrHMIGeY1doltpfCrVFY3h9lRjGd98QRSQ3wGlz4C9cMSUdjBeaEc7Rjc
         OoeKg6EXAM4DY0bhKswz1JrUq8B46e1hp96Xw/ACEL7vCdCcqA8CmoeecAJ9rm17gWoD
         VgGJbzcbQaPK6frmHXflacixSel8CJ9m+r+CqLK4oXeOMSS0mMmOCWuhnXRNV/Wl7mkU
         jF00CpTxjI1TFOvcs37fq0SdYqRlApMxV/QKqYED+e056+onqrIUNglZaru3A7bCl4la
         NLura+2VRigdCBegsyIQtK+zGFPwS15dy1iOA1afa1/aU0Pt6YSMxnrpls+gMHkITkyx
         VdNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797245943; x=1797850743; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
        b=KCDqSkiXfwcclqbS/tlDp+O/Doe5+FsKYXv/hFzCUhpXWhl31daOatxqgW1m/VphD4
         pRiTPNyRC9uNeWhtGUuXab/56vVA3MqKvLoIPcWnqe9JIwkayELB5o78Jy8gDA2be8V+
         Lmxsnn5BPiZvpx973bkQoU3rzOeuBC5ebwjeheZ4cnBioaNMERwbC8tDNym4sC1LoV3x
         d53ureDWuikdSjcNDZYYUPpLS5AaPL9gR2kMaMOmoMKPDYRJRnaK8Tnnqty/uWA1Wvlz
         vuRJGTe+2wPnhiHmp5Y54oY7yWuHyQkbNDIEkpvjih7HyCJFxrbOBmHu8MizR/JbArGu
         nCuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245943; x=1797850743;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Oj5Mc8sMGMZwuw/6246vrs5zuuGvu4LdG1AumI59Zz8=;
        b=wIvEQkbFCDsA8Dr2gXoji4SCJoajCZLQJeAXUuvaKQbA5LkGYZtIbxr+/hxas7xqFv
         sWS+4knHN8Qn21fz+j188EiJHGiQ4elvy2MzWuW/NVhFrIa6tFeSF6ya1GV4/kMM3IYh
         SHuWt9frxiQpje4y/LeqQ3PQWRjFylLZcCUyLoWPazd+cq4d4Sx9HDLDnk5Hbl81PTny
         4+qbYMHzNya9i9pKJjNrqgYiasOYRkGpxBbmoVJZ5B4b20KRJtraG/Nom9+spg4cw45h
         5of58yaCMXJ8imjZvDIwT+Y2QLXQpGF6dMgk1Ad0z8O6kOTRY1VXq6Rtsy3JQScxvJhq
         g/VA==
X-Forwarded-Encrypted: i=1; AL+hErFlizJN/Cf7sYsTnts1fJDtzecncC/HIxsogo5S9JKTuePmj9Dhy9eftcosNHMKk/+q/hjOQDJEirvBt8sX@vger.kernel.org
X-Gm-Message-State: AB4q+uHD2fBRatEKVWAdFiiV4qJYXaKaW1u9WjL8lSe9T/qUCoFOBxtG
	cm2zNEE3tHSt0f9+KyiGkHmMNoz9u5zLeOQ515+8oCrZat08nNjLQjMZnFe5KOq3zk3XpLUiJ8d
	ODDBrLvHFVPAOoq26E9lavD2g2vtlatQtMOj1m4UA
X-Gm-Gg: AZFdTZfZQ9QN4YpTOtHCrgLvtOQRoMYYj07PtZpMqgf9qolW2ZZDpyYBIBfoBsE+KRj
	7Sqmu0f1vJHJ20g3OG0f9feJfpBM1iZLRLZcexpu0hmp0LdCZCA3x9UW8nPGpYXe/cOK+rBm+R6
	RsF84DhpLnAvW/TViUj9jX0tSqjJR4MQGO+4xedkJ+oKqrhnlyJJ4sX9T3fquPQyhDJDPdeY7DN
	Ro6PeulBq7mgM41Q7qd6P+8dX3FmYc84m8RcGvQnuiycW9VftgxzBxbJUAg9sT7mF3IXajezjDO
	YCBOGbc5x1DPRQl51WxGz3NgR5uz0TFJNiildj1vzt+fFlp1i37PXHKPZpTohoxasbhyG33wYBd
	zMb5Hn4BVbx6sFYBfKdiXWTxkRdILuRGI08I7qFw03sc65qFpligE11u4zw38Kn5dRD/GhSvg1O
	OBRQb4gtowACLqFdQ=
X-Received: by 2002:a05:7300:2153:b0:387:6eb0:fc90 with SMTP id
 5a478bee46e88-389fc93c403mr7852923eec.16.1797245942038; Mon, 14 Dec 2026
 02:59:02 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b1f898f.77af066b.f53e0.01e7.GAE@google.com> <20261213223035.f351ec0c3b42dbf9c655cc0d@linux-foundation.org>
In-Reply-To: <20261213223035.f351ec0c3b42dbf9c655cc0d@linux-foundation.org>
From: Marco Elver <elver@google.com>
Date: Mon, 14 Dec 2026 11:58:24 +0100
X-Gm-Features: Aa3M54rbw2G12xY7Ly7_0Z1u6ZxgK9zHTt3_d6WEr3u6kDChA2d2VO8ZXfa8wXs
Message-ID: <CANpmjNOYxkEbB-SWoG7t+J9DEjMshpp2rKgLtZ4ZucVg455E5g@mail.gmail.com>
Subject: Re: [syzbot] [fs?] [mm?] KCSAN: data-race in xas_create /
 xas_find_marked (8)
To: Andrew Morton <akpm@linux-foundation.org>
Cc: syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com>, jack@suse.cz, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, syzkaller-bugs@googlegroups.com, willy@infradead.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 07:30, Andrew Morton <akpm@linux-foundation.org> wrote:
>
> On Sun, 13 Dec 2026 22:15:43 -0800 syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com> wrote:
>
> > syzbot found the following issue on:
> >
> > HEAD commit:    c7e6e95444f8 Merge tag 'ksmbd-for-7.4-rc7' of git://git.ke..
> > git tree:       upstream
> > console output: https://syzkaller.appspot.com/x/log.txt?x=12119d6d580000
> > kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
> > dashboard link: https://syzkaller.appspot.com/bug?extid=3a6ef48975242c6cabb2
> > compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> >
> > Unfortunately, I don't have any reproducer for this issue yet.
> >
> > Downloadable assets:
> > disk image: https://storage.googleapis.com/syzbot-assets/9d876320e666/disk-c7e6e954.raw.xz
> > vmlinux: https://storage.googleapis.com/syzbot-assets/7205595b4e60/vmlinux-c7e6e954.xz
> > kernel image: https://storage.googleapis.com/syzbot-assets/a6b3a010537e/bzImage-c7e6e954.xz
> >
> > ...
> >
> > BUG: KCSAN: data-race in xas_create / xas_find_marked
>
> Thanks.  This should be fixed by mm-stable's 1d67c218bb60 ("xarray:
> initialise the offset of a new root node").

Let's try this:

#syz fix: xarray: initialise the offset of a new root node
