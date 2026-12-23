Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797996881;
	b=QCznz/IYA1yRVJtsTP0nHXkSwiBaCtijXPz9JyEZtdPnNBiZPYywCwTaAyFtwHpeocKh
	 NcJ8OGQOs4Ih2B2t1gDZceJssVtU7qrzXwGcQSlJPuJXDJXL5G05FxJ3LO6bi1qm9AE4j
	 LF7rzA+xZOO8+lIFK1G3mQdv/CRkUzikYAF71nGRSahYE5WSbJwlmz4C8Cj3WHd9Z2/yP
	 Yk3lEPPyh30MCad/5dTDDLNT7NFh7vqBKmvNj8BM2tUTxHnId8fGlqxG9GWS3SlPgEXzB
	 g4TYyGe6aafzBPStCA8r2kMsM9WeZbwDjL+UBezIlsXnFrVNCRBcCow2hEaur+IA2/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
	b=VifA858TEmfmS/AprOb60HptSqr0mFEDskMXipGkrM3ZptcREgeFub3rckL/+if9C6th
	 acdwMLkVXF3v7RcJ1gTckqCtXwRl054ES8gBMeq7XgRLfYXli8O8NKbyc0C5WjXzn1vkj
	 S+n6rg3lyC8/wzG1y05yFLTgyDx6gLnDzUdT9EF6s4/vb+euiFhDFs9h5X9udRtTXkBzW
	 9irSrcDQfGpjQbaE35YyJfFhNZV1PHysvJV47RROPaKWnGGQLbmObLSGZN0VILzSzonaX
	 jXv64LhdwkPqhbPwQfgW83imZfrhzoaB9HZ3aUeglM9psbYPhYyOGKz6po69p3J4y5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4YneuyN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F420606A339
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 03:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F420606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4YneuyN
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so1241404a12.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 19:34:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797996881; cv=none;
        d=google.com; s=arc-20260327;
        b=iTt3GxrsMrr4jSjAkAJV1mde0AHLMh6Ve++Xnq9HZQClheuDHs3JaNUVqN29CdphzR
         3xiCs3k/pWWrZlFoXVi/c5MrmMA7VME9wHd5zWdKB9SQdDfl+nZxbi3N5EOZlx2pO7pg
         cF++30TQMarbndqZnzXfdgbkELQQsTyd0QbA/8xYEJV/fBSQBApfBKasfS+eZo2i0amP
         glkM8OFhfWSkOFo9/ZnDQow4Z+fO9rANQiRvNqEAS/mJYOfxp4Jkwrb8EsBez95l8XVR
         HJ4e0QY2FgbSd/xmmoAcSGKCYWXJQ8ZTvyfrpjEQwOA5thKMyFV/UTzVj5PndVlbKO/o
         +poA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        fh=NMQ+shHY3HomPsRbiLCc59u6bJeGuboID9FZvNqLEIU=;
        b=P9F/B2qXkaBcjJJci9+iixohGXLd4PMpJyCfnjnGmv+wYq3G5JnrffIgZu78SXhjdn
         63dKixGvxYTdCYV5JLy1GaFqkE0YS8fdF8JU5N5uikMNVlJaPSNcEkoiupgqOY3Cy/1t
         8ze7uz6w2EZwEppgLofuK49ZWFu/kSXwHxQGaO6dRGxDhplIhb92c1yRKPe1REl+6aBO
         RmbcK/X2nqWP4NccOc1UYGPJ5n8hSYZo+bXE8W3bD+CudIhmK6P/XH5/QRGXfDG7F6ut
         5TLQoA9B0WuWsfYzS7/tw2hnnNpRlVrSJq2ENAyN0xR9aTznltL6WWITqAKL/X545EoN
         juvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996881; x=1798601681; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        b=L4YneuyND9xY2ZwMIXjrgfkkdOOsi4vvtT09AR6LuN4W3qXGs4zT8fKAzz5U9tfW2m
         bmctxy+Y+jUjAVClqsTvrbBZSgySv1wVxvefuIrDL/KJAWhV1CewGxG7CndDcAWOQnoh
         SstyqhqnXoS4RUkkhIFDeEIQopukqMGk6nkazs4QjU4YtTPv8X4i+RxPmFoerOZJCf48
         EEhYgQFt0tCFb0v7BSVS46wWBELwR8LEU1V9BSjwYV4Ygq5KR5jAshOeELQAeSjlJQt+
         DXGnVn4fYlzlfRaKP93tDvz2UtL2dxsTccHzBstQTzOVUfcR4Stk3GFJIURZ4gtO/fUZ
         0QGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996881; x=1798601681;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        b=0856q3+4uo+jEgFbLuR3frz+O/iyWyEs1EcPQ9L742xaHcgwtq74wEIC6auwrpWRS7
         S73Y7WkYqY0NLyA5dKuWS8k0c6vVR9197GLibEt5nrD9OgTlw9x406r2USdBUOFc1E8y
         xySi+QphDUy284rCpZCM1nvZ7bbinG/5zNxnnmvOlQF/mFKXG55aiurMPEOMcqYxfkqa
         aKyZU+zXQUXwT72iMCKIIiG+imEEP86unDibaawJP6i7n/BtBLZsvo+pick1p0YlnHHl
         B7vMuWqtRC/Y0EMZ4CgAqB9LZrAoq999Rx2d3GkjEDq75BHRQnZThmmtrNb6JXz9gVRh
         rRAg==
X-Forwarded-Encrypted: i=1; AL+hErGGGxhJKotrp2ql2VHEGpYnL1YzjJzjelQvPGMykIylhQDarI8IYCfBDXJUHkrlfNTZb2peDDOgKQMFrwpl@vger.kernel.org
X-Gm-Message-State: AB4q+uGHA783MbbuGSEZoPwvtqPO9zbboOH13EBtR2UAnEdbgQ49OAqg
	WEUScVl1iVEghnFU34Et6tlUZh1hFr2o0pU4JOG0KZo7GzHGmtlPjNaHCT0GpHlK2Rv2u5+ZuCU
	sO1t3kjjiDO8EkCND3u3YP/oyAt4pF1M=
X-Gm-Gg: AZFdTZeC7mhIdGanMpD/8/1vf29zNsnbLMFe2R/Vl384xvkGVoiDmqWG0K1C320eNtH
	ioJBKDMMli9r9uOKRoT/gDZfXjC6zHje4dZvFI4mVmgxWb+qBsC8emuFYlti0XAigEBPegOvWbo
	uy1ylZM8jwpRgQ6ef5h1YnyWGJqW+TIjc80qN+tw/oLehE04QF9HPsxAxIv3lDchEhHACLREejH
	WRHUcuENmgf7iCS8SbUmrHzVfkbMHggWAxcu0TvOXq5IMwAgMyatJqZC2GGFRFMkD2lgFv07Zvm
	MERj580w5HSby0fE0yc10QBXVXMUmqbE/sZzL5QL6c55WXd7zRa3Bo/TVvCw8Ffg+b/GILHFQwV
	rtDNeo4N/D0ARrnLB8ELz7MJvmbd0PwP60m+SCfInEdOfR3Jge+XBB3GoVHb45jeG3v9xihyCBI
	MqdK9rR3D6fusVCh2WmHUBCGsb9BgA5p/QHj/4vnWIfcZAlBaq9qqDYCiQQTDn
X-Received: by 2002:a05:6a20:3c8d:b0:42a:1a1e:7ca0 with SMTP id
 adf61e73a8af0-430de8e4591mr3831480637.74.1797996880581; Tue, 22 Dec 2026
 19:34:40 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222145312.54636-1-soovwv@gmail.com> <20261223102019.SUy93zSk-lkp@intel.com>
In-Reply-To: <20261223102019.SUy93zSk-lkp@intel.com>
From: soovwv <soovwv@gmail.com>
Date: Wed, 23 Dec 2026 12:34:31 +0900
X-Gm-Features: Aa3M54pFOE28nImt-aAro0VzLlTNEPKprsme7ru9jLWkx9rOkOI7xDccMvEyeLY
Message-ID: <CAHt6fQOM3Cawq5eVL1wNdO-OQ3M4oc4a-HMW1HySQdD=URvTTg@mail.gmail.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
To: kernel test robot <lkp@intel.com>
Cc: Christian Brauner <brauner@kernel.org>, oe-kbuild-all@lists.linux.dev, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Wed, Dec 23, 2026, kernel test robot wrote:
> kernel/nsproxy.c:413:14: error: implicit declaration of function
> 'pid_in_current_pidns'

This is a base mismatch rather than a problem in the patch. The robot
applied it on top of its linux-review branch for the pidfd_getfd() patch
from November. In that tree pid_in_current_pidns() is still a static
inline in fs/pidfs.c.

The patch is against mainline at c912c0c963de. Commit 4348bb983c0c
("pid: move pid_in_current_pidns() into kernel/pid.c") is in that tree,
so the helper is declared in include/linux/pid.h. With the patch applied
there, kernel/nsproxy.o builds with nios2 allmodconfig, W=1 and gcc
11.5.0.

4348bb983c0c is not in v7.4, so a stable backport needs it or an
equivalent first.

I did not add a base-commit line, sorry for the noise.

Thanks,
soovwv
