Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842860;
	b=uw6myPkV84gFCYReHj+BhnX9KCk7waNsFMqYj3+ItuNuMGK1DuJabrKCmBeApg94LPnw
	 IXsSQODyP6rydxxGBol65UdKO9+rmCfJTu6znY/PxmVwGoc7SfD5ikPpJ9MzDVjsMplNP
	 WB3aIzXitDvl/imPVzzFfQNHPcqRg8NBdyp/rc8/iy3Yyl3Yg74LHJ7VvrCHpx4N4wbhe
	 P4w9wk4cJC3cWyNgGAtW+KPi0F9JlxQpjqaVmsjr4fSKMz9D4uP5u7ersS4DOYGXZX1Ws
	 Inss9VmdjpzHDx6eqgD/forkvnkh3tkHU2VYxAqPGgdp4EJye2bljht8Q0cPO7Hg50g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842860;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/toKbiKrbJhHOBVAYsmlVoCFylwgtdpAlUn6tbjSZtw=;
	b=qCA/2UaThy7VQjfoQ7AY2drqDr8qM4dx1OKqT8KZTGl2iAXwUb5qTXMzYYCinPWx2qPp
	 YSExXnUw4QU93kwOLV0x285fSDB2YcejBFhM3Ixn6bnSRttq3pCpGDPYOyJbMhp9kxbB2
	 DWqdJk4C9yjmiMhIwlmhAWcadgie5KENNVOVqxmESSu1+kXgJu1PY4n/SewZ+yApcHjj6
	 FF/grRLiaJSlWloDDMqbzWSzmnndpq+snDjxaZdgO9615pzp/6OyGZQbFuCQ6koigRUdw
	 HE5NR5WTBK9qsXKOtgC8GRDfrvqwDMgMkVbOlbjlCUKZmDr8zN9hdmXQoNzK9EBeDeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5AVsuCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BB5A9606A325;
	Wed,  9 Dec 2026 19:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5AVsuCU
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 197311F00936;
	Wed,  9 Dec 2026 19:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842860;
	bh=/toKbiKrbJhHOBVAYsmlVoCFylwgtdpAlUn6tbjSZtw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C5AVsuCUQqQwQSQusHCFCkk7CFL9/M2F8p1Qtgy45ZuXiEer7jY5TlWh55bL7GVuO
	 Xi7qqv2oNppGOJStTHkUgPhAaVfLxbtLE4w1d1Z1iz6qFAuzepFDk9uxwIUJlkC21+
	 LtaftHYl5Wr65cG3X5yDRTDQEmPv2guY24KTjcp7fp0HZSCNaIcHibMMttEchIEhKJ
	 uy2KblpWHKtDMH8rdA0A+HxDlX3RUwItHtUdN9DUUdFD6AfLawD6wRc3jf2gpj4c6g
	 9+9gnDagcmIWVjOPAXM9yrqGrYBsuaUKAip0WHQVyUOz4rujmGCNpD2DmXVxAXIwvq
	 w31XqE944Rp0g==
Date: Wed, 9 Dec 2026 21:00:56 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Christian Brauner <brauner@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Andrew Halaney <andrew@amutable.com>,
	Jeremy Bingham <jbingham@gmail.com>,
	Tahera Fahimi <taherafahimi@linux.microsoft.com>,
	Serge Hallyn <sergeh@kernel.org>, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v3 00/90] cells: a container as one kernel object
Message-ID: <axmlaLoAthLdmoP9@kernel.org>
References: <20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com>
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
In-Reply-To: <20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com>

On Thu, Nov 05, 2026 at 02:56:51PM +0000, Josef Bacik wrote:
> v1: https://lore.kernel.org/all/20261019-cells-rfc-6f4c85415f29@toxicpanda.com/
> v2: https://lore.kernel.org/all/20261026-cells-rfc-v2-b41d7e0c95a3@toxicpanda.com/
> 
> v2->v3:
> - It's the patches this time and not a link to a branch, 90 of them on
>   top of v2 of the cred series [2]. Sorry. I tried to post it in pieces,
>   and every cut either left a first series that wasn't a boundary yet or
>   needed the core rewritten. So it's one series, grouped so that you can
>   find your part, see below.
> - What a cell may do to its network is a slot, "net-rights", and not
>   CAP_NET_ADMIN. This is the big one, see below. A network namespace
>   that the cell owns, which v2 had as an option, is gone.
> - No capabilities unless the builder names them in the new "caps" slot,
>   which is the bounding set as well. uid 0 of a cell comes with nothing.
> - File capabilities are ignored in a cell, and a cell can drop from its
>   bounding set without CAP_SETPCAP.
> - A spawn can name the cgroup it starts in, at or below the budget, so
>   spawning into a cell that runs systemd works. (James, Christian)
> - A cell can make cgroups below its budget. It can't touch the limits of
>   the budget itself.
> - The host runs no usermode helper for a task of a cell, so no modprobe
>   and no request-key, and a core dump doesn't go to a pipe or a socket.
> - cell_info() tells the builder which block of ids the cell got, for
>   netfilter and routing rules that go by uid.
> - A uid= or gid= mount option can't name an id of a cell.
> - The owner and the group of a tun device only count in the cell that
>   set them. A cell of one id could attach to the tap devices of its
>   maker.
> - New document with examples, patch 2.
> - Rewrote the commit messages, and reordered the series by topic.
> - Rebased onto v7.4-rc1.
> 
> v1->v2:
> - Spawning is an empty pidfd, pidfd_open(cellfd, PIDFD_EMPTY) and
>   pidfd_configure(). CLONE_EMBRYO and task_configure() are gone and
>   clone3() is untouched. (Christian)
> - cell_kill() is a system call of its own.
> - A pod is one cell and not several that share a network namespace.
>   (Andrew, James)
> - The network is set up from the outside and handed to the cell, like
>   the mount tree.
> - No "net" slot means no network, no sockets but AF_UNIX.
> - A cell changes nothing in cgroupfs outside of its budget and nothing
>   in resctrl, which took a hook in kernfs.
> - CLONE_NEW* being EPERM in a cell is written down as a position and not
>   as something that is missing. (Andrew)
> - Fixed SO_PEERPIDFD and friends racing with connect(), and files owned
>   by an id of a cell being left behind outside of the budget.

PIDFD_EMPTY is a force majeure choice over clone3() as Cells is a
namespace group with parametrized constraints. For runfd() using
clone3() is the only possible given that it is a launchpad for
task_struct. Just addressing this on surface disperancy. Both are right
on what they do.

I've done a lot of exercises associated with Cells:

1. Read the LWN article.
2. Read the source code.
3. Wrote UCell uAPI emulator (runfd() + BPF LSM).
4. Described how bad idea Cells is.
5. Described how good idea actually can be.
6. Played with the idea of Cells-over-runfd().

To summarize, I've done my homework, but the reality feels still
distorted.

The lack of real examples are causing this. I have no touch how this
would work doing its thing. It has a complex topology, which is fine,
*if* it works.

What I would like to see is a more like cloud infrastructure type
of example. E.g., trying to map Cells to K3s would be something
worth of considering. Making it work and fixing up Cells while
doing it and then demonstrate the integration.

The goal ought not to be or look perfect. On the contrary, exposing
the bad parts makes up a great discussion topic, and we can then
over here squash those one-by-one.

Br, Jarkko
