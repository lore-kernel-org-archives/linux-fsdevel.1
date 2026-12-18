Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595938;
	b=AH9Y4sAAsKrr/g/QaoyD6faum2iBAp/DTDtzgazGnVHOygZ+b5Q79DpjvwiDQWSeH5ZH
	 59uxlmpXLWQnSfm3FgpoP22TyZeiMxIW3rYmVVFqP9b9/3qZpsRWJanV5WIxbGyOcqHmP
	 yKVO7V5Idz9WuDuqdBIePPLJ3gQBkSHDzpQErhsT3QqAcpgxxJLCnpRs/avyNlzmB8qvw
	 ZH5BmebMlxwfylbJ3PoXD/N+3CH78E7J15J9RAFacnzAYvn9oBGaTMCL2da+gUC8eAetI
	 XbkUMb/3c+NUUd9NqAw25AQl7JkaqiwoONwl74xjd5Ve8ppDBpRrpg7tsWDUf2eXNYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595938;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9NudIEZL8p60/oyduAgJ4bzMJBzySK89WReXrK+9iwc=;
	b=0I0QpXeKzMYNYvsWPegUSlu2oVBcjRVNT7fNQF2GVC0LH8Ag4RU7JQg9dGbksUaVkfHi
	 45jpRfDvFXmtNqYlcB2wThO3eGyaT5Xi4OjtXCfFlnwmJHsPIUNzsXpVRPj/Fa/C4+hgP
	 LiJCxSIle9DA3C+QUHADmuQuAcfNsLC+76h3PetsJ7aJIjjpYiMCNiyy7B0Qsc+sqx3Hs
	 u4Xil/JjrXQ4iZ03H3yHTGThmlnqAH6ZDkf2papTgWY1WvbhVMtDV9YQ1w1mYVFDkUfS5
	 /686vn5l0mWdSKJV5LTIh9gQm+5gGd2awJzHL/QenYwVzD5VyRb3BMKWLy2srkAPi1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1pacDiV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F3561606A32D;
	Fri, 18 Dec 2026 12:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1pacDiV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 505A31F000DA;
	Fri, 18 Dec 2026 12:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595937;
	bh=9NudIEZL8p60/oyduAgJ4bzMJBzySK89WReXrK+9iwc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I1pacDiVHqy9N68vo4lXUSlgmnBnx8H2JcWlaa4NMwmcr1DeyS1jZVCO4twvLXMwP
	 XOFktJwE8HIAIqsGeKXqAR/W9nscVHOIvWYLqmbRTy0y207BmV3Uiqk84AiQzhN/cg
	 6shhtmgAIceB8mhRrp/OTA1aOCcuSgfl/iwbY/FRqALZWyJ1WO/gpRQ1wgyXbcm0kF
	 yL6mfUVcqzVMOwPh47MkEaJLP/ChIuzW+aBK8UxAvsdBG1RDZWExfjq6ckf9LzNtVj
	 zajpNbn2funMj4EE1CveW6ZQpC3epG6jJXmR6e6coY4STnzWd2JD30TiV6Fkqunj7H
	 dRg/8fQhaQzlg==
Date: Fri, 18 Dec 2026 14:12:13 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, Andrei Vagin <avagin@gmail.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar
 initialization
Message-ID: <ayUjHS8ujCkTj1tO@kernel.org>
References: <20261209221145.1259129-1-jarkko@kernel.org>
 <87a4m2esmi.ffs@fw13>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87a4m2esmi.ffs@fw13>

On Fri, Dec 18, 2026 at 12:27:17PM +0100, Thomas Gleixner wrote:
> On Thu, Dec 10 2026 at 00:11, Jarkko Sakkinen wrote:
> 
> > Concurrent time threads can see frozen_offsets before vvar_page is
> > published. Synchronize the froze_offset update with smp_load_acquire()
> > and smp_store_release().
> 
> timens_set_vvar_page() is only invoked by timens_commit().
> 
> timens_commit() is invoked from three places:
> 
>    1) clone() -> copy_namespaces() -> timens_on_fork()
> 
>       If and only if the new task is not sharing the VM of the process
>       which creates it. The new task is not live yet.
> 
>    2) exec() -> exec_task_namespaces() -> timens_on_fork()
> 
>       If the exec()'ing task gets a new name space. That task is single
>       threaded.
> 
>    3) sys_setns() -> commit_nsset()
> 
>       If and only if the validity check in sys_setns() succeeded.
> 
>          sys_setns() -> validate_ns() -> ns->install()
> 
>       timens_install()
>          if (!current_is_single_threaded())
>          	return -EUSERS;
> 
> So where exactly is the concurrency to protect against?

I'll try to explain this better, while not claiming it is correct
conclusion.

I.e., two threads calling setns() on the same timens via
/proc/<pid>/ns/time_for_children. Both pass current_is_single_threaded(),
and one sees frozen_offsets before the other has finished initializing
the vvar_page.

> 
> Thanks,
> 
>         tglx

Br, Jarkko
