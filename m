Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897616;
	b=tDILQXTN9XadLJGitewRumkf1D7D1YNFs9eOr83zk33tj+FlbFGySeNGhegoLstdKCIE
	 /XV+/156dMPL0Bfqcgh7jGD5uArx713giKAXuj2CBFqO0tQn9IV+XpB7i+wll+CL0JzMI
	 jJp7eKvRmuHH5PtJB/6mMOq4CKxq7doqdYF2VUbwChvArsfgWF/LBTOtIeom9wHLvk8as
	 hiZ556RVCyFSBxxvJdzodX4+yKR+5nYJtLoXeNZwKXsDO8ypJBMJDzZ0f5vWUQEg3FHi3
	 tLO+6pKZFiv5PsKo+37+ZVFgxFX62LMEJmhv6SHiypyemk21bYoLQ9uXI5uGM2aWLPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897616;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=Igtyv3aj3YGw3SLliveXNEasElUKCVX1dJB3YwlNriI=;
	b=zgXrZcvg4cxj8XSDwPhs5n1Aq27u6WYwQjyoAJuoVwvB8BLE05Suuz3o6kmUOTeqmUvC
	 5ynalCdk7kjJh5rTTBx3mJuLrzlBPMCqBKwdE9ydASPj+D9HsMzJcEhvTKewXSkWuT8bf
	 tpa5Pi3eJw4n8U53r3qp1RnFcs+Mg2m+E4JdxK728blrEnV+8a1A2bo+2/TKawyeaZKm3
	 BXl0pF3Sf8UnklEWfYMhK89vRZm/o7K7cHb4PSsu6J7DVEfe9LavkYlr/v6h5d05jUWjR
	 T8R+oJxTTjHJVx7hUnfo2yLGe082i2beVJ+Ioturt1tP+OX+4YjynMuwVesLIjrEhiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1mbA0lIn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Xyvh1XuA;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AFC606A68E;
	Thu, 10 Dec 2026 10:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AFC606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1mbA0lIn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Xyvh1XuA
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796897612;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Igtyv3aj3YGw3SLliveXNEasElUKCVX1dJB3YwlNriI=;
	b=1mbA0lInWehyX1Mr7HScSsS9fXilUSKGsmikYoD5auExnbw26qXUg9OHvgIICv9pWfIdLb
	st36onlNdXnRPa9R98mLiUhqq7dN1MQSRT1mJS7lzKLQrlblj6Pajro1xx/AdtKaj5fWoL
	MhCG4FPPWqJIg+6huVWdKqu/MRjSVvIW/b/7ai064JtrAOmXGovqc4O9kb9wFvu4h2P2fm
	1i+QyOM2SRzz3eyCGrFPCu4FzOe8somBCF3RtRdVocNXKNcRVxsLATmI7Wco0PorSL9d+A
	z8Gz8GILU0sIySCzvBT53NQtNgkjz4HDbc6lCkzFOrPHgZuuqS+z+o2PAFbaIw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796897612;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Igtyv3aj3YGw3SLliveXNEasElUKCVX1dJB3YwlNriI=;
	b=Xyvh1XuA3WdQHjUYNdCNmQgBCJuKq5xeO/7KRKL3kZPmDzIlHX3oTkZm3XjnIP/jT8e5CO
	DQsoLfwfnJ0ujtDQ==
To: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Petr Mladek
 <pmladek@suse.com>, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
In-Reply-To: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
Date: Thu, 10 Dec 2026 11:19:31 +0106
Message-ID: <871p7pzbn8.fsf@jogness.linutronix.de>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-09, Chris Down <chris@chrisdown.name> wrote:
> Since commit c83a20662dd0 ("proc: Add nbcon support for
> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> console, but the table in proc.rst was never updated. Let's do so.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/filesystems/proc.rst | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
> index fa7a468e8edf..7286f02369e4 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
>  /dev/console, you may simply look into the file /proc/consoles::
>  
>    > cat /proc/consoles
> -  tty0                 -WU (ECp)       4:7
> -  ttyS0                -W- (Ep)        4:64
> +  ttyS0                -W- (EC N  a)    4:64

What example are you using where CON_PRINTBUFFER (p) is no longer set?

> +  tty0                 -WU (E   p  )    4:1
>  
>  The columns are:
>  
> @@ -1685,6 +1685,7 @@ The columns are:
>  | flags              | * E = it is enabled                                   |
>  |                    | * C = it is preferred console                         |
>  |                    | * B = it is primary boot console                      |
> +|                    | * N = it is an nbcon console                          |
>  |                    | * p = it is used for printk buffer                    |

And this description of p is pretty bad. It should be something like:

   |                    | * p = it is replays printk backlog on registration

But I suppose that should be in another patch?

John Ogness
