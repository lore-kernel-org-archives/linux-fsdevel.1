Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796593233;
	b=eL9G3ORtNZHvZvTDi99B4hCWm1rQYk2wC/TYPJwEsZRFFVZD6dlWZHjDScb8wHDeyU9/
	 NKCQ+FQmPIFCH1aYyAN+IGcd/1crVOGqxDpqQ6v8fV1JGvaJT6UiY5+iTpnQ3fZqq6pdf
	 yOe4pjCXYfltLF4FXnsq1o+pDzW0sAQN+vPviZPtlFwC8FcrFs6py8fhinToNCTQancHx
	 K5lPkAlEO/abj/267thbfQyJ5X26ljydjCAsahlFweLR/x6mLtDs7ER70eFePmf7K1VAz
	 GLMk8kKUg38wPc9otjImof/pJBhn5/74dPnfh1k4WvaIkig0QLb5dIMtGBNDOZ4iiwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=juCJb9Qam1OWxMVtmRs69EBI0Z1FgC6NyFdCahiwEwU=;
	b=E5WVteY/xcjT78JNRCVItCd0o3ie7sXonDpJdXPOauKOq3C6Ehbna41RDiylZE1fklTH
	 GohXgPPUIv4J8XTi4SPdtjc/En4If4p/BppNViWaJsh4be9xfhQ9q8Qn8IYuy8TcC789y
	 c5OQ1+Ej3WSwkufShgrcoAoHyBAvthOGZbdqngkUlGRJLRqlabBNO3Ui/1YzQ6f1m2M2/
	 Ez3mQ4HJZbZF5UOnamB+VRPnu8OGnRi6yZDvevbMDSCiuynHHifdeDsosclwEboomgPON
	 A8ZPE+fT2Jj+jCVvSpVTo/NsWeaMiT501tAoD3lsws+AfKUEnjdV/P3BCrgUpHzaTCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPFA7SB3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4E6606A321
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 21:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4E6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPFA7SB3
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2900845c88.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 13:40:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796593232; cv=none;
        d=google.com; s=arc-20260327;
        b=cSWYGq4/o/Ubj2dfF3Ww1Eix+SyveQgUT0Y/h83n7Au9dhxaE8tf6PhjJ/8sJ8jl3W
         WPjHDXmVZvAm2ptqkDTY5vQ6RTkuscmaZUdQweDDyrubJmDYC0+SOlnXtueEVUHk5RkS
         eSNBLqBxqnO5EP8FYPeygwoZW0+YP4STbFoOVmRSH5+D3biDdThSqy0j1nDsZUvURcHE
         94xVxW99GJBUl2c5Je7CFnDiyLDvzkaIoR1UYZBGmSKq3EwQDT8IqImmGNDxU/ANnowg
         oI34lPPH9EozK03+EM49PgPMB3bLfOAYv8Vy4bBdFoaMr/Kzv/LBdRDGgCxrBbKjgNmf
         WN6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=juCJb9Qam1OWxMVtmRs69EBI0Z1FgC6NyFdCahiwEwU=;
        fh=9BCKed/jHLy/y3qTZ2SqZrltTvcnxjkCfCG6eY9U5KE=;
        b=BBNquLUizVexjVclu6lNFwdCVcdHwzbYCMyR+llshLx05t/bM8+lcpMnAFsLMtcRKG
         Rlrp0tymHUaM0LIQFbVsaTg7pvE+Z8o44k9M/PhEmk/CHa2zOXVnTpqclqYSI0dGVGlb
         ezkKcB4ruNN9Zvwp1ud0tarKhACFcDZBbVUFNoO432i9YaIkZwbF5mgH2fI1uqFdfqA0
         26UikbYXjlhc9CrrYoFdOV8OlEY6EySxechb632HRdJzA2LrPPWo4JGIobYAqvaMHe1T
         iZu4/zQFMDM/wDwowheGMmfFJRALoqOBbLv7VLfJY8K0hgpOxEDHBtul4TC8cTZGJH1E
         AhnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593232; x=1797198032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=juCJb9Qam1OWxMVtmRs69EBI0Z1FgC6NyFdCahiwEwU=;
        b=iPFA7SB3ZD/pMOGNUxEinEE91Gm1rfeF+gGnh1ZtcaHM/og5bXp8G0dAWnabSDHEdE
         05oAgyk3xXPZk3B9qSn7u9kUfdbD5Ivi5ai1OKqxcmZ+2YSabb5afWXQEmytJTdfbolO
         GQnQMpcSfAd3BO4Gs5eq/P5MHzvJfkTXJ772pWrAOCnsTEsuc1STseJPGP2HjHgXq6/5
         cST8bhz5yQQjReom6/MjTpCsNWm9czKqqdNOLR5Driv6XspdBALJt9GbB1quJ7Quik3f
         iCyW8ibw0OHLdDM/DAuUszehTpYSX2XgPjau1L7OflDG24kSbAINPhWCWHsY14Axb1Fh
         dQjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593232; x=1797198032;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juCJb9Qam1OWxMVtmRs69EBI0Z1FgC6NyFdCahiwEwU=;
        b=bc05G83KkQjHITI2rMEEIEtYZNccJurUiMfdaCx8rdEJcGycHfPh/RM4CxQ9MBlSEK
         940lkHiW5+YcVriKbC2hGsbKFL8SwoiLxvxcxjfDRfbnrh26xCSkBH7hZKMOljp105Oh
         HRH/0KPTTXkWMRajwrbMCVDQz3e/XEFTnzh3S0kIM3MvJnTqzIfBqn95LQgvBtoxGwqX
         H9KskYKjm7gt23WNGyFTb9WuEJsd3MrZnLBE+HTTBLxugEP8zLNw9bweV34HF/bFMPGz
         e7dCcbPmslWVkll6hDrqeXIPkd5n+4R1kJtCdil/N5WxixogDmphAuj6//W7PS5kvdER
         QU8A==
X-Forwarded-Encrypted: i=1; AL+hErFdeRXAMI8RPZCNHHsrPyRb9vrcax6L4AHpcPCouvT9vzISm156e+Nh3nwJVFWwzIwJ5qvM+AaXLYHs58wC@vger.kernel.org
X-Gm-Message-State: APuU4Z/t8vwEHbVbrL2d+r1khKeB9UUxXQ8rAY3lTEEEtoKOF1VjRADz
	e2qR5lMAYpkN0S+TE3tIs2fvDIm889MpTSjCDVtIIaAmdEIrw2Tnf9gS1AxfOooHTLVKQXElsj9
	FIOyrtTWv2GU/n9yEFxkYmKqjTMn3Rkw=
X-Gm-Gg: AZFdTZfEDLpqF+T43aMopXW/3cZu8tvtriOyUuB3r8YmsDvakmU51R199eml+QeTtep
	MPhXVnU75bOZd9MXM9ggdWjwTL6vRQsn1CmvdgFddNeB6u/7ktHY8vSL/9wgC4zpkbj77NGbOfh
	CWFPmNjh7TqAPe27jHIzx549wTOU3CHHDrZFuKipiyx0tQwrIGyXsfIRC/MpKm0prSDmRRifDFr
	CPpW5itBYXc3pZlrxJ/8dhBhnD0MlmjpyTOIGPjZdKaRRem/V2E6QiHbvrdyEyHujCVi+69YcvA
	sglGwlR4Z/GdpZvsC9Iq91HuFviKeZvfLEvaGj0k7CGRb5db3KFiCQhS/02dcDRK29YpjmAo8xi
	pbnmvfane51rZJjInxm+FE6zauQpUb9+c6uomWFNU+Kmc0p6fP3IDUSa6b+NP72f5nEIqf1cFbA
	U9fxop28mrfN9+O0WTH7H3Rw29gdXP
X-Received: by 2002:a05:701b:4594:20b0:1b5:23e7:3387 with SMTP id
 a92af1059eb24-1b5d711f9b0mr8373328c88.19.1796593231492; Sun, 06 Dec 2026
 13:40:31 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205132700.3482493-1-zhenwenliang@google.com> <CAGudoHEjY3htJnV8d-K6YsqC6YRHibpmgSXisGMOJfKSdpYsag@mail.gmail.com>
In-Reply-To: <CAGudoHEjY3htJnV8d-K6YsqC6YRHibpmgSXisGMOJfKSdpYsag@mail.gmail.com>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Sun, 6 Dec 2026 22:40:20 +0100
X-Gm-Features: Aa3M54q1M5qq2iEqmt_lMHUcIhTAIfx8Ye8ZD5DMXzU3UaAEOi6bI0zynbqoG0I
Message-ID: <CAGudoHEF-eAh9QULj0ie+S=iPAOfeZvqft=6VrHCOUBecUiSDg@mail.gmail.com>
Subject: Re: [PATCH] fs: order the i_readcount increment before the
 break_lease() check
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 6:38=E2=80=AFPM Mateusz Guzik <mjguzik@gmail.com> wr=
ote:
>
> On Sat, Dec 5, 2026 at 2:27=E2=80=AFPM Zhenwen Liang <zhenwenliang@google=
.com> wrote:
> >
> > A read-only open increments i_readcount and then calls break_lease(),
> > which returns before its smp_mb() when the inode has no lock context;
> > that check is an acquire load, which orders only later accesses, not th=
e
> > earlier increment. So on weakly ordered CPUs a racing
> > generic_add_lease() can miss the new reader while the opener misses the
> > new context: a write lease is granted although a read-only open is in
> > progress. The lease side is already ordered by its smp_mb().
> >
> > The window is narrow: the first lease or lock on the inode, a read-only
> > open on a built-in filesystem, and no barrier from LSM or fanotify hook=
s
> > (not audited). Add smp_mb__after_atomic() after the increment.
> >
> > The problem was found, and this patch prepared, with the help of a
> > formal analysis tool we are developing that uses AI assistance; I have
> > reviewed the analysis and the patch.
> >
> > Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg =
in the common case")
> > Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> > ---
> > Compile-tested only (arm64, W=3D1). smp_mb__after_atomic() emits no cod=
e
> > on x86, so only weakly ordered architectures pay for the barrier.
> >
> >  fs/open.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b0..f3a7596 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -957,6 +957,8 @@ static int do_dentry_open(struct file *f,
> >
> >         if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) =3D=3D FMODE_READ)=
 {
> >                 i_readcount_inc(inode);
> > +               /* Order before break_lease(); pairs with generic_add_l=
ease() */
> > +               smp_mb__after_atomic();
> >         } else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mo=
de)) {
> >                 error =3D file_get_write_access(f);
> >                 if (unlikely(error))
>
> Semantically the patch looks good.
>
> I think generic_add_lease() wants a comment denoting what it pairs
> with in the open codepath.

I forgot to add this happens to work for the write case because the
cmpxchg used internally happens to ship with a full fence. I think a
comment about that would also be prudent.
