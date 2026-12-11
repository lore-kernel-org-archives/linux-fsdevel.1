Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007000;
	b=oTr0NDicAH+WQtpfdqvXYiTYdgHxv8p7nQl8DnnD85Mqsdgf7RIcmJtCZAzKPaxl5lWY
	 irS7WVI4F7bW1WLUd2O9WuCZyOiTLfhS9xO4XaHRr5hSLVOT0U9pHgb0h5r5rdy/FPiTQ
	 gffWROcpSTZxMNq299ezVulf5drrg11nd3Q9EvfKL9YLB3QmAf2V6oGGPd5r8oPKKvnib
	 E0B7ez1UYjdh3sFNyXWRgfyjj3QsqwItUYJ7FVdm/S8ArQhzirDJy9ri3UzNps3pvYGfx
	 nd27RjhNPoBp5Pdc4gkYy6S8pUu/ytXLQJjA58oYvn7eN2c7J3SC16PMPQ99mJxi/3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
	b=EmTUxedD73QdKM/hshuOuZ33+8m/tCaTxJKIDD2wIlrG+U5yR7Zhz1qCK6EbGLIrd6rZ
	 8IlxjSF6oOxCOyAxeh2A//HjucmpxE8jKQE0koveb2d/6WZ3ukegDv3hnSmpZk+OMyOVh
	 r5A0woDnZk7JmHVZqjqV/tOG3qRpBNucyV0DdXwQRDYtAzpKcd/hFI/6vB3PP90UcFK8j
	 ZNCkCFqD5oLkQ+iXuqfpZ2452uPNh1Uw66NmwE/FTiRsC1paYxa4DORKyDl7zSRVgua0R
	 PEhLf1vblDuclrIje8s7lrp6Uak6U0x3C2Uz5vaFuA+5iQs3gmqVZ4Wwqed+qSuLHDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp5ZTJ+U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D93E606A325
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 16:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D93E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp5ZTJ+U
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1686791c88.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 08:36:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006999; cv=none;
        d=google.com; s=arc-20260327;
        b=sEhHtr6P2GteFjH6MpBG5rVsOdlwJ8FRolaPaeoN6fwNx26n+YNz8ZsQ09z4M4SFRY
         6qSA7WwtHx5+ER3crNFpIT1J6rtoXTpZJnfxB9/1Bl8TiEyK7ecEqLVjuJ0jmfj3SaoC
         k65SEww0RZr2JhdadR4s0ydMtw0Cr9pNSVQQtf9vXYtkr8YoHZVZVyN+NAUst3vT7a84
         wXBYUPN+tzH+4JwGKSmNLoRROx8C8/HcDX41+UZsPAqjgjPmj3aiif0zr8eWfqbzRLC2
         YI1rIqWeT3nZ7MeCrc6zIoY8QuoslIQY+dN/Sw4I0FKDoepEZn/vCvpducMKpJgAPi92
         cSMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
        fh=HWz/Jysgr8//8htM+7OOF67x4ltKxwrsDK3gKsyKbsE=;
        b=hVEkyxexGnsPr2zNX0tZNQZsWBTszUqs6uGkgyTG1t+wM5tKYty9ngkBQy53FoMtp+
         bpQxxG6wSuEnbYt0bw6JJ5XR4jp8k8vJY3VzeVpYOgJkpvQkW6jGVTdv4stZgDBEy6v0
         5eX7Y3PoA9VPf6Q7/cUA6D+drk1klgSfM32tgnknCBb04mXGQr1jPo7Qqf5FMvAr3VKB
         sxNRUrcsSXQ1IAoDbcNGMCMSF0cJ1lRUICj+CImBu7YzdkLGgdrFoWZ+rK/gRdFdqcVa
         scrsf8gTv6nXokS1mk85SSJ1+LcXiR9rxV3cv7K7Rn406Grc5shmd4rmUyFIM4OJYJKE
         JHTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006999; x=1797611799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
        b=xp5ZTJ+ULgcbLNs7mHzUmIzXPeZfolPAlB8VtAvdLGD7chQixAa+wysz5EIGpHgYsi
         2LvOzZEKIt6N2atjFhbASIWRBJ9/9RHsC/Kww3VyBL/vD/FeUdDpNbPBfkddSpKBRi+b
         Qysnt+40ZgbNHehYevCpAsP5hWF8TGcmMuYSD34fDJ/3oFIswmJUuhD8eBQ7xvjHZ4F7
         9HOZ1vEMwPnKz7Tfl5hVPccakMkKD8Mm/McK40pABuOjvoRV1cTaeM5ffTLsxVBxaGkA
         r4AKMGr9k2xkX+XzllQYXOT9iRRKOtwqusJbpvIzkNr6Qaw9zZqAI93OrYOVUGRnVvuv
         UMPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006999; x=1797611799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
        b=LYnYAd08Fl3/3+rNTdjuk8k1n5f0mOyVCMIRoHpNqWGVkO0PjGKvED4TwoYeFFGTng
         SWTRLYl+7dJkK2RKRZPD43/bOjDhbQ/XrXnWmB8hGpQwVsonlGuTSB4Jl/m7ld1UZaUj
         gQ+Rqh22Een12iJ0Vf43L0llCk9BGcr+OuGNTHRPgqPq6y5zla7KqJso5e73wf/d+PE7
         SvWhP1GNafrzK3851LoQ1DLVMyqq9n6zVilFjwDWql87Qn46uUsMcc7BbVnH2DK3Ev2L
         R/0bnU56u/k1Pwwm1QWsAEchurTVwnd5QUD8pkVEd43sy7N0BAwHKL+VctHf8WTEFJRA
         aIEw==
X-Forwarded-Encrypted: i=1; AL+hErEU146dRfpDI938vy0/CtlBU3Hk+7oHqHmcNy4wBnJBbhVz7QhDa7cDdRQJd8m/Aomzk40F7+JpiXJrthHl@vger.kernel.org
X-Gm-Message-State: APuU4Z8NdR5lpO/nJvAZpDGIsy8cyXow6pF1BzYE6N3RXC1y2+0zP/UW
	VSJ5YqjVoRHmhQ+qYx5j0Dk9NguEbRNjxZj5+gwMma53nO3Pq1E2lyhe5ziW5ZMGkvAMt3WBcmE
	wEC0GC511kLuDWgzLlbarVZdGYX5irCc=
X-Gm-Gg: AZFdTZdViQNPMDF84B1P6pOfMtxVOTyX+dYSVVF+vGCgLDjcbZHF3qIEBVSllXGCNkE
	Snl+UIfRTsV4w8xCERVqmF7Z81TUOu03a2aT40v5yS/BBD9HyeK6C4ChAilWc3eNsiXiP2yRegk
	vUVgVzdthLzm5Z7OJvG6hvFl5UEJk2DnAiCPskz11B+A3vVRGFMvF3KpTEtrEYJYeRVyU0ZflXT
	+wiY8yGJszIv/PmcQF+ZZwdEr70C1BEBspRdwJxeyYvcUoWQ/k7TMkQm+nITGYH6SuFlKPuiCdl
	7Mw4TCEtC7+6IL14dPfDc2sRec55UtK+1fhDhE6B1QuVJUtPa42aCfXFNyfF2ZoeEqhn4bIgfpZ
	MZ1lsxGbZKeabTl92izZmjXUgd2Vh1cHmKeEPXmMQJx5B+WUiQz/rtWbh1k+ccvzuQnDKRuDU5V
	2+vvaDz7trtMVjAQ+3KBrtp+GSrU6k
X-Received: by 2002:a05:701b:464a:b0:1b2:3497:5998 with SMTP id
 a92af1059eb24-1b614e006c9mr2375859c88.36.1797006999325; Fri, 11 Dec 2026
 08:36:39 -0800 (PST)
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
 <8a2c69ff-3133-42b9-a03c-1ab4ec1bebed@acm.org>
In-Reply-To: <8a2c69ff-3133-42b9-a03c-1ab4ec1bebed@acm.org>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Fri, 11 Dec 2026 17:36:28 +0100
X-Gm-Features: Aa3M54qfOBJ0_q1vmyxN9GgfCc60rmGNWc7A-xtDtdO5gQ6RH3R17QACBrpxfv8
Message-ID: <CAGudoHEPOTn0avWc65wyAe7G-L4aB6UH_c1fLh=wNAt9SgCWCQ@mail.gmail.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Bart Van Assche <bvanassche@acm.org>
Cc: Christoph Hellwig <hch@infradead.org>, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	jack@suse.cz, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	kernel test robot <lkp@intel.com>, linux-sparse@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 5:34=E2=80=AFPM Bart Van Assche <bvanassche@acm.org=
> wrote:
>
> On 12/11/26 7:41 AM, Christoph Hellwig wrote:
> > On Sun, Dec 06, 2026 at 10:44:28PM +0100, Mateusz Guzik wrote:
> >> Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/=
filesystems")
> >> Reported-by: kernel test robot <lkp@intel.com>
> >> Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-=
lkp@intel.com/
> >> Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
> >> ---
> >>   fs/filesystems.c | 5 +++--
> >>   1 file changed, 3 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/fs/filesystems.c b/fs/filesystems.c
> >> index a09f4fd95ac0..319fd02e1667 100644
> >> --- a/fs/filesystems.c
> >> +++ b/fs/filesystems.c
> >> @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
> >>
> >>      lockdep_assert_held_write(&file_systems_lock);
> >>      file_systems_gen++;
> >> -    old =3D rcu_replace_pointer(file_systems_string, NULL,
> >> +    old =3D rcu_replace_pointer(file_systems_string, (struct file_sys=
tems_string *)NULL,
> >
> > What version of sparse warns here?  I've got v0.6.5-rc1 here, and it
> > does not while it sees the other one.  And casting NULL pointers is
> > so nonsensical that even if sparse warned, we should rather fix sparse.
> The Linux kernel test robot uses the sparse master branch and that
> branch is ahead of v0.6.5-rc1. While adding C23 support in sparse a
> regression was introduced - sparse no longer handles typeof((void *)0)
> correctly. I have a fix ready and plan to publish it later today.

Ok, cool.

I'll submit a v2 afterwards with this bit removed. Alternatively
perhaps Christian would be kind of enough to whack it from the diff.
