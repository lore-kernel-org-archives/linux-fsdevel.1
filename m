Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252390;
	b=gygIz6tcZ1oDmbpOJz56Z48FCxuj9CZ30lSoB51x0+4C4M350BsefQlIwIWE+U7NbVaw
	 P03KUA0TKkaQog8jhnUG/PAFc0/TdOcYrV8K+Mtneqy4HgRgt12hguHFs8g6VFbJbRxlH
	 btMe8qd7Zj+4mzXl0TTRyHMx1PnqEpiX0vH52MjRoQPpKXfKM9irDrrpgTq1mm2ENKb0Z
	 ma7nZN1B4cqix7oaaXls505Ax3se5D4z0RpKZGCq/n7pJJiPbF3JPuOJigeElC7AGXGq9
	 mef9Vu9+ayLil1IZn9AzTkh3W9yFXrXOalvH0Vq4ibZyCVQ+4V7iJxbJ6As04HwevzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252390;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0fwLITvMRzRQhZoIUceiliqlbt4fJ8FQIJ8u0bvLYgY=;
	b=VPLCVauIC42CPmosQrgKC30TzXQD2TqLRXcHQh0GkK3sMeF62Ft4OnaARkBzFPFuF7oa
	 JRjm4LWPF/THNDskUx5lpefnYxOTZS3fpYb47h4iRyM7Vhpvk6xiOhVAlRq/Osh312yY+
	 99nQsl+JuOjMrBkHCdX4pcYyt8F3CnvpYf8iXhJs5ev0jse9LvwUYvC9Yr1WR+U9XgwKh
	 8dR7TeBDxzmzrcI4yo4VuARuLSAv8wBOc/KusTw4g94zYxhwuh7NFwtx1Pk4dCKDUB0Qi
	 RJUK139JMb+ZWGHZuBQb7HRxxCV9lh7Cyk/N0yF1vf0bCsIk8Ksg0uU7uZN4dwuIjRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDivPYJF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8F5606A31D;
	Mon, 14 Dec 2026 12:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDivPYJF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B16B1F00936;
	Mon, 14 Dec 2026 12:46:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797252390;
	bh=0fwLITvMRzRQhZoIUceiliqlbt4fJ8FQIJ8u0bvLYgY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oDivPYJFFLCXw/uw73UP14h0rlzfRbWVtNBXSnswuwJkStnsnV3wTpRMGepEHPcp4
	 HRGoAT7ShgYQfFh1/MVYCZXcq5PMdmUEwKsEZSFjUs49aK1Arc3Bbb1n/SZ8xbNQ/i
	 3i2X0bgtPZB24ZR844sl3cjZgyqW0cK2YgVHyqK3lL76eQqwhtGKirgXkl9iMi748l
	 sfNzc1kVDtGwHGDCsQ+Wz7Wl0bIFsIzJLGaAvNpA0SWjzkgGdC4ZaPhPnTQEpS+cCp
	 89TrwKKjPJbmr6rW1WCMVzltXGjkqXMcOGXDpHtmWEhbqt6tGDeMyC1IFv09uhPX/I
	 ArRO44o62omFw==
Date: Mon, 14 Dec 2026 13:46:26 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+76819c64ceed92d01ea7@syzkaller.appspotmail.com, syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] pipe: annotate lockless accesses to pipe->readers and
 pipe->writers
Message-ID: <20261214-zugreifen-truthahn-zeitmanagement-02ab306adf6e@brauner>
References: <20261202175830.4135657-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261202175830.4135657-1-zhangjiayi1014@gmail.com>

On Wed, Dec 02, 2026 at 05:58:30PM +0000, Jiayi Zhang wrote:
> pipe->head and pipe->tail follow the same pattern: more than 15 plain
> stores in fs/pipe.c, fs/splice.c and fs/fuse/dev.c against
> READ_ONCE(pipe->head_tail). This patch does not change them; I can
> annotate them in a separate patch if that is wanted. pipe->w_counter,
> read in the same pipe_poll() condition, is also left as it is.

I have a bigger rework of the pipe locking coming that should also take
care of all of this. Thanks for the analysis though!

-- 
