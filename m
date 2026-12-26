Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252793;
	b=RPQiEbinclmfLOz0ts//4IGVm75tS2x6EBgMQgR4bx0+5owMr0uDi5qaeEahfpSrx/0y
	 YBkpvW2jR+i9wAJ1ykSkokEkrrbwA0RmCWYvgszQzqdmAMQUFB4y/MhRdNSdmv2vBnsqd
	 DWiDHLQRv68FavjIxvzAmqbEUy/yQJE5e1CKlDyMvkOJz3oC1epXyXN81sRTRt3mgKt7g
	 AVibvDzDwW7sR2XDlhfpQQYAKOsGwOhsDwRhtJNQ83Z57In/kVDPKCvXsfgUtteZBKBhB
	 h0ea2mKaanPX4pHWDN9IwG8EAEmmAGazPjDZA5lOuNukOpPDkvbRGf76K1WFt21kS9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252793;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=ml1HKjKi3bhSvqdWjS1JDMojxBIg0s6ylfSNKacqZdM=;
	b=I0BnrUKaqT/+4lFeCznc0kQ7JFh5p+GC30G0YtFFXpnrKg4fD5YBS//qxiftInvrkMZ3
	 zpBt6HT2gWVT5QjJLq3KZktXyHU3WEa2rvhxryUUJAggfV/iEUJn3r503qtifIz4Jr08A
	 0jy6kUwIVxib7TcNsQ2vfV7gwCq/ImawV1MHvM8EtbS3xIxAPXQmBJbptUDFFSvZnKb17
	 XBj9K+RYIZPYgqD7jhzTPLYtxPLHmdQGCt/1EFt6P9o80BR7TTjdshKdyyMUuGoohTnXt
	 aN3xi+Yy1U5Ff3DfOscuvtOzS1QNxXJAK0QDMsX6PyMkCFf9jbrFu+QeNMH3R3gg2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rq+bWnJl;
	arc=none smtp.remote-ip=91.218.175.221
Received: from out-221.mta0.migadu.com (out-221.mta0.migadu.com [91.218.175.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53A4606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 02:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rq+bWnJl
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=F7r4z1Mu8lrkZJz/nMhTHHPO9iR+mGhiCkGxNV9KGMQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798252788; v=1; x=1798857588;
 b=Rq+bWnJlQe9EqnVDXD6xtLemJXzgdw0/uaKS+H0VGn4XUOhONcn4hHGvFZVLeG6d6doIeI/k
 gV4CfphuARZiq22GvxjuzfwLPdVW34mR+T+ft7pkKN6BGRhW/71/Vu9MZFh1PUi94tnhI2WvaKN
 r45G24rYuaODs+Bd0yCl7MPk=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6e866aa7f4e79ee5;
	Sat, 26 Dec 2026 02:39:48 +0000
X-Mizu-Trace-ID: 6e866aa7f4e79ee5
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNUBETTLDR65.NY4DXQJ1D7FJ@alps0.migadu.com>
References: <g4gogt7jjpv4s6c6alhpcyk35yqye4y4zeqwilkzpsza2l7vqp@twjrbwubd7wj>
In-Reply-To: <g4gogt7jjpv4s6c6alhpcyk35yqye4y4zeqwilkzpsza2l7vqp@twjrbwubd7wj>
Subject: Re: [PATCH 1/2] rcu/sync: Add rcu_sync_enter_nowait()
Cc: "Frederic Weisbecker" <frederic@kernel.org>, "Neeraj Upadhyay"
 <neeraj.upadhyay@kernel.org>, "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>,
 "Uladzislau Rezki" <urezki@gmail.com>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Lai Jiangshan" <jiangshanlai@gmail.com>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner"
 <brauner@kernel.org>, <rcu@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>
To: "Jan Kara" <jack@suse.cz>, "Qiliang Yuan" <qiliang.yuan@linux.dev>,
 "Paul E. McKenney" <paulmck@kernel.org>
From: <qiang.zhang@linux.dev>
Date: Sat, 26 Dec 2026 02:39:47 +0000




> On Mon 14-12-26 07:40:43, Qiliang Yuan wrote:
> > rcu_sync_enter() forces readers onto their slow path and waits for a
> > grace period with synchronize_rcu(), so that every reader has observed
> > the change by the time it returns. freeze_super() enters the rcu_sync o=
f
> > each of the three sb_writers levels this way, one after another.
> >=20
> > These grace periods are independent, but there is no way to start one
> > without waiting for it, so a caller that needs several rcu_sync
> > structures entered waits for their grace periods back to back.
> >=20
> > Add rcu_sync_enter_nowait(), which makes the same state transition as
> > rcu_sync_enter() but queues the grace period with call_rcu_hurry() and
> > returns. A later rcu_sync_enter() on the same structure waits for that
> > grace period, or returns at once if it has already elapsed. The caller
> > drops the extra reference with rcu_sync_exit().
> >=20
> > Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
>=20
> This needs some review from RCU guys. The idea looks fine to me but I don=
't
> dare to judge all the subtleties :).

From my perspective, it's fine to me:

Reviewed-by:  Zqiang <qiang.zhang@linux.dev>=20

Let's take a look at Paul's suggestion ;-) .

Thanks
Zqiang

>=20
> 								Honza
>=20
> > +/**
> > + * rcu_sync_enter_nowait() - Start forcing readers onto slowpath
> > + * @rsp: Pointer to rcu_sync structure to use for synchronization
> > + *
> > + * Like rcu_sync_enter(), but start the grace period in the background
> > + * instead of waiting for it, so that a later rcu_sync_enter() finds i=
t
> > + * already elapsed or in flight. Pair with rcu_sync_exit().
> > + */
> > +void rcu_sync_enter_nowait(struct rcu_sync *rsp)
> > +{
> > +	spin_lock_irq(&rsp->rss_lock);
> > +	if (rsp->gp_state =3D=3D GP_IDLE) {
> > +		WRITE_ONCE(rsp->gp_state, GP_ENTER);
> > +		WARN_ON_ONCE(rsp->gp_count);
> > +		rcu_sync_call(rsp);
> > +	}
> > +	rsp->gp_count++;
> > +	spin_unlock_irq(&rsp->rss_lock);
> > +}
> > +
> >  /**
> >   * rcu_sync_enter() - Force readers onto slowpath
> >   * @rsp: Pointer to rcu_sync structure to use for synchronization
> >=20
> > --=20
> > 2.43.0
> >=20
> --=20
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
>=20
