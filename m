Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229837;
	b=imJtFmoZsOshmq/layGqqgq87w+O4K+JDIFeHetXEChJ3CM03WA9Dd6QbCFp7XoGeoqz
	 PdMCfISehyuY62TImmzpguCWcMTQE/8FN7c4mov24+fH2irlcTxW97Nn4EaqHX+uT0Jmh
	 1vx9LTn3crFOwr1XTbTYk5A8iWUtW3jxozHXFVB04OPmFaroyK5gu14pXnQOAHmpLg2Oh
	 WETFBYy+XCyhDZYbvklWt4dBsanUoagoh78XaXnQ5AEk4yBJYKoqe9jVZcatHsJr3esFR
	 FLtrPMt2uZDGmcunDxmTMc6qW+8L7+sEZQTXbIh4LePoJpf6rawAbesQHHhO6aVwwzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229837;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aB0oofxbLvkSWkvJnSxgrVPcgKOK9uIkIdMQjzyN8TA=;
	b=QgpSS7T3TnDOzlqSKOwCKd/uNAbOr63BSXLAFOb+EnWoIjOE+sb26y09dvC1bJKPuPh8
	 5HuaDXzmWy6tqhJ/baXoJ8lg4WZj+fcGkpeummxPSwKqch65pRcGPn7fRVfC+XKOdK4Bf
	 PDUxEvmJJgiTq/fetWC8Bt/KT7IhVjXV3Y2sLw8kZeRQgBA9HxsVQM3KCOVwGYkGXVM10
	 2kYUAxhJlYg5812lEtTqptE3CmSdZuJm7oyRUDfEZ/xDoVchnep9MaeuLwrdu3PafOLs4
	 UnxfF4v2j6UFrh3iWlw1y/JKTZQ3TLb5KUDOLblll2eEybY8lq3aUty8ZEN2E4akhLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Id0ZSJIN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6478606A31D;
	Mon, 14 Dec 2026 06:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Id0ZSJIN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CCD01F00936;
	Mon, 14 Dec 2026 06:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797229835;
	bh=aB0oofxbLvkSWkvJnSxgrVPcgKOK9uIkIdMQjzyN8TA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Id0ZSJINqk7Wbtf3dB7TxsEd9+ea8YW7TkjBpdyLcfC0uKjYEGgZ2bhSWSw5Cp5w8
	 HenTV5phLZ/Nlp+9Z9Gnkfai3whQHXueQ2kDlqcrNoLgfPOYBrs4+9AdruqxwLncoX
	 y0renfzaXAhhMANTKgul3F2y3mq4C2FpCpULwtLc=
Date: Sun, 13 Dec 2026 22:30:35 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com>
Cc: jack@suse.cz, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 syzkaller-bugs@googlegroups.com, willy@infradead.org
Subject: Re: [syzbot] [fs?] [mm?] KCSAN: data-race in xas_create /
 xas_find_marked (8)
Message-Id: <20261213223035.f351ec0c3b42dbf9c655cc0d@linux-foundation.org>
In-Reply-To: <6b1f898f.77af066b.f53e0.01e7.GAE@google.com>
References: <6b1f898f.77af066b.f53e0.01e7.GAE@google.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 22:15:43 -0800 syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com> wrote:

> syzbot found the following issue on:
> 
> HEAD commit:    c7e6e95444f8 Merge tag 'ksmbd-for-7.4-rc7' of git://git.ke..
> git tree:       upstream
> console output: https://syzkaller.appspot.com/x/log.txt?x=12119d6d580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
> dashboard link: https://syzkaller.appspot.com/bug?extid=3a6ef48975242c6cabb2
> compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> 
> Unfortunately, I don't have any reproducer for this issue yet.
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/9d876320e666/disk-c7e6e954.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/7205595b4e60/vmlinux-c7e6e954.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/a6b3a010537e/bzImage-c7e6e954.xz
> 
> ...
>
> BUG: KCSAN: data-race in xas_create / xas_find_marked

Thanks.  This should be fixed by mm-stable's 1d67c218bb60 ("xarray:
initialise the offset of a new root node").
