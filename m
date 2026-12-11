Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004278;
	b=e61hx7NR/D2BJ8g51f6s5mT8GuizIlRxa+e08seKoxKVwkJpxdgjlatxgP2HxiuVA1O1
	 sBmRolSXrLnDx4sggtIJBnLapOH1e6/TdEy9ytv1N/oMUegceLNfeEQT4fgInQ1O2ABKb
	 lovwyPhyhG4sfTZTGT70llZsmfHe6LQmgypTi9zQ876QBa/EXdXdEAoL1LibtSLcMZlgN
	 74zPHR1w9MR91M7yBQ+IMmb1jmZjNnl0fA/EZ2KWgbyHuIVF7k2yuEv5JXjhVOGr0AOzP
	 RASP/8ukJ6PIiEgs/cK+3uSD8fkTW+bl4lotqPGPVsrstJns+yLSdF1Sk0XjtQIBJfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
	b=wL8dLfFWCFZA12c/nE7swVPMYVVOVBPs54F7Db2v3JVw1ejaEpJ9buTDpsuNaFXiEwsN
	 poT8xjnWsA/XsFRIIscUuwHDnbxaCEr3jwRC7u2CAe4+ui7t+s6dqL06s5TcvexlUx3VO
	 tSOzjJPete7WrlJ5/QVGz0c8eUR/B+ISBkiweqoTTKyhbXKP1gC+CiuNFdg8eb5AUXZxB
	 BfWhvqHeLJKTUj4C973Tmi8Rwl7pQYDhbH5RCCYu/44ihreFNcJuAgYvqR+UGZJZhhDjM
	 i39lrJGwwj/ygpqD9xJm/MlNBBxEYQKs+AtScjnjjB7gBFrSMKP+t2qBCyT/3W6dpWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+nwdPPt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9418C606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 15:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9418C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+nwdPPt
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2254046c88.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 07:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004277; cv=none;
        d=google.com; s=arc-20260327;
        b=PWTFEaw/02m/i1Hzw9X3QtaHpAtkW1dFryDEnJVxBqPgUhLJi71SVBZbUk4v0I3h1x
         7ed54lV/AhBau5wHiM2jj8p0cmo1KrD3aOxi0+Wb5BpQUD1Npe2NxURlCmaLz0ASqZXr
         20Hdul2JAXb5A05C6/edCCr8dGy1bX4ZYRwDURZJZ7u+KpQ23UzKmZZceN0l9hdqv1cn
         Hhzi1PuNGaiTKWOB9afhm6y7MLAqCjjAZW920Z7oR08WkEGJ9CFA6uoE1SEYHdZ76tO8
         JtE+tNmDhGWfMfhqu9nh7jIe/qtA9jfWUxpN+mbh2/13YgfG438ohHx6bMy5fh/xyRCy
         BWiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
        fh=4yDMnOmxDZc2yHfYTx5PYURwLZNwhEW7J1824XQ56NE=;
        b=FMfg1dDY6D59BSVbf8wV5IM30bbML8tPDQK1CNZyV8r4hrBZiaZYPt7vVdEXf1FBl1
         NX/meXwy9ch2QY5sZblaCUedp1is38YSAvnCqDgQ2q5m4mNQlSQYH59PumDXVm19oxbV
         clD8OBMy6aQOA8My+2kcedfvf3nBcGxao10Y7pi4KwRejlOJiVaGHMIP49XErK5dSRpm
         4op31rBjZdL4Dw9UHtrrqIJ5hy70SsuoSkYKI+tbmvhBNrfBqZiiMmJb8rlH+bmGkaJa
         0/BKvWGb+BhiPPXKXXyfhbLCainCnkp1M7TrJyMnKuxBRLwF7BhmYWfnPkMdldl38b73
         LIwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004277; x=1797609077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
        b=Q+nwdPPtVFUlAEXG6Agrkqkj5KXj2Z2tdTCyd5X8Ms96USNtlIfNFlZmPuypWWb5Jp
         e8fjq4LbnvK8CLo9pt49YJwiVBopoqc7e0NrPyqPyMar8vjoykjA9M6zs3KvxYot7g3Q
         GZbkKcgO0ej6igm4fbNHGcfYtcBApYcVjJNOA8cwriSnUOgQFxN9UgbDVm+BE43lCpZY
         vtum6K9is2lzlYB1W6GFnyOjUazZHKl1W26TVafGjswRbGjVw8+a0lbgcoYNJvRbUPuB
         GWbHVwYZ7HwC4lbvRphGB3gqA2FpxJAM6O0e+rLSWJZR8NWASBAdvLX9DI8QO41dXxWW
         QJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004277; x=1797609077;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
        b=Gs1ugGFFCdBpjolnbVaMiu1Z3GBrz+Ch8RMHP7ptbNi8MnTUTQeVT8gDoepRkwnfXi
         Xbgw4vavAdFAzlXuLFKAEOwZJFB3Yrv5V+d6tG5lLqdF9MTZLmdwfqaQ3YgrpdOGd8WK
         KKCYQwKGq+F9U++izzWq9SOpZsLW09A6zmJApZ7aTmG69bcWxd8uyMnf6tAY37EQaaqu
         3liWrJozli1Pj1WVfW9C0pptP6SHuR0X3sDpbnnK41Gvh8+fAxn7JJWjDlyM30RyBzOO
         yd7MIxCxNW0zkOA4h6pq8LymqhPxRJYDkNiw9SpcqUMUKi5bGqSe7PaTE6G1nViLXE1v
         rOHQ==
X-Forwarded-Encrypted: i=1; AL+hErGfDnFOmoM4fDWz57PJCnTB233Yim//yfpavgBtVI6koTTvvKD/5qWR78ySaW2If2wNlQAXFN/4bmGov+3Z@vger.kernel.org
X-Gm-Message-State: APuU4Z+Tw6Br39A5jTDhIiTR/X9W/ePWDsE/siNp2hQHWldaUZJJ22D+
	vVggh6jXXzRtv3BS+Q2DLvQDzi3OWkVa0/au4s8AA7jFZRtIxOw4Q5phik503G4dSdEp9HwGlyh
	zcA+wqVvo7pACYvGcJCKJ5drIkC1O9+Y=
X-Gm-Gg: AZFdTZf9AcQmzqOvy3WEWWFZ+1nQFmUpD2ieVCB1LAwvsy9Nuu8NE4jV1J0ukFyIcMh
	KA4QnIkVZN8vDjxQW8c6PB+bijU96loyPIe/LAZR2gjH0C/S3+PqiO+Hf4zVhcGx5/tsb7dGTVO
	iCn0c4ETaq2k8LozbyDQoX4iiUHZC+q4mMnPfxhVDtKZ7oSRBKqwJddeTAdAWCInSPRQj45kMe/
	em74Z1Vnu2T1UtJQb8FCnLpapeONiu2E7kAdFsUhuM2cA4PUwj7WPEj/d4112/vfJWK6Z6JgARf
	C8j+GaY2zCrsiydRZlRPfa3ddpsNdH7foi0VZtkkC1P0gaq5za5empcZT2fe9EuTJ4bFZj3eE+A
	7Oiks1DQ5ym2hvRzRaS272ijEThtp74A9psLFbv1KDivINCaj43vXv2wvzsnid1LC9NV3QRuzy5
	49EEaA0pJ5Tz/K0VKXWRPPyK5Isz8a
X-Received: by 2002:a05:701b:2301:b0:1a3:87c8:7efc with SMTP id
 a92af1059eb24-1b614e0c5f0mr2225491c88.39.1797004276735; Fri, 11 Dec 2026
 07:51:16 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206214429.50817-1-mjguzik@gmail.com> <axwZuFe_PVDj22yi@infradead.org>
In-Reply-To: <axwZuFe_PVDj22yi@infradead.org>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Fri, 11 Dec 2026 16:51:04 +0100
X-Gm-Features: Aa3M54p24R5t2gpwly9pvLid9pWiUEwggfwp9SyeoluCkaFlZdcu3fsXGPAZPGM
Message-ID: <CAGudoHGZw_sqrnUaq-+iE5b1hNtTWGALfbCgZiJR4M5Wa85rOQ@mail.gmail.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Christoph Hellwig <hch@infradead.org>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	kernel test robot <lkp@intel.com>, linux-sparse@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:41=E2=80=AFPM Christoph Hellwig <hch@infradead.or=
g> wrote:
>
> On Sun, Dec 06, 2026 at 10:44:28PM +0100, Mateusz Guzik wrote:
> > Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/f=
ilesystems")
> > Reported-by: kernel test robot <lkp@intel.com>
> > Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-l=
kp@intel.com/
> > Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
> > ---
> >  fs/filesystems.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/filesystems.c b/fs/filesystems.c
> > index a09f4fd95ac0..319fd02e1667 100644
> > --- a/fs/filesystems.c
> > +++ b/fs/filesystems.c
> > @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
> >
> >       lockdep_assert_held_write(&file_systems_lock);
> >       file_systems_gen++;
> > -     old =3D rcu_replace_pointer(file_systems_string, NULL,
> > +     old =3D rcu_replace_pointer(file_systems_string, (struct file_sys=
tems_string *)NULL,
>
> What version of sparse warns here?  I've got v0.6.5-rc1 here, and it
> does not while it sees the other one.  And casting NULL pointers is
> so nonsensical that even if sparse warned, we should rather fix sparse.
>

I used top of master, at the time:

commit 0d159c10fe7d2c1478a399b8f842757a8ba4b87b (HEAD -> master,
origin/master, origin/HEAD)
Author: Bart Van Assche <bvanassche@acm.org>
Date:   Sat Oct 3 10:59:53 2026 -0700

    ci: Add Linux kernel GitHub Actions workflow and build script

> We also have lots of other rcu_replace_pointer(, x, NULL, ..) calles
> that all seems fine..
