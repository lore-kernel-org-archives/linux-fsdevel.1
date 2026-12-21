Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845762;
	b=k4jwp5+0NYk7VsF/WVCs05CjBsQSRLHv5iNcgox1EAceBg3EfdAYYg+TQLL1uz6n2T+f
	 rxYQQKEspTT0Q7gsaJ2hCwGcz+2VmyzV9U1uFcosc8eE9R36eWb4m6anQgUHc+wFiqkxG
	 jjO9ZnnG0jcoSy4Efo1rBX0lAjcI38i9PqYL84AEm5XmiFfVpJ6LfYULztx5J900maINf
	 4OsX+DxaY4WRPSdaURObZtyXFmsumWsPJhpl7a5tCdEa2vTHZQBnj6Ectb3b5izLQU7j2
	 a5kzjnscdf00ALx9UQiBD4wQBLqxWBJH4G0Age+6ALf/ayOoKA1x9d29jnX4W2mm8tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Hxz/pXYf68ao1nl+ZYzyyr1rnhqSBCZz1m6p0ox1kxM=;
	b=WvdHW1Y6KeDlE8qUFD2udW966UqzFOwF4uRkC7h8LyHfac+PcdIU3coz9JhhVMJeV7yz
	 4/BmvmxxKEYV3fvUh24RdxO+4/sIrrJFI05atMcJ2xcelZ7GZyCjfr5DoBNREW6AG5CLw
	 Z9NC7Or/NiKAmWJNgSH8eO1F2RGlIQqPqor6Oe8A7YotVxXA1aMKATe64TsBBSbY4EukJ
	 vH1AGuuWl6CaTj/Y7jBzGBKZrh08iK+xPbZUcnw6ns4FMqvW3lvCj6alAurjQPq/081oo
	 130zHaJyXHkn7oQQY8K/e7R5qmwxo/SIDg7m3/wgMvrxonjdSHDq0+vwjPQl02ddjMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=We8iqSX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D17606A33B;
	Mon, 21 Dec 2026 09:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=We8iqSX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC961F000D9;
	Mon, 21 Dec 2026 09:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845762;
	bh=Hxz/pXYf68ao1nl+ZYzyyr1rnhqSBCZz1m6p0ox1kxM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=We8iqSX6l3CH4UMHZ+WPLvsflRMrU/ukRDqkxIrrAJscxf29QvxVx5U3Fm9gfi53S
	 Vben2cQ6SnIha1oWAUFGlDJO7ljR3fts7jroh9o3vSSXOJ5bU52FueJFuXp3PjrUMg
	 GO+Q2MG7lB9ehyqZdSRmCledSo5tXreKX7hbWhYNbxJCKpIoGhmART+nBox79jm68S
	 +Fs+B5+paoGCl56xKvMObPS/DFzR2lAGTG/FnC5S1UzdSUYmKQ8lYie2YrtKT/TI0Y
	 oSSHE58JqTNTDcMeKz8+slkg7BXiCRtNP+Re+nLoEUeCNOVkYmfS5cQJU5hJMcEH/k
	 3PNetg6w3fc/w==
Date: Mon, 21 Dec 2026 10:35:56 +0100
From: Christian Brauner <brauner@kernel.org>
To: Eric Chanudet <echanude@redhat.com>
Cc: linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, "Paul E. McKenney" <paulmck@kernel.org>, 
	NeilBrown <neil@brown.name>, Alexander Larsson <alexl@redhat.com>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, lkmm@lists.linux.dev
Subject: Re: [PATCH 4/9] fs: unmount without a grace period when nothing else
 holds the mounts
Message-ID: <20261221-bestseller-zinspolitik-dankbar-370bf245343f@brauner>
References: <20261012-work-mount-gp_on_demand-proposal-v1-0-43f60221a7d0@kernel.org>
 <20261012-work-mount-gp_on_demand-proposal-v1-4-43f60221a7d0@kernel.org>
 <aup-0JQkE0sYoCpd@echanude.csb>
 <20261221-gesorgt-autoverkehr-parkdeck-8914dbff3030@brauner>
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
In-Reply-To: <20261221-gesorgt-autoverkehr-parkdeck-8914dbff3030@brauner>

On Mon, Dec 21, 2026 at 09:41:59AM +0100, Christian Brauner wrote:
> On Tue, Nov 03, 2026 at 07:51:04PM -0500, Eric Chanudet wrote:
> > I think the RCU grace period can be skipped here?
>
> So this whole umount codepath now has a formal model attached to it.
> So I need to extend the model to include this and then prove it.
> I see whether this holds up. Thanks!

Ok, it doesn't. The model already proves that.

> > Path walkers will reach mounts using the mount hashtable under RCU. A
> > clone that hasn't been move_mount into a real namespace has not been
> > through make_visible(), so it wasn't added to the hashtable. There is no
> > path walker that can hold a ref to it. All refs beyond the alloc ref are
> > from holders like bprm->file, which will release via normal ref
> > counting.

But in general: The grace period isn't just for rcu lookup. That's (1)
in the commit message: mntput_no_expire() decrements the count without
mount_lock as long as it sees a non-NULL ->mnt_ns under rcu_read_lock().

The mounts of a detached mount tree have their anonymous mount namespace
in ->mnt_ns until umount_tree() sets it to NULL. So the "normal ref
counting" of those holders is exactly the lockless fastpath that needs
the grace period.

IOW:

fd_tree = open_tree(AT_FDCWD, "/mnt", OPEN_TREE_CLONE);
fd_file = openat(fd_tree, "file", O_RDONLY);

P1                              P2
close(fd_file)                  close(fd_tree)
-> mntput()
   -> mntput_no_expire()
      rcu_read_lock()
      READ_ONCE(mnt->mnt_ns)
      // still the anonymous mount namespace
      --> preemption
                                -> dissolve_on_fput()
                                   -> umount_tree()
                                      WRITE_ONCE(p->mnt_ns, NULL)
                                   // fd_tree's reference
                                   -> mntput()
                                -> namespace_unlock()
                                   -> mntput_unmounted()
                                      // count == 2: own + P1
                                      // never hashed: no grace period
                                      -> mntput()
                                         // slowpath: count == 1
      mnt_dec_count(mnt)
      // count == 0 and nobody frees the mount
      rcu_read_unlock()

And we leak the mount and the superblock with it. With the grace period
P2 waits until P1 is done and P2's mntput() is the final one.

That's hh_no_rcu_delay in the model. It has no rcu lookup at all and we
still leak the mount:

https://github.com/brauner/linux-formal/blob/main/kernel/mount/gp-on-demand-proposal/tla/traces/hh_no_rcu_delay.txt

In your crun case the exec'd binary keeps holding the mount so nothing
goes wrong. But mntput_unmounted() doesn't know whether a holder is in
the middle of dropping its last reference.

Note that the root of a mount namespace and every kern_mount() are never
hashed either. So this would also skip the grace period for held mounts
in put_mnt_ns() and kern_unmount() which would be another bug...

And rcu lookup doesn't only find mounts through the hashtable. It starts
at fs->pwd, fs->root or a dirfd and it gets from a child mount to its
parent via "..". None of that needs the mount to be hashed.

-- 
