Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852440;
	b=XLyBlTwI9EGP9QWZoBsj9CI4lmJzjscW4RESBl9jsfL77eoU4lVD2FDJWAVzsx/JQV9t
	 8FZfNLVAPgcFA3wh+54J0p4Quk8/WiKdlQqSlMK4lFxj99wvT6opdSAzvo1axphji8+2/
	 fCT2wfAxK1Te7hBz8Q8pSOlFIZIxLlviFEynY5Cwe2k9daujDozpJhHbK/ZB/4nLzxV19
	 Xuv6MjuNun4CUGO72zapxjS5x8ogn+0jRPYaW6RACd8s8HB6eoe5wqL25IryF6nHvmQnX
	 TAddLcwv1WGPwhUVbLr/GmuEIVmOKZb+c3kFUjOjyS/hy4CyVRsfveprwhnwd5FDEFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852440;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xHUCOp4s87QwQB2aHqEIXGqiMwHpcZaqqHI/eiYOcqQ=;
	b=iZRDuvKtfxDKi60ynOcbp0PjRQJMJu/Dxq6PCPISevf8nXTET/5myzZooyJUBxMBCWqq
	 98nhC6mzz1XywtoLtohQaP0xXlHlP610K1o86v9hfYEkDqz/FFYXfzrvPrUQBTw9SekjF
	 QkqXmk/cdvScNOz4+Nb1FzC8JjixxKivxM/pjoQFi6tcQCk31nTMv1mfDbYouLDx6Kycm
	 I3Zmo6PoraZkztQgNNEzGV1cqepEbsFrptmkt9H67ydW2qUzH11I2Lh47N77aFDt0+8DH
	 O0ynzdyMkwZwR3pTwzC9b5NetuBbwKrXkQFX700HRYy3bbyglNQDDvMyWmDV+fJ4sZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wo6OnHPt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137A0606A31A;
	Mon, 21 Dec 2026 11:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wo6OnHPt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67FC1F000D9;
	Mon, 21 Dec 2026 11:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797852439;
	bh=xHUCOp4s87QwQB2aHqEIXGqiMwHpcZaqqHI/eiYOcqQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wo6OnHPti/fp0iTvLEfWPvln2ruLmkO+XQFaaPjYjHuArUDsdT4gGTX6p35GVF5H4
	 PrE8DU6wKga+WAjVU7b492OYZ8QIL2Um8ezrE7UvmQtb32Rr3PGGiyPAk2y31SC6zM
	 c2XMJfzIPj+AQoemIiXin3+Fr5+/hO5aNPuRE3kCUxOc3A4dXPkVyuznfpo0sep4Ni
	 7slJCWLJWz1DE3I+0DB6sYX7q3MEiAws/z05omW0AxT2W87yN37q6H5Ys9ngJmVumD
	 5LMYvPE0u2xbJUlnadGZpZCnKtHmnQAgSPTWeHsGjdlHzlFr9i56XyvqDZjlrZC35Q
	 PkUYMtaHPT7ag==
Date: Mon, 21 Dec 2026 12:27:15 +0100
From: Christian Brauner <brauner@kernel.org>
To: Eric Chanudet <echanude@redhat.com>
Cc: linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, "Paul E. McKenney" <paulmck@kernel.org>, 
	NeilBrown <neil@brown.name>, Alexander Larsson <alexl@redhat.com>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, lkmm@lists.linux.dev
Subject: Re: [PATCH 4/9] fs: unmount without a grace period when nothing else
 holds the mounts
Message-ID: <20261221-keller-zulauf-ausbaden-3969c31b3e86@brauner>
References: <20261012-work-mount-gp_on_demand-proposal-v1-0-43f60221a7d0@kernel.org>
 <20261012-work-mount-gp_on_demand-proposal-v1-4-43f60221a7d0@kernel.org>
 <aup-0JQkE0sYoCpd@echanude.csb>
 <20261221-gesorgt-autoverkehr-parkdeck-8914dbff3030@brauner>
 <20261221-bestseller-zinspolitik-dankbar-370bf245343f@brauner>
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
In-Reply-To: <20261221-bestseller-zinspolitik-dankbar-370bf245343f@brauner>

On Mon, Dec 21, 2026 at 10:35:56AM +0100, Christian Brauner wrote:
> On Mon, Dec 21, 2026 at 09:41:59AM +0100, Christian Brauner wrote:
> > On Tue, Nov 03, 2026 at 07:51:04PM -0500, Eric Chanudet wrote:
> > > I think the RCU grace period can be skipped here?
> >
> > So this whole umount codepath now has a formal model attached to it.
> > So I need to extend the model to include this and then prove it.
> > I see whether this holds up. Thanks!
> 
> Ok, it doesn't. The model already proves that.
> 
> > > Path walkers will reach mounts using the mount hashtable under RCU. A
> > > clone that hasn't been move_mount into a real namespace has not been
> > > through make_visible(), so it wasn't added to the hashtable. There is no
> > > path walker that can hold a ref to it. All refs beyond the alloc ref are
> > > from holders like bprm->file, which will release via normal ref
> > > counting.
> 
> But in general: The grace period isn't just for rcu lookup. That's (1)
> in the commit message: mntput_no_expire() decrements the count without
> mount_lock as long as it sees a non-NULL ->mnt_ns under rcu_read_lock().
> 
> The mounts of a detached mount tree have their anonymous mount namespace
> in ->mnt_ns until umount_tree() sets it to NULL. So the "normal ref
> counting" of those holders is exactly the lockless fastpath that needs
> the grace period.

I think the model allows for a nice optimization for _synchronous_
unmounts too though. I need to run some experiments first though. Could
take a bit.
