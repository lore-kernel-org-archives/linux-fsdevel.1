Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646336;
	b=H1wE4dQiVPnHtNY13Qjmd7d4hOnsJIIsKdnDonzTaG8lttv1VtwoFDB010s+SloCQ3sx
	 xc6DFeERUMozz08AuUw2JeUJIS3bTTKdCVfimfzBI2Dh1kj5EGrkpOSlfEomBy/NHk5M7
	 Dsjbh5H/8r6khutuR7osJnq8uquwNNaApoAML1jgWfk7fq/hU8F20wskE4Z6kQrL6Roq3
	 pjtX4ut2SXg8frGa2ZKOLOGBEfYvsCjMcYTNeacCLmrS/L5+ChKp9Y14zj6ZsW0r8Fi2r
	 Qr+d7wV1zCMM8QJSCMkiD2xUMrcw9zA0ubOGmJ8q1igfbg2lVS7DXe4iDB25AgPOaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646336;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GyUvWIr6/MaM8Y0NSNI3SiafT+1Q+IqpD+ye0JRgfPo=;
	b=qcsu4CSZGdHswpJYePHIk+I+0EIVTC2gkq0XZZFH7ATvlpgQbUyR4M+MHm5ZsrPwC7P4
	 y+OF317iQ5nRsFdgol94sxc4uMurNRzj7GEixCfhh9tVilvdyh6rxFmDnwKj23Hk13iDn
	 XiU8lLo9MJENyiWPnjKmChmf32gkK7hHW2ettPWp2zpUx4pOGR7b3DMsIUqVaBVe7w7Qd
	 jyYyPrAJ61g05J6VsDkEd+fhhC4XUpVhh+HZLBROLDoVrKVuvUbGfCIq/yz0iVfOf7zKp
	 1ZnOqmu9azMs9sBceIzcUwDWWqNHRCACZX6ebV/KXJjH3vSwt91Px39ES1DVc+q57Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqZy9pg2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E298D606A31D;
	Mon,  7 Dec 2026 12:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqZy9pg2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242CA1F00936;
	Mon,  7 Dec 2026 12:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646335;
	bh=GyUvWIr6/MaM8Y0NSNI3SiafT+1Q+IqpD+ye0JRgfPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JqZy9pg2pC0JNCkK0J0otGu5NXoSSFFU/9Ny8/hB4QHF3prQrgyojuhypjZBZrRU3
	 7Yxnn0UBk6oc84ah54I1lVq1IrfTNlhuZmdDE7Yf76XfIFI4cLq3mpOFX/Z53lhDwM
	 6HOfgoDbf2XOcGrZysttG1famUw5pPV8Ik5Hq8ApPxpxFfeBPJNVs/B+rGYpM2HSrZ
	 yVLHdsbWQ9+J4twRIzHaDHvUL93zESNeQzArxSSvKEuxN78ptvxWyobsoi15qKiAls
	 IVCWnrjxaojDuy6v03qZSFyOXjXHIHIx4tBxSNEmqGa7R32RGuJBuVnPrAh9T/YIz6
	 oZCGjhQsuwPlg==
Date: Mon, 7 Dec 2026 13:25:30 +0100
From: Christian Brauner <brauner@kernel.org>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: linux-fsdevel@vger.kernel.org, adrianvovk@gmail.com, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Jeff Layton <jlayton@kernel.org>, Amir Goldstein <amir73il@gmail.com>, linux-doc@vger.kernel.org, 
	fuse-devel@lists.linux.dev
Subject: Re: [PATCH 0/3] fuse: allow to refuse mounts from user namespaces
Message-ID: <20261207-nahaufnahme-dezent-lehrstellen-4bd38b141ad7@brauner>
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
 <CAJfpegufBQJLKXgTMvU07jBxp8=KatmcYvF4uGWy-4kxTDOj6Q@mail.gmail.com>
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
In-Reply-To: <CAJfpegufBQJLKXgTMvU07jBxp8=KatmcYvF4uGWy-4kxTDOj6Q@mail.gmail.com>

On Mon, Dec 07, 2026 at 12:02:05PM +0100, Miklos Szeredi wrote:
> On Mon, 7 Dec 2026 at 11:17, Christian Brauner <brauner@kernel.org> wrote:
>
> > 1: Mounting fuse from a non-initial user namespace is refused. The
> >    admin can switch back to 0.
>
> Can't this be done today by "chmod o-rw /dev/fuse"?
>
> Then it's possible to selectively allow approved fuse fs marking them
> sgid-fuse.

If the goal is no unprivileged fuse at all then yes, I think this would
work. With /dev/fuse as 0660 root:fuse an unprivileged user can't mount
fuse in a user namespace anymore and fusermount3 fails as well because
it opens /dev/fuse with the caller's credentials. A setgid fuse server
still works.

/dev/fuse isn't a single node though. Container managers may well create
their own. systemd-nspawn -U mknods /dev/fuse in the container's /dev
and chowns it to the container's root user so the mode of the host's
node doesn't matter at all. You can still restrict that with the device
cgroup but then you're chasing every container manager that does this.

> > 2: Same as 1 but locked. Every write that would change the value fails
> >    until reboot.
>
> Not quite convinced this needs a separate kernel mechanism.

Fair but it doesn't protect against root since root can just mount fuse
itself. I explicitly modeled this after
kernel.unprivileged_bpf_disabled=1 so an admin can make the decision
stick and irreversible.

The thing is that I'm simply not clear how we can keep up with the flood
of FUSE based exploits against both the kernel and userspace. This isn't
at all theoretical. "hangfs" is basically an exploit primitive now
everywhere.
