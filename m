Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911675;
	b=fVoZQBZ/ae0A34WaKp5GUiO+lc0dqph7ixLBYFmLNi48r69KXNbtXd7eQIxfb0GQ0rMF
	 cAXvZUaZjezsxgtGLdT/HUELESep8CjS7LivUA+/Pi7sQSWa2W/UtDvMDoQfNSIVYCBLc
	 w3iyVmo4MueC7hI5MgQ4/rkEOj0tknzSEznDhXp3MOpp1BbkjDJ0wIC3mDoaGftd3Se9e
	 gKRoUuXRQzhTB+EdhtXwRbUNowZXHMNtFlEnsq7IL96XXn3G3bpiYdD0gvQd6BPEAsNge
	 twkAp+0CHjOr8PmjCUzMmzOtJqCjx0/HR2kzC8oWEER1LZ02l00aIzPafxSaJ2PT9UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
	b=aPZjPYVdwbVO4rVaOD7si5A3OwqodgF9F3GTexVL0qmnZNklhgkrwWHi2+80m7wcyt+l
	 nqds8czO9HwgZYT0EAnt4X35un8KasDf5XAyEerjTLq6Jl0o5GXDaQOtIUfTvKO7/49Vt
	 mJwgBqJnjjrJytwlEgln5eejbQvSUqmToy/t2c9kDhQK/X+KI+d0KRbjn8W0LPBv5t647
	 vfRJ3QEbhsIeGRo4ibxQXSFc9ait3mmfSPtccFwC96jAMETrlQrr80k/NY2FxsF/zpfXu
	 9vYblpo9cvhObWgHRxIWNvx/eGHY/AAYrRv9ltuCiNkTSUw6ocJZ+WHz4s0jVTUnv0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vco/KLV3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6872E606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6872E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vco/KLV3
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b3402105b9so5110847b3.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 06:07:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796911674; cv=none;
        d=google.com; s=arc-20260327;
        b=kuFKGuKF7Z5woTwLGFOeplq/t45MfV0jI0Uagti7cW1iSaLqwxRCsrr/wAwr6IGX/v
         q197Z+nJ6DXvOvGJuDCe3JiRHZ7cL+ULpm3vJx6Emse0H70hB+Jf4C8bKl12zutsWGRv
         HYzOt9GTGA58a0ndxQcD7hpI0N9ixnJhoW+GlxCOBl2bd+ZYvBSO8zbosZphNhkCiZpi
         iPIQ8OJlX61ppnh6QvVIotH1VmDbsdIgWenCfq+YWBi9hWuIreIKQcvxs3yBUsE/rO69
         9flnNLL64N/a/NcAoUOaNN0rniXX2hmFcKJ8WSziTv2VC4OdX0yyf6DabBxqH1/cWecJ
         WD4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        fh=a5lc961Vilm6e1lJdAlrh3RByjF+fELMslX9hBQHUQE=;
        b=lvXZeJYi1SsSno99xOVOa/uBh0LytqZcWdnrhZ6cB62HkVuIQEpSt5APEAkuBMggEu
         p9zn9/92hiuoiHsPPlo1YlQhJVYKJEo6FeJTe4WPXmVV4yfYUtZHi90RehvADwK61eCm
         AzdflHdjJQhp3gYrQAz17SB045dinpPBjzrNDVhDPd55vLsl8AQ5j8q1MPvvFC3LveEy
         g8/8QNWNuGUeKDrQAqRgRpSgggcxZ4Q+QJ+IAtxiBk99ru6hr2Z8j7JXQbMdxRkmWfFQ
         0OMDziA0vNQfCs9lh/wGYUdihnK/dxlLRfzxhtcPFMAfXUHnpd8D2xCLkjqvBGhUDMr/
         SkQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911674; x=1797516474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        b=vco/KLV3zWJiRK6h2SJeGC+FVa/liriJILuKFLfMAjYUXtLGpKjglQ8CAC8Y5oML4A
         cLufWgXgaFrtZrSaKBh244II/g3tVeV6Y7hTwINuit+CDiCCC/IcXRFOMC95QgWmNAkX
         thpykcvBQ6zYL9Ct78CjzlW37SaEXpkLh/r8my2ZnNYZ+S6Oxq7M/hNa9nulWdGAceKu
         iEw+k8/4YI4d5Smk982/MTH371cTLiV3JdEmRwGt19s2E27TDTE8IHFLfZDUxMSMDCW1
         gfIGczcMsM/KXgNqNtrEYrQxf0ImR+zDs7geb7VJCYfVPDuvvQc92q99kp5IWmYPqc+R
         U2Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911674; x=1797516474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        b=ywF1cry3aEBubUe/L9PsEY5NqQ9zH+kBOvPz2jPaxvIc+hES7/3Y04nUJA+UP6D1Kc
         zSJ+n1XtxGe/8oRx1caGTtUIPhTsXTrTqImdF4FraWI32fhfK8c16yVDQqJoQWbtOfXs
         BaS0jh7RkDNedMRnao5P7Nntbe6Gomrtaum5fTLg4zNigIBz3uWC9ZaCOBxaZ6jWYo5T
         KOLi81+qwRlJN8bqx1wcqRO773dsRaHv2TG4Bwz1gyjm35wxb7AC3ro6qtS3Q3fhLWpR
         F0JJ9FhVZpJ/cwss2smUMXADajbKt63PNR/dRDBVRONMgCvn3BIus+z6ff1Pr6onW4kQ
         XcrA==
X-Forwarded-Encrypted: i=1; AL+hErFFhzivrmLuUpjq1MGEsTGGmM+AegdihJ6Qh7s1nt+rfEMsuC33Zc+VLWaN2jT0N3P7+tE/kPU7I5ULDxjT@vger.kernel.org
X-Gm-Message-State: APuU4Z+64K83uD/axO7TLOy1t80dYS/pm1ePWDMmUuS1qXSLGd0DJt6W
	MArAy/psl++wR6Ja98EEqRCXu3CUBb4pxBum6UMH17KGN7ePZ2mtQXQmhzk+Mfte7WK/pkKQEKT
	oSWsHVxQXa9rLUBAMgIfLXFsFO1ogIMY=
X-Gm-Gg: AZFdTZf8s4Gc/vOCX0iDAUfVEMLKndJRs6M7WMnSz42GgzXzB5EFcilXBT0Kk+EbMpR
	Ml/xisiQ0bhAWzQMDMCvM9kWH3Q9C7PVvgGK6G7p30ospqZCksAqAyDtWsHbMETQS5cJuIyV9Zz
	aio80udxeadsF/VRtc3rVHwD9+mzW9Rrfm+nNKDlCPTQKJNqkiQyYfTA/yh7VK1NkaEhC2JdQBE
	KIT/BNSIrzCjfeYgZngnsia8V4gcYLg0Kab7L/bSgfT0/sCSYboNjNdYvay/hQ51VvUT9s+69li
	o6hwnGFs3ar4OySxu23Z7o4Az42hGmIAo4/ykIpqmfsKChblBBk4UJhnPQuqLQhEV7xQf4Qk/0+
	aASSC6a1HME5QttfP/2s/56PrQjcNUfWeDQykqQ==
X-Received: by 2002:a05:690c:e3c2:b0:8b3:90df:6264 with SMTP id
 00721157ae682-8b7358e7859mr26820457b3.1.1796911674391; Thu, 10 Dec 2026
 06:07:54 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205143944.45754-1-parri.andrea@gmail.com> <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
In-Reply-To: <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 10 Dec 2026 15:07:43 +0100
X-Gm-Features: Aa3M54py5V7Dx5Cv4pm7JncY_ANiUyU_fY0Guh9w6eS9ybDVyvggannDckmHXdg
Message-ID: <CAGn_itz6nf_LK=5PXADYESs0VqVfj9ObWQC9tNQSjsNfiB5-Ew@mail.gmail.com>
Subject: Re: [BUG] bpf: fs/xattr: bpf_set_dentry_xattr() hangs on path_link
 and on inode_getxattr from nfsd
To: Christian Brauner <brauner@kernel.org>
Cc: Andrea Parri <parri.andrea@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Jan Kara <jack@suse.cz>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Sat, Dec 05, 2026 at 03:39:43PM +0100, Andrea Parri wrote:
> > On 7.4-rc5 and next-20261204 (x86_64), a sleepable BPF LSM program that
> > calls bpf_set_dentry_xattr() hangs the calling task in the two cases
> > below.
>
> Yes, that's a known problem. I've been describing that at LSFMM, at LPC
> and on the list multiple times now. We need a generic bpf solution for
> this to annotate locking contexts meaningfully.
>
> LSM hooks are called from all kinds of contexts. Whether the inode is
> locked when a hook runs isn't a property of the hook. It depends on the
> caller:
>
> * nfsd calls vfs_getxattr() with the inode lock held shared
> * getxattr(2) calls it without
> * in path_link the source can be the very directory that filename_create(=
) just locked
> * vfs_link() never locks a directory source because it fails with EPERM b=
efore that
>
> So with a BPF program like this loaded an unprivileged user gets an
> unkillable task that holds the inode lock of a directory forever with a
> single link() call.
>
> I warned about this.
>
> IOW, any kfunc that takes the inode lock from a hook has to know the
> locking context of every caller of that hook. A static list that
> guesses it based on the hook can't do that.
>
> d_inode_locked_hooks was already wrong in the other direction which is
> what 35d442ed1f86 ("bpf: fs/xattr: don't assume the inode is locked in
> path_unlink/path_rmdir") fixed. Fixing up the list for these two cases
> just means the next report will be about the next hook.
>
> I repeat: We need a proper solution for this.
>
> These are kfuncs so we're free to restrict them!
>
> bpf_set_dentry_xattr() and bpf_remove_dentry_xattr() should only be
> callable from an explicit list of hooks where the VFS guarantees the
> locking on every path the same way bpf_fs_kfuncs_filter() already does
> it for bpf_inode_init_xattr().
>
> Everything else gets rejected at load time.
>
> Song, or someone else on the BPF side, can you please take care of this?

Daniel and I will take a look, as we need some new hooks for shirudo,
and we will need bpf_set_dentry_xattr at some point soon.

(Related, I've just sent [1] which, hopefully, avoids locking from new
hooks we add by rejecting non-read-only kfuncs from them.)

  [1] https://lore.kernel.org/linux-fsdevel/20261210140734.994655-1-a.s.pro=
topopov@gmail.com/T/#t
