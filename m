Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631855;
	b=2PLLt2ROaSibWllVpxvLbBrzUMukhJwts/p+BHbS6Jj6XrDG70ozHto/75igD6RJj/0c
	 TWRuj4kFC5N3haUpZHcerW/zpbzTqbZciL+w4Ltv3GuaNoi2xQ1iZKCbSEl09nJEeT+9u
	 Y03yD6KTrLZCol+1qrz9uyMvIknUujA+26q4tuCs+97TWikjEia4pj6ns6V0MJou3mXF8
	 O4kHMH+ePy9iw20wzv6a3MCX6jGH8Ol50hhr1vEJPGFVpuYzKPU1cny1bhDk5Idk7RisK
	 qjoSKTgP2184TbYHnn8o/+Sy/QYe/PX23hMrNczw7ZKGzvhSKMG7c4/uHJyTTi4EZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=q49cmKOIDK9fkAn11+5m+dRKLQuHuc/rniLsYu3EfQQ=;
	b=TreqsbYwWZR3DpXtgfqzHJ8bMDhlrZAGaeNfklNQgskJENgrZBWsfcbAUhAtex7Di7ne
	 AXhMe4+zmNrNZkZpP+ovdb2V8sTBxw0E9xSMBYp9PLe/VQuFBV07XAs9z2p9JLcaZtbKz
	 mX59yeogbPBPBBzWZowjG5t2Z5REVJ15fcDtFQUDg4MNT7Hks+rXlSJFGrfWJafQ0XNYV
	 leRPtCjaPWNgKPHOzs2wH/H/RNg4TN5yyeESR5TKWOS125lfZc9VSLDbW0OyMOrXlYBOL
	 W1VTWnd6dyGWSnmGY9o/c1mkWGilYcPYyakcvP2ysiGdUbbVF9FKChhA//C6cgcxWlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmo3M85o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E05606A332;
	Fri, 18 Dec 2026 22:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmo3M85o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62E871F000DA;
	Fri, 18 Dec 2026 22:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631855;
	bh=q49cmKOIDK9fkAn11+5m+dRKLQuHuc/rniLsYu3EfQQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=nmo3M85o9NYpP6bbYI7QXRlOuvNfsPOpcmBKJbHiDe+9KY+iI69El/Ctrdig3zkK1
	 0qvdR0czXe5Z+XNh4a4fFF7qPIqpFfKqpsfIrIqFv5Ceou7sHNKK5484OB6V8FbFUC
	 0tIi2YdelIK4tiQiiOxSK+Qxrw5f3QIKPBJ1zqEnkGhzNJKiE55mW7/CxeSfyep0hk
	 NboYiJCH9Tn7uMHl3LnE+AzfIZ6T7Tgr8ShOxWd6tCLAFpUzItMR17P6UmaQmOUvDu
	 PdzYTppCH9kL3Ma9LlKEUnBbWkQKykZaoG49SOUXOG9JmqMu+conJl07q311n42cgY
	 vsMJpElc5SeiQ==
From: Thomas Gleixner <tglx@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Andrei Vagin <avagin@gmail.com>, Anna-Maria
 Behnsen <anna-maria@linutronix.de>, Dmitry Safonov <0x7f454c46@gmail.com>,
 Frederic Weisbecker <frederic@kernel.org>, Vincenzo Frascino
 <vincenzo.frascino@arm.com>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar
 initialization
In-Reply-To: <ayUjHS8ujCkTj1tO@kernel.org>
References: <20261209221145.1259129-1-jarkko@kernel.org>
 <87a4m2esmi.ffs@fw13> <ayUjHS8ujCkTj1tO@kernel.org>
Date: Fri, 18 Dec 2026 23:10:51 +0100
Message-ID: <877bh6dytw.ffs@fw13>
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

On Fri, Dec 18 2026 at 14:12, Jarkko Sakkinen wrote:
> On Fri, Dec 18, 2026 at 12:27:17PM +0100, Thomas Gleixner wrote:
>> timens_set_vvar_page() is only invoked by timens_commit().
>> 
>> timens_commit() is invoked from three places:
>> 
>>    1) clone() -> copy_namespaces() -> timens_on_fork()
>> 
>>       If and only if the new task is not sharing the VM of the process
>>       which creates it. The new task is not live yet.
>> 
>>    2) exec() -> exec_task_namespaces() -> timens_on_fork()
>> 
>>       If the exec()'ing task gets a new name space. That task is single
>>       threaded.
>> 
>>    3) sys_setns() -> commit_nsset()
>> 
>>       If and only if the validity check in sys_setns() succeeded.
>> 
>>          sys_setns() -> validate_ns() -> ns->install()
>> 
>>       timens_install()
>>          if (!current_is_single_threaded())
>>          	return -EUSERS;
>> 
>> So where exactly is the concurrency to protect against?
>
> I'll try to explain this better, while not claiming it is correct
> conclusion.
>
> I.e., two threads calling setns() on the same timens via
> /proc/<pid>/ns/time_for_children. Both pass current_is_single_threaded(),
> and one sees frozen_offsets before the other has finished initializing
> the vvar_page.

I see what you mean. That code is confusing as hell...

Can you please elaborate in the change log what's the actual concurrency
problem there?

Thanks,

        tglx
