Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125024;
	b=XOjkebWuVA0byszrIX2Ja47/8JKspN/uRSahQzFSx5il0BymlcwI+mudja3AK7dKGtBF
	 gU4X3jYJ7jGEZyeeCEc67AOxFAK9TITQ5oF/erTlRJNfPhxeJQyZ1wjkfkt40nj9emUFt
	 NfdN70MCjv9XvoFDEO9WeeeHrcJB7CN0f2R9L6cgBqj1A3wW6M5Vr2LAGSwQ1VgJoyRBG
	 f8qCoLxLUliX+sUaBUj4A/REsrLb6w78vxiR1kfvx5tjBgW00NErBh56zZwPftVkBS/6Z
	 qaGZ7eR+ValP9Gd9OsX4uEq7Wj03RfJcuhGK67Q5k+g8+ieE9hg+N72pgQgS7GX1fBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125024;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
	b=W5xgqAg0VpR17NdkfiHvwz7wcVUFm4I1qanRkxgmLqis5SOBVoYaFIHl1GCu1POaMnsf
	 m1UDSJk3argx1qySuHAYWrm7IohaJnv14TuXqyhiI2ZrvnKi0y8m2Pd2FT5VK9/Zl27/x
	 lySOLU7JtGRohMEAnQ/hn2M01x+FxRJEjgiVZ3Md96KQ7cijwAapV4AgZ3KcMibJxAlNn
	 q9QMgcjWCPTPgmNOW42dMUWY1IAcQGRZZkJCuCIKs5lWeX4itvuGVqyBvGZGm9JFhhMTq
	 vAV0Z2sY/5IF3ughmHMrrZs6BE404nOTkY+xSJ8oD6mPz923+w1SxP/2AW/Xlapr8sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d9LVWUx3;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XAg7SHiv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8E3606A699
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 11:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8E3606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d9LVWUx3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XAg7SHiv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796125022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
	b=d9LVWUx3QAHpZYyD3cauZk6G8x4BQBbubPL8d4eOIEh+NnsyGXkqrnx3lPIN8Hveg0Cm1T
	y9/9K5PvGvVq4xqMA7u7SB2oHrzH5Np6SOZ285EEJdfjgAdvr2d2CTbnQSHwjzC4FO/hMT
	Y+RXo2qQF7Kuo/UWSdqAde29yg9Tb8M=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-648-dxObo2cpO22qE4OBAgpMcg-1; Tue, 1 Dec 2026 11:37:00 +0000
X-MC-Unique: dxObo2cpO22qE4OBAgpMcg-1
X-Mimecast-MFC-AGG-ID: dxObo2cpO22qE4OBAgpMcg_1796125020
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b18c67095dso154646267b3.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 03:37:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796125020; cv=none;
        d=google.com; s=arc-20260327;
        b=J5kOfq4DAPO/IyabkaKZjfnbKYEez+X03ruVhPi5w1vYQebRrbPz0EF0keuO9RSuPJ
         BucgxdM3xTFGaFFjirU05ZEIcf9xR0xIbtYZ0ibOuBs4EC7uCJaNY8zp/EH2qqWchTQP
         NFg4OF40GTDgO9sjvnHK8C4gu81kz8tIuzRFPSSLf7WVVZltnHTlw2S/QI4UuFUm6Wzt
         a6ItQzghcoIvGwLFzmLspI4lpNj5H/9jN01RO5gvnnHKrsHl95k/8C5SMnSFC4fBOBEc
         Xuu3RzORu7BO2928jsfGhDzlNKcdc5YbIAjmudjjx/9fkn0ppX1npfQhkg8KiPO8Jha0
         C91w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
        fh=AM74wPCYbjcJxquL+X72z2b1O0yGtdDO/uhqVGwIZPI=;
        b=LI/ExCimF9coiq7EWBEhOH0XzJFtIIFj41zBTLdQVI6T4yZi9cDC32El0FPZrjf3qo
         1YsCb09WCOP8sq+cCWT0lhMYjBlOn9fNSe/9u5Kw6syq0aGsXMcQmJ68UXhzM6ylI0b0
         SsOR16fAiZTqC4L/QNQuaCBwpJKXfOytygJ5XZUWwJ5ouBb7Odr35tOA7fLOgUiQt1k6
         V01TJpKLlVKShOGjF06b0o36hVRTCt89z6/3h+OINLqxdlI+lvuIZeIsJudb7x2ZYHjY
         dmawCkLPCTCpvb6lsyZkI0ZccqJGvqWBaem5n/cR4buIkFEo9FdUkvD0b1Rl0eYnFbJM
         CO+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796125020; x=1796729820; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
        b=XAg7SHivFk9fRLrsTP/wDAPurswXUkau6mi/PvPkIyfPE+vz+Oda0y3mJAZV7aLf4y
         qXP4OZSX7YLoP54MkAsHdFPtWfgrbmZMQffZU8vsia8+nJUVI084lPxDW05dPFIJ6b9X
         AB5v5+/264OzoFYU4amo9bybXjKH4iaOe15U0GLWX0xM+xwcolVIyVRe8QgsFzMlAjzG
         Z3p8KKS4sZ39K72YjVe+9GPbgCLMLEZqEKym1RV0QUKQUbor5MtF7ZJkV7MtyYUM4Rt6
         16vibm0rXugz6Vn0La+HrPM6HdCh94ZPtN6u5qnx0xi42O3E30OMuY5jX2wqzQ1kADmj
         s9dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125020; x=1796729820;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
        b=zIRWB6RS3NxbxVMnxWCmU1qYY/XO7+H0j2gtEUWV1yalt7jNyIJZNPkJXsXvmFFxFV
         EHX5BpO7fOskqGdNySdtz4TrE6j2cUjLvqG+FvwE+2Oap0gtA/KWiBY5H39BMG2WNsog
         hL0wU3ImoRnjqjFTnUPd31s7AK0GVP/q9xmrpdHdO7p/w6Qu4vELF842F7Ja2Uym4mOK
         TU+ImiKGqJdS7eG0hA289dI42QW+8UkhiijRYlPl4Xt2RIKl1PGm4Z1NfcuPcmHzGw8m
         97Q+nz84kBmPfETVRr5Yd3ePQBiWVd5Nz4BXO8ELjuySl0KAZNrTRaz1XcFseGNmGqQj
         Bp0w==
X-Forwarded-Encrypted: i=1; AL+hErHmMzKcvjSQENGEHVGhUofF+AJoZLgPMugJ2Q3Qvu/39NyBlO2WwWKKJYrmsJcjGMXLGRTvsE3ZI+DOJqPE@vger.kernel.org
X-Gm-Message-State: APuU4Z/IMh+oq6mnhRhQiYLV/nGhBzBYt1UREGLUlJCHbDPpGMtpZnIu
	n0d+5+SfcPl+8zYOWpW50VR3e0u1EomJr45u7Of5vNYNvxU6PWPfHyJv/GxkCvUydqzjLorGvO5
	s8CdleBl6+3sJBRx1xLUzilxYaVVbUqCH2kwdvOIuF1Ld/dopTslS9eyQjSnXkK8FW82bG8jgYk
	PsuYIU56V32rJoYZwSS5YOVrpjfqWssho/F32h2qUP3zLR3DZ1X0e17AA=
X-Gm-Gg: AZFdTZddvC8Z/Q5dAXlVC/0g0PMAMYz4iBzZZ12jB9/1auBvQqrWNFMiO+bf1hXW6ng
	K1sKGGw/dvqS5QR/5NZHrz8KRZ8KhNCt5+7P5PixZQc2/MNHFHdb3hbGaXppg9uQ1xhHL+n/QbG
	BwuXoQpq1usZINZJTkglbwILXHQsVK5AunuQFfjqvm12O0Qn3nzrJ533sVEeLc/NQ2Pjo5xhTc8
	JheEh5LHbAv/ziwgmkkngPYv7dmgWOwvQ9VhyLDHM10rA==
X-Received: by 2002:a05:690c:9a0e:b0:8b5:106d:b5b9 with SMTP id 00721157ae682-8b5205106b3mr165343807b3.59.1796125020130;
        Tue, 01 Dec 2026 03:37:00 -0800 (PST)
X-Received: by 2002:a05:690c:9a0e:b0:8b5:106d:b5b9 with SMTP id
 00721157ae682-8b5205106b3mr165343587b3.59.1796125019646; Tue, 01 Dec 2026
 03:36:59 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201064639.811114-1-huangsj@hygon.cn> <20261201064639.811114-3-huangsj@hygon.cn>
 <aw6GYtXXhsLm3Eox@infradead.org>
In-Reply-To: <aw6GYtXXhsLm3Eox@infradead.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Tue, 1 Dec 2026 12:36:48 +0100
X-Gm-Features: Aa3M54olaBzwcv7WV12CLXW3BK83yvgjO1kGM9YUYdNdRlDBztNhulPAVFS-Acc
Message-ID: <CAHc6FU5L5oc7gnsDZb-TwMDYhg1Ha9Oi5qUyB_0hCtSbFGz5Dg@mail.gmail.com>
Subject: Re: [PATCH v5 02/10] vfs: add for_each_inode()
To: Christoph Hellwig <hch@infradead.org>
Cc: Huang Shijie <huangsj@hygon.cn>, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	jack@suse.cz, axboe@kernel.dk, gnoack@google.com, paul@paul-moore.com, 
	jmorris@namei.org, serge@hallyn.com, legion@kernel.org, aleksa@amutable.com, 
	libaokun@linux.alibaba.com, ebiggers@kernel.org, djwong@kernel.org, 
	sandeen@redhat.com, zhongyuan@hygon.cn, fangbaoshun@hygon.cn, 
	yingzhiwei@hygon.cn, wujianyong@hygon.cn, shijie8@gmail.com, 
	wangfengyu@hygon.cn, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 09:39, Christoph Hellwig <hch@infradead.org> wrote:
> On Tue, Dec 01, 2026 at 02:46:31PM +0800, Huang Shijie wrote:
> > Walking sb->s_inodes requires taking s_inode_list_lock, grabbing a
> > reference on the next inode, dropping the lock and then working on the
> > inode.  That sequence is open coded in several places, each with its own
> > subtleties around the inode state checks and the reference count.
> >
> > Add a caller-owned cursor wrapped in a cleanup class, so that the
> > iterator goes out of scope as soon as the loop ends:
> >
> >       for_each_inode(inode, sb) {
> >               /* inode is referenced and unlocked here */
> >       }
>
> I know you've gotten contrary feedback, but all this CLASS and macro
> magic is a complete nightmare.  Compared to a simple interface like
> writeback_iter() this adds tons of gluecode that makes the code really
> hard to understand, even more so when in backtraces after a crash.

The problem is that in some of those loops, we need a custom
precondition checked while the inode is locked. In the
for_each_inode() implementation from this posting, that precondition
is macro expanded. In a writeback_iter() type approach, that
precondition needs to go into a callback, and that is a really, really
bad idea we should rather avoid. A "simple" writeback_iter() interface
simply doesn't work here.

On top of that, we still have evict_inodes() with a
for_each_inode_locked() type loop with an additional precondition that
is checked before the inode is locked, and hook_sb_delete() with a
for_each_inode() type loop with the same kind of precondition. We
could leave those as they are, or we could complicate the iterator
infrastructure to make it fit those cases as well.

> All for the tiny "benefit" of allowing a break or goto out of the loop,
> which isn't even needed in the usual patterns.

I agree that the cleanup class isn't that important here. It could be
taken out again, but that wouldn't actually improve anything; you
would remain just as unhappy with the rest.

So what's the conclusion: that we don't really want to change things
at all? Or that we want to change things towards a filesystem specific
iterator construct as a first step towards eliminating the inodes
list?

Thanks,
Andreas
