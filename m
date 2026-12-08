Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725068;
	b=wCIkNM0bpZgg+wGnFrSJ7sk3tVoXoP7RNnxh3x/5CEwcAU+ANbdZPxZORt10SaFBePdV
	 TWi56D+f7e3oBXm0MK+thVR9LZCZ3ddgz8WtVyKmOfNvMp0CDaU1SosaOn/WSS2OesmnR
	 PQDnDXF82IFiVGYXpW7G+eA2s7HtqEASLYjscpirG6vfMeYrAhaYhxGXqtgOBmP3VIzRW
	 5pCwiJkNCrVvcbE4vI26iwWsvV3e/oNF4K5To9s2J7UWihvHMMZlxvqTt40xXgQvZInnZ
	 AuOZcwwFHh6Gx8qgyXUM+A6kybtj3jlTCAMU8Nu3zG6VEbby6PAu9DQ4/svfvVKo5wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725068;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=UNVZcCB4NnQnCa03LtcKog5MeP88fWpknLldhVFA/Ik=;
	b=xvr6D5qfb2xo+XYfW/8BmDbrKD59CfUumOdqb40xi54+OHaWVIrUOLP1sk/8gL/J9QGb
	 rnMi8T3XFnxfVILqTnwaH4UYFOviwPygWh9Q9cJYtnvPvTr9/t0INCIR/MExW/Xs7pDMW
	 MXk6rcT0VDmLQ0gxvhMU9+KihShAi6SoI8grUBMk995gZSCPY+NKi5MtnxDjD0Qr5WTAI
	 RzJF9FZolBm6RstxT6Njah6kU3A1chrmSNnfgra0i7FOL+gzVi7xRH5YuzxI+6qxSb3vg
	 qmlSdLSTUI/5AN+6MwE15lMKW6ymKecT77zVxWHvyNA8DS7d9CzBJvzw+dG4IkdERzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Rgy+YefQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RjlhDvDn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A7E606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 10:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Rgy+YefQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RjlhDvDn
Date: Tue, 8 Dec 2026 11:17:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796725065;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UNVZcCB4NnQnCa03LtcKog5MeP88fWpknLldhVFA/Ik=;
	b=Rgy+YefQwpfDsdjnYaqXNuyF0Bv2pCVnQLcfmUqhu7AzV0lyoL2DiH4V37pC//bUvF9AiD
	Y4HdcQNLWbOyFymmWNaVoIiE7Eicim5zf20Xop2WJiLfX9omTQ2CA0iN1HLINVZorDXqIv
	JwiROOiUd3G00jU4OH60hvWBG1abh6JLyUt3tfi2fPzE3EC0CBFo6Kkjxq+kg8m0t+9+c1
	IuMegR5Id8UVB/eOKv507TmQeLvC+LD7H+LWPmtJq7ZQdaAlN/hwOt3Yz9qLl0hjfsmYWy
	rxiJCV58E1wrjGzljw3zDOezwvlfdQ/o1mh/NyhI+HOxQUhfj9gMYOGfFoeDYg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796725065;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UNVZcCB4NnQnCa03LtcKog5MeP88fWpknLldhVFA/Ik=;
	b=RjlhDvDnMrVkemw6b3Ks7SiiF7V7+8tw4BV9T4bydGYEmZ08UpyuXS2WGvyrdO3VnjL6YI
	3YxEB2zBzDIjR9CA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: =?utf-8?B?6JGj6L6J?= <donghui@xiaomi.com>
Cc: Matthew Wilcox <willy@infradead.org>,
	"linux-rt-devel@lists.linux.dev" <linux-rt-devel@lists.linux.dev>,
	"linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?utf-8?B?55Sw5a2d5paM?= <tianxiaobin@xiaomi.com>,
	=?utf-8?B?5p2O6bmP56iL?= <xiaoyaoli@xiaomi.com>,
	=?utf-8?B?5a6B5bem5paM?= <ningzuobin@xiaomi.com>,
	=?utf-8?B?5a6B5Y2a?= <ningbo1@xiaomi.com>
Subject: Re: [RFC] PREEMPT_RT: livelock between lockless page cache lookup
 and the folio freeze->removal window
Message-ID: <20261208101743.Wu0lGvK9@linutronix.de>
References: <5e2579d3df16445ca38456ee5093cd12@xiaomi.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <5e2579d3df16445ca38456ee5093cd12@xiaomi.com>

On 2026-12-07 12:00:29 [+0000], =E8=91=A3=E8=BE=89 wrote:
> Hello,
Hi,

that patch has broken formatting. It can't be applied or tested as-is.
So the bots can't test it.

> From: Hui Dong <donghui@xiaomi.com>
> Subject: [RFC PATCH v2] mm/filemap: wait for the xarray lock instead of
>  spinning on a frozen folio on PREEMPT_RT
>=20
=E2=80=A6
> Reclaim and migration freeze a folio's refcount while it is still in
> i_pages, under the xarray lock, until it is deleted or replaced.  Without
> PREEMPT_RT that window runs with interrupts disabled, so the lockless
> lookups that fail folio_try_get() on the frozen folio retry only a few
> times.

I *think* I asked about this and the answer back then was that it can't
happen and those are not retried endlessly. However I can't find it
anymore and I wanted to documented this behaviour.
So I am not sure if this changed or there was a misunderstanding.

=E2=80=A6
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1820,6 +1820,51 @@ EXPORT_SYMBOL(page_cache_prev_miss);
>   * folio_put().
>   */
>=20
> +/*
> + * PREEMPT_RT: whoever freezes a page cache folio (step A above) holds t=
he
> + * xarray lock until the folio is deleted or replaced and unfrozen.  Wit=
hout
> + * PREEMPT_RT that lock disables interrupts, so the lookup loops below t=
hat
> + * retry on a frozen folio end quickly.  With PREEMPT_RT the holder can =
be
> + * preempted by the very task that then retries here, and a retry loop t=
hat
> + * never sleeps is invisible to priority inheritance: the holder may nev=
er
> + * run again.
> + *
> + * So on PREEMPT_RT, when folio_try_get() fails, sync with the xarray lo=
ck
> + * before retrying: the reader sleeps, priority inheritance boosts the
> + * holder, and once the lock is acquired the retry sees the final state =
of
> + * the slot.  The sync is rare, so the loops tell lockdep about it up fr=
ont
> + * with filemap_might_sync_xa_lock().
> + */
> +static inline void filemap_might_sync_xa_lock(struct xa_state *xas)
> +{
> +if (IS_ENABLED(CONFIG_PROVE_LOCKING) && IS_ENABLED(CONFIG_PREEMPT_RT) &&
> +    preemptible())
> +might_lock(&xas->xa->xa_lock);

Please do this unconditionally. might_lock() is lockdep and this helps to
detect a deadlock on non-PREEMPT_RT builds. The code flow does not
change here.
I would also rename it from _sync_ to _lock_.

> +}
> +
> +/*
> + * Called with the RCU read lock held and without a reference on the ent=
ry
> + * @xas points to; returns the same way.  The RCU read lock is dropped w=
hile
> + * waiting, so @xas is reset: the node it caches may be freed meanwhile.=
  The
> + * caller's own state stays valid: RCU only protects the walk, and folios
> + * collected so far hold their own references.
> + */
> +static noinline void __filemap_sync_xa_lock(struct xa_state *xas)
> +{
> +xas_reset(xas);
> +rcu_read_unlock();
> +xas_lock_irq(xas);
> +xas_unlock_irq(xas);
> +rcu_read_lock();

Please reduce this to lock+unlock and limit it to
IS_ENABLED(CONFIG_PREEMPT_RT) only.
There is no need for the reset and also to clocse the RCU section. You
want the boost and this happens from tickling the lock.

> +}
> +
> +/* See above.  Callers that cannot sleep keep retrying, as they did befo=
re. */
> +static inline void filemap_sync_xa_lock(struct xa_state *xas)
> +{
> +if (IS_ENABLED(CONFIG_PREEMPT_RT) && preemptible())
> +__filemap_sync_xa_lock(xas);

This should get away if the above is followed.
We have a similar pattern in seqcount for instance. We check there for
preemptible() but only because the code is also for mutex_t and there
the same synchronisation is required as with PREEMPT_RT for spinlock_t.
This here however is limited to spinlock_t and therefore to missing sync
on PREEMPT_RT only. And here it can't be invoked at all in
!preemptible() context.

> +}
> +
>  /*
>   * filemap_get_entry - Get a page cache entry.
>   * @mapping: the address_space to search
> @@ -1838,6 +1883,7 @@ void *filemap_get_entry(struct address_space *mappi=
ng, pgoff_t index)
>  struct folio *folio;
>=20
>  rcu_read_lock();
> +filemap_might_sync_xa_lock(&xas);

I would put this before RCU statement.

>  repeat:
>  xas_reset(&xas);
>  folio =3D xas_load(&xas);
=E2=80=A6

Sebastian
