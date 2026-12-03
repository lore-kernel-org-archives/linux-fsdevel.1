Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264590;
	b=1FfbN7IljKmg4yqqkq1CFMUpPA7Sq/Ijaed/Y1JBTHlb4SwEAiZpeeqBjfdF+F2yxDK6
	 1U5EnfC6zoZArW74dfb5lo0QQgXA+zcYvWNNstUQNlLC6SIlymxBjkN/EC9EJvn6X9SmL
	 NAlsSBlhUASM7ybULWs4j/LCidHxZnRCX7iRnX+MRi++kVH9vIudrpNbnLJchBsk1Erul
	 zFGPFlSzM8BLrPDl9h2YZzwoN03on8ie0sVG+V7Wd976jFIb5K6z1ITAkWozmUj+FY/We
	 RGci7Syi6bhnWLGgzT7Mlc3O6XbQjQsQgSLos9CS338i7B7Q5xvj2AULFwV22Eo3d0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
	b=ztQYUyWZ72NrNwYxgriggX6sa65G9O2oGPmWhTqCArxvFFjSaLsPWYpxJ0jAcV6HI+c9
	 pIJLWpebcC1cEb0TZ0MsI5VFgCipmqJZ5ynDeviX4nnwIAdEOWF32vISEZbxEOH2ycv0L
	 GreEbDlZWpFvpoxLes1o396ATIqWgb8DvJ+6ktMcAdz2g4QC4IexFegBp4faCeHtExSVC
	 cTb+lCmDx9jo8eQKvgOvEBPH2rLUw6t3COHqIfly7/PK162JeT2VQfeMPGkrr4mlxbgm7
	 hbZvKgO0TPGaZj/gTGoOV9y/uU2+dY3a23LdToYGtLetUR0jkCnuT3YPcqITqZw5+pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=ba13v+kE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F36606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 02:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F36606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=ba13v+kE
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ccca948203aso9520558a12.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 18:23:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264589; cv=none;
        d=google.com; s=arc-20260327;
        b=F8F3VAV5lqCgd/IsKPsv9iDAA8j8uoJdCNuy0s2dsvE5KHRvNuTM99MQ+w4xLopZJA
         gzd3rMmSUR+ty/E1+FrGG5ktWEknUAoyDkIIMOGJ4mNqsJ6WK8ua+mPCxPnuoKF1ECPc
         rAOxTUP6ogfTrtXrjyrlcgoGeWRWKKDpNRSCVgKBHSRcoKyVwuETzs7pG+GNn7u+2/7V
         nuR1xCa0inMH/2FgJree9HZwYnJ5Hdf53XiikIQDds81YSLh1pLZ0Ig4NTK93UsdAO3W
         xQ1MCpiGDkJpkSWdqwomL5hwXzlUzCkSfqEua2jjfW8rg8kmZQX7m7iZmLn0RdKPMhdM
         WAhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        fh=usoVW+1Mm5ajVS2d8wDSCXhNuGg7TsxymO6c/D2stnA=;
        b=H1vJUB8VDikTVNbecM5DIf9kc8UdgaC+mvBTt7kBUqMQjV20FRLeaww9mx/F54GsUr
         RILQGNEjfgMlk7NJgGB8KhPIOe38MOthfgUhB8tZo/ljnig3h85hD6bAhbsJVhYs0tzz
         i6+DZ7wO0o5bLkyVTTeeErzjKhmHvaU+sv66fzt+VDiz+/vzA2W2qrCnQ8sYi6A81f3F
         aEb1Av0yYJw51Z5AG/K4b93Qz7QMHbUVJG3J7U6aCYssuox6Bo443R8KFdHaL2ubgZio
         JoUBJWLNcV79vw0i/MVq6rJv0nG2MrtSIrhkssJ9ikddZx/AGwpxfmNA/Qge3qeISaCu
         uUJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796264589; x=1796869389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        b=ba13v+kE64/u04Ar7bzlR1WEFtMLo06rLFM5GdubQdzb9/HVTVOTtwSUjxGm5OskFS
         AJLUeCCdbQYuJQgUnpDrmDx3x8PTd04+8ON+LU49DMuL/L99TX3iq8c1BPGZAstJmb1L
         vT0x5GxTQOu5Ig2owiI0lj8l5yhxNF9sd0lrQ5CiAeDyFZY5zu/zuLOkwA8tiAROUL5b
         ZRgH+JeA7y8R9GuPAmnvZIxLsibkpTq7DyXrWiHaL0YJ6HBNNCvP+YdumWM47UCTzBq5
         aWjOd+VubAOJFSe8CYjSrxOD6vMFqw45r8Zp9RJUuodt/9s/Bf26r1B80wWDobPL0mlg
         N4vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264589; x=1796869389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zaNNDxXsxGcas7ARN9KCibQuTRQbkCxCnqgXJ6J0YRk=;
        b=SK4X9Y7THTOrYYl3D1N+9J8ADtlMtl24a1fEyJTYSwcNqzFLiqFI7YHHSi/5aaElvY
         e57Gf5sFya7m14h8i5rYDsMGAtwYhg60T/72LD6kXxtF376vcTzAWXjkaOcZHaDy5PT8
         n8dr1/fgfJmnIhYmoq3bERbzMbBStXmT3HHrZgMsO/nP1R2Y51kYroxnU3LVdmItRIwM
         NUOJx+sevF8dSubhSmwsxK4Sg/PF2ELXaJxoo6peTq2cQRP8vL9SjLdf5lf76c+MlXCZ
         DfyELKMqvIJre0GOa+QvMe1veeTtQY/pq7gGpNh0Wgv/UYDKrC8gWwbmnUhXuTxLfR7q
         oepA==
X-Forwarded-Encrypted: i=1; AL+hErHH8RVmmRnYd/y+BTQWM09i1+z9ym66B6mvtErlfCWKVL0rJemdE/MyaOzVoVkdBFKo/enWD92+eznRZuax@vger.kernel.org
X-Gm-Message-State: APuU4Z9F/RFiQ1toB8V5r6ZmbaAkMBN67uETu8i7GDqA5Vlsk6Uiy6To
	T6TNMNFSVgq9APsexWGSetzpMRd8OzkWCWrLX+Qzy7FVXkvi4E/UCNqvUTmarhz9v9OMPHyl4Zv
	3wRG05uGX5TUr0zKWPhj4P1s6epvzjv2yb4EvTnuh
X-Gm-Gg: AZFdTZc8FOvucHyQn+eAVGVQo8IF0ulbNSfh4bcyTitfEeWkzb9kx5Ki6x6rK841XsK
	1I9JTKr/A/XoHPc18zdEKX+82fGxR80sAqpl669NxBV8JKq3TCgylMDwqiXeP4Cd/3+Rbjw1T7g
	4FvA5bz1ToKDDIKzXhQRtdjhgGanLx16ZqgMpPULMXzTLFljmyEGVV9TIQsxVlWMbxa1njqZqg+
	ToPc36RvN0iTgqpVzMXDL89d/hcWxrtLQnOQ8HWk+uEanOm2zKhvx0ZAChdVgzRucW3BC6kNpzG
	TZC3QCK35OJeHeHJtJnVWzlBCCdZam2c6fzSiuGPN0NTwGl5VA2YFaVv/R6cWJ6SnDyZC7xGbO8
	6dpCfXXF9W+UUNAiAoJamuSoBMEF2GWHSquLrFFDj4BNQ5AcgIs1cPc8LN85oO1x0+dhzIQ==
X-Received: by 2002:a17:90b:578b:b0:3b5:a3:4433 with SMTP id
 98e67ed59e1d1-3b500a3463bmr27000421a91.34.1796264589301; Wed, 02 Dec 2026
 18:23:09 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260907-selinux-pokemem-v3-0-0bafbaeafe50@google.com>
In-Reply-To: <20260907-selinux-pokemem-v3-0-0bafbaeafe50@google.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 21:22:57 -0500
X-Gm-Features: Aa3M54r7IY8HxspoSwcxwV9DbKR7nom8AL02p45wk7bOUpe1xivT_Vnvb9JjAXI
Message-ID: <CAHC9VhQ=YAVmtidQXU9PE5nx85txy3ERQHMZjUGC4Ug6pjEH1A@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] proc,security,selinux: let SELinux block
 FOLL_FORCE for /proc/self/mem
To: Jann Horn <jannh@google.com>
Cc: James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Jeff Xu <jeffxu@google.com>, 
	=?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	Ondrej Mosnacek <omosnace@redhat.com>, selinux@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Sep 7, 2026 at 5:00=E2=80=AFPM Jann Horn <jannh@google.com> wrote:
>
> The goal of this series is to let SELinux prevent the use of FOLL_FORCE
> when a process writes into /proc/self/mem and the system is configured
> with PROC_MEM_FORCE_ALWAYS (which used to be the default behavior, and
> is still used by current Android devices).
>
> Android has SELinux policy that attempts to ensure that only trusted
> code can be mapped as executable in several system processes, but this
> protection can currently be bypassed by writing into /proc/self/mem.
>
> I wrote this series after discussion with Android security folks about
> the state of proc_mem_foll_force() restrictions on Android.
>
> I'm sending this to:
>
>  - maintainers for LSM hooks
>  - maintainers for SELinux
>  - maintainers for VFS (because I think they generally own procfs?)
>  - some MM folks just as FYI since this touches GUP usage
>  - the Android folks I talked to about this
>
> I think this should probably go through either the VFS tree or the
> LSM tree.
>
> The motivation for this series is that Project Zero managed to write a
> remote exploit for Google Pixel partly because of /proc/self/mem, see
> <https://projectzero.google/2026/01/pixel-0-click-part-1.html#whats-the-p=
lan-seth-and-jann>.
>
> Signed-off-by: Jann Horn <jannh@google.com>
> ---
> Changes in v3:
> - pass opened_by_owner as boolean flag (Christian, Paul)
> - call security hook independent of kernel config
> - documentation changes (mainly to adjust for changes above or suggested =
by Paul)
> - add acks
> - Link to v2: https://patch.msgid.link/20260825-selinux-pokemem-v2-0-b46b=
c64916d8@google.com
>
> Changes in v2:
> - change SELinux hook to only check PROCESS__PTRACE (Stephen Smalley)
> - rename ->introspection to ->opened_by_owner (David Hildenbrand)
> - rename introspect_mem_foll_force hook to mem_foll_force_opened_by_owner
> - improve comments
> - add ack/review trailers
> - Link to v1: https://patch.msgid.link/20260818-selinux-pokemem-v1-0-90cd=
2357ee05@google.com
>
> ---
> Jann Horn (3):
>       proc: refactor /proc/$pid/mem to use struct as private_data
>       proc: query LSMs for introspective mem access (if PROC_MEM_FORCE_AL=
WAYS)
>       selinux: require PROCESS__PTRACE for FOLL_FORCE introspection
>
>  fs/proc/base.c                | 43 +++++++++++++++++++++++++++++++++++++=
+-----
>  include/linux/lsm_hook_defs.h |  1 +
>  include/linux/security.h      |  7 +++++++
>  security/security.c           | 25 +++++++++++++++++++++++++
>  security/selinux/hooks.c      | 31 +++++++++++++++++++++++++++++++
>  5 files changed, 102 insertions(+), 5 deletions(-)

While working through a patchwork queue I ran into this patchset
again, which caused me to double check Linus' tree and linux-next for
the patches.  Somewhat surprisingly, I didn't see them.  I'm guessing
this was a misunderstanding as last I saw Christian had merged them
into a topic branch for v7.4, I argued that was premature as I hadn't
ACK'd the LSM bits (Stephen had ACK'd the SELinux bits), and there was
no real resolution in the thread.  Since I didn't hear otherwise from
Christian, I assumed he was still planning to send the patch for v7.4,
but apparently that wasn't the case.

Regardless, not wanting to lose these patches I pulled the first two
patches from Christian's topic branch (the procfs refactor and the LSM
hook addition) complete with his sign-off, forward ported them to
v7.4-rc1, merged the SELinux patch on top of those into a new topic
branch for v7.5, and did some basic smoke tests tonight (everything
looked okay to me).  The three patches are in the
lsm/topic-7.5-03-lsm_foll_force branch and unless I hear an objection
from someone, I'll plan to send these up to Linus during the next
merge window.

https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git/log/?h=3Dto=
pic-7.5-03-lsm_foll_force

--=20
paul-moore.com
