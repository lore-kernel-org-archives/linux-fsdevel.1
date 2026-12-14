Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238317;
	b=moBUl01rlMQp+OKnCzjTJpB9C8PNEjniWiYoF1TbYI3aiLp9M/10t3D6zHP8JE0ctGTj
	 x6qTWKUSPEu4pppG41XNsK5eQwXt3Vajs9bEsGxNEFuef8xk05weD9+eBWJ7ogQzhn2H9
	 7DcmDE4e2Zsk03Xa+BQ0RygfUCCjQX03pbYFWmJt3xMkEayVOeHxwOAOVAGlr/a92ZmlM
	 lzUpfWVRlP7bZs7Ir3BTv37xEG/RlOibC+sd1fLvQcblijjwl7K5ZbBzfLYlgTgfGEG7O
	 4E++jey33rNHWx2nncXD3Y3k9j5TujQdWA0ITc7Hxd34s5SZfl3iufwsnMiVHfmvzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238317;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2+UUhMV/Ru6tPbSOIcgf4rR94m4fQWxivTsyzpY0aX0=;
	b=cItKyJuFbUP8KZ86ruvzegE2o9Gokd3mKIxt8EZn8m+Rxc9W4oDtjRMA+0WlMjsPGOXN
	 GQBAi0NFyRiWeeBGkRz2vKeXy36a7PwWzlvHWuNwetvRCSsgvcHVYUBizOWyxyaGHUG5J
	 e9SJMYGMT8IyHSHqx0r9eaVlsY+6LbxVyjt1UGXu2n5pD4bX8lh887RRz6P4HbjuHvtkm
	 r186tP7/JDoYbfNq5Mbw1kzyq3ocruzPQNf34OtUIwhq0qRLe5tjIQyhFzj6o3Gy+P1Ns
	 GiXR1GpfR7Q6oqmUNYjwdp/EzHQqCJlYr2mNQ5DTwKytGa2Ml/NRIm9970kSCPPQp+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrCV3r4Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF14606A31D;
	Mon, 14 Dec 2026 08:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrCV3r4Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466881F00936;
	Mon, 14 Dec 2026 08:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238317;
	bh=2+UUhMV/Ru6tPbSOIcgf4rR94m4fQWxivTsyzpY0aX0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VrCV3r4QD5dwTo2NHPz71s+SMHSW8EjCmDTd4tcRKgGdYAtz43hnmTjDmS4uTN4hX
	 BsN+wM4GfAcnW+CUNfI7Sj3CXujZZD1oGOTfNrZyOJpU5kSHCShJe898MBKnL5c/0M
	 /79eU96hp+Bbs8fIprziL64tYArkOUdNhnbQJkgYE0R86l7XUPvABREMq3mLZ+/9Xf
	 X/f3d6wD4cK10pJU2CnOPXtG5KLrmD09TLWGDjPgPPZwm2ZMSq89bg5H5Cu5Wp9hCW
	 BeGW9+1HLqLqnWK9JvF20X66MLJhiixOXd/vMtIwKb2iVghr/KV0CNArl830rMyJ77
	 26JcNjkx89QWQ==
Date: Mon, 14 Dec 2026 09:51:52 +0100
From: Christian Brauner <brauner@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: David Carlier <devnexen@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Josh Triplett <josh@joshtriplett.org>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] pidfd: add PIDFD_GETFD_NO_SELF to pidfd_getfd()
Message-ID: <20261214-walzwerk-volldampf-reiben-80f9326a9bd3@brauner>
References: <20261129212732.805592-1-devnexen@gmail.com>
 <20261129212732.805592-2-devnexen@gmail.com>
 <ax1lx9ZxCvE1bRCo@redhat.com>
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
In-Reply-To: <ax1lx9ZxCvE1bRCo@redhat.com>

On Sat, Dec 12, 2026 at 04:18:31PM +0100, Oleg Nesterov wrote:
> On 11/29, David Carlier wrote:
> >
> > +static bool pidfd_shares_files(struct task_struct *task)
> > +{
> > +	bool same;
> > +
> > +	task_lock(task);
> > +	same = task->files == current->files;
> > +	task_unlock(task);
> > +	return same;
> > +}
> 
> Do we really need task_lock() ? I guess
> 
> 	return data_race(task->files) == current->files;
> 
> can work just fine.

Sorry Oleg, I should have included this in my applied message from a few
days ago:

    [brauner: rename to PIDFD_GETFD_NO_SHARED_FILES and drop task_lock()]

I dropped that when I applied because we don't need it at all here.
