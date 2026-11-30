Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061959;
	b=Qg5ospqOyk9jWMBJFCZucC9biM+HkCo1dNvpb7z+EuPVZiQdy6RTebLJVIkdiq1HdXlO
	 QWHtgyRUuzGPSP0HVZLaGNPZ/SUjejj6PhEn8wD1cRKv3fjezd4VgqIS9npc9r/WcodGP
	 VmaBcwtvDtFl2AstMa2thQPxHRLfruRuBdPHv86EE9zAzEs1EHKKGGuGgOBmFJZG+jHsI
	 A5fPp3s35mhqvRAr+QGavVcn9t2oHxpXUXnhHKDeE7SldoyIjxY0uH9SuY6qaXWlvQGie
	 hZzeeiqOxi6ObcISb1RZgbcYWm7HMRdUMgZTRB9ZsC8ov0x5kDsHdTuzUIEoUtl3G1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061959;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
	b=LVj5mqD4WLN6tO01bUCZ6QUD2GABZIEE6BsslTIJS9kA/DvdZOZWWA3dfNe0DGC8XB+T
	 0gA2TzR+MTr56U+ldY3Rebx3fbZznzzmCesSRjXN6gL6qFzvljZsgj8o9mYT3xlrplJrO
	 1xSKaTpwvrljoblEtPLGXmYDYcKSL4UpPyVFOwRr7JzrADtfgaX6++hEaE/CTh0eTn14c
	 fubgVCuGQTzs9F6lvWLTSHWQ1o/WMWX07/mTWalPc5prU/1ReyFSLZUgirvA6bRjiHdMQ
	 rVD6KLFJLElg51ipKNNlC2+5h2p6VlRbfkdiPO7oR4blddwFIcsVF4CS1NPXWQmjAGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d7KjNnx9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m63FF19E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACF2606A330
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 18:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ACF2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d7KjNnx9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m63FF19E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061957;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
	b=d7KjNnx99dJDzBvYRruK5Cs7S134Cq9mt72prwdTRPfOW8R+7TyeJruhnDtolWM1lJ/FDX
	Cg/6HOCKO/5Sr1ODP0+1O3djcg+j6c1IdQ6JM13C3kiFR3v+JUVcMClCpM6tdflgLOZBMj
	WPoirN/LYIUUNq0m6HR4+PO1dvVgCio=
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-299-NAZoaMJrP2ujCn7A2xaPYQ-1; Mon, 30 Nov 2026 18:05:53 +0000
X-MC-Unique: NAZoaMJrP2ujCn7A2xaPYQ-1
X-Mimecast-MFC-AGG-ID: NAZoaMJrP2ujCn7A2xaPYQ_1796061953
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4d9d2e261so161158357b3.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 10:05:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061953; cv=none;
        d=google.com; s=arc-20260327;
        b=khCytXa+d4BV60fCfTp363Fms0S48CxB5jvigNCTdzBZq2FdGwFV8rfDRcIaFu/smn
         2Li9y1d06/dh27PtVxpBv5iu3jV9k75sdcqNX1YI806ifw2V35vO/zASU+dD7PAIub7x
         OCpbDANInWQeGHuh5WPsMoe4v91zArW2z5+BVQLgwFojSjtUw92v9I4a4VcxnHf0XvkD
         EEu974GbDiD5bZd9EBy9cV+uwvgBIEaj/sPuS4co0r5AiUDx/SlJAW1FebLZs/8U/VEi
         KCHTc3rCTJfyF8w/qqgpQvhmYnoDdSJsLGwXTNkk3xW0ksNp7bq42j9m34TzYw7l/eOz
         yPSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
        fh=LlhVtSzuLdjxpYVIkHdoeTmwF7G4AV1koWsPU0s76t4=;
        b=RW40ejDzihAmQf2AOIpLG2GLT1enwi9HdyArl7fY731FwgC+HnKd9EbtPvfF06lBzA
         hmzPSakZN74qA85LrYcCMvGZUHJs8NnWGKWZvj5LWAqL34gOemWUcGNYTkJ16ZzQ6ggg
         yRhwdbYRLgO52Yf7qtf5QAlm46FzQlZL+D6IBBWmTC12dclZjFgIEot38byVlLBedk32
         UudLtrJ9S2NhZ+Ete6pUsrgnDd2xaX3kGnu2mSf/4nt8JBdUAddg15Gp0lIppakpwo9w
         vyqrjSzr9m+QRgdEn/LHZJTeAYeOqNMyGukLIVTp+wKI8PKgn3fFTAV42yn5EwJ/2ivm
         3V4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061953; x=1796666753; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
        b=m63FF19EgNBhDX2sAzX1u7V/+xbF0TvaQCQ64qmlyhdrhXpI9nS1P3SLchyLdvODGw
         tVZfghIhzzj6V+DUNqsNb+kQ/qjrdr49ILPABID2WMkkj9Y39ovUAFo7J/ZqTdw7qem7
         pR7FQbdCdN2UhHI2mVtMD/0ZG48dCLkjy/fpeEl0yjNbeYI3w3b9FLc9/J6aXQnWDjUR
         CYVorF3x+mzV5EzstiTbJOgd/AdxKpQgArrT4PGzPzVMG1HIsfNTCsQYBedAky2kk+Fe
         Tll7IZQygY/0v3MaZAEb9zcePCJQXbu1pE0U74Fb+oKgeWVswMun92XTyDguPX/s3bpC
         KiBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061953; x=1796666753;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
        b=Z+pZ59UxgcRccoVMDz3qhKXCNZ9F8Bw30Ew0Ice8WA4rZtxUbb4MvCFZ210tGP0Xer
         EgPit2MRotoF3rIk3S2iQtk/KqrCHvNClZO0yWgQtbpt2x7AD0VPYzO2kegKqfZSS0zE
         InCX4nOfU5KXytuz8pJJVH27Ryg/FIk6cSiQws2bxXSmp9o0ujaDDWB9n7YNFjif1DHe
         tOjlAnqvjycHiBRixHx6A3TFeqevHxu0fPo8fnmMiM4iUzThQYaLdthzf0d+Jg2SQfUY
         n04dMY7ANxiBp0wIP4MSfFXFwwdrs1TLoNzujp+zbQA1Tb+FgkfZskyQii+CwRUABXPq
         y2Mg==
X-Gm-Message-State: APuU4Z9J8SDrucqMz41z+I/RCM6NL+qc0fRHe7A55AnZyE3LLxrzXoO7
	Yvk6D3LoURa9088vpbHlZZAdluFAvTlSGNaVOx4LDaykXW+bhldfL2PCOdJzrLvWH8LLQwiL3bc
	bI6Sb4DMbxXBgOI6YvQlCKd9O96sF8q3ee3tcFgjIeh/SJ8jZRqPclJwQNFEU5pEEPwwxlDiWvp
	ZOsaTyZlUM5AGr/d86+QdwfiCNb0XvicTBg0cIKC13IffT9jf2RA==
X-Gm-Gg: AZFdTZf3896fEo9q1Pi3JYvBDR9ZzO+izcGuYEnhwQ5o0G98IEg26SZlCvQMmqGzCsR
	k0qHZl1rTDDKl7pYl1qPSL2wPNEIz0+vgcxl1SP7VYlEgXPuUdU4wT8oDaEaPSkh3bZajmxZ8gO
	YrHKZiTyl019CW5g3LhxcSmtxewbwz/o4ivmg6Gm7p5ST898QQyhGQlQuPcJgpkhL4aMmbUzr4w
	nRKTZwfPx5868hGnJ4MPYKwqkzZejJ0RHIC4DVNohcR3g==
X-Received: by 2002:a05:690c:4b8b:b0:8b5:6873:52d0 with SMTP id 00721157ae682-8b5687359bbmr80397047b3.78.1796061952994;
        Mon, 30 Nov 2026 10:05:52 -0800 (PST)
X-Received: by 2002:a05:690c:4b8b:b0:8b5:6873:52d0 with SMTP id
 00721157ae682-8b5687359bbmr80396687b3.78.1796061952601; Mon, 30 Nov 2026
 10:05:52 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 30 Nov 2026 19:05:41 +0100
X-Gm-Features: Aa3M54pD_ONIs742EzqzjnMyazCNAMqauYh3xnkIvZVjoiDK7Pv54Clt0bzAksg
Message-ID: <CAHc6FU4Fyg5qaNg6W_Hw53mq0-UfbZVrNg4t+2YokTbvjrFOSw@mail.gmail.com>
Subject: Re: [PATCH 0/4] xattr: fix AT_FDCWD handling
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 16:52, Christian Brauner <brauner@kernel.org> wrote:
> Two bugs in the AT_FDCWD handling of the xattr system calls while
> reviewing Andreas' patch that lets *xattrat() accept O_PATH file
> descriptors (cf. [1]) surfaced. Both predate that patch:
>
> * fsetxattr() and fgetxattr() operate on the current working directory
>   when passed AT_FDCWD instead of failing with EBADF. They're
>   implemented on top of the *xattrat() helpers and since commit
>   f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in setxattrat(2) and
>   getxattrat(2)") those resolve AT_FDCWD with an empty path to the
>   current working directory. That's a regression since v6.15.
>
> * listxattrat() and removexattrat() fail with EBADF when called with
>   AT_FDCWD, an empty path and AT_EMPTY_PATH while setxattrat() and
>   getxattrat() operate on the current working directory. They never got
>   the same fix.
>
> The f*xattr() system calls now resolve the file descriptor themselves
> like fchmod() and fchown() do instead of going through the *xattrat()
> helpers. That fixes the first bug and leaves the helpers to the path
> based system calls. With this Andreas' patch doesn't need the
> fd_maybe_raw class anymore as the helpers can simply use CLASS(fd_raw).
> I've reworked it accordingly and it's the last patch in this series.
>
> The new selftest covers both bugs.

Thanks, this is all looking good.

Andreas

> [1]: https://lore.kernel.org/20260722151023.1308069-1-agruenba@redhat.com
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> Andreas Gruenbacher (1):
>       xattrat: accept empty O_PATH file descriptors
>
> Christian Brauner (3):
>       xattr: don't route f*xattr() through the *xattrat() helpers
>       xattr: let listxattrat() and removexattrat() handle AT_FDCWD
>       selftests/xattr: add AT_FDCWD tests
>
>  fs/xattr.c                                         |  73 +++++-
>  .../testing/selftests/filesystems/xattr/.gitignore |   1 +
>  tools/testing/selftests/filesystems/xattr/Makefile |   3 +-
>  .../selftests/filesystems/xattr/xattr_fdcwd_test.c | 265 +++++++++++++++++++++
>  4 files changed, 330 insertions(+), 12 deletions(-)
> ---
> base-commit: 4a3b05a191ed84099d4ffaff7d29f73f08d27408
> change-id: 20261130-work-xattr-at_fdcwd-misc-7b6ba7c0bc79
>
