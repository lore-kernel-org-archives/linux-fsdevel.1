Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267576;
	b=nBO5nMcfkAGIq7+d0yH1p+ikrwK3D0/HZ7wNjDguFuhBwFMgeAPD8ChpYE9e3q9FJH8s
	 gKHGnzcJkqp9EWDQxtAtceF9+hyN9Yc7Z85ps2Fk/macQzxDmr53jzL/sE7MC7MKsZ1JP
	 bcAJX1cWZoIxRrRWrbs7mWdoCm+luTVILj4SznLm44EySxKLV5l6JO7kln/juuKuHLajK
	 nolRPVYnopcRYGz5B3CXMRES9bLjrcE+yaPeGeK7pgN4rLPfkDMvddLR2k43VYUQGp/0D
	 5hJNcHttqWKByIMZb/2fiRmdTwhiz9f76VUxirhb0mzk+by1Ev4/bbh53VfSixGss2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267576;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cj4QDY2Jg2H1QmU/6dQToyKy3TeTDqB17kYkmf76TEk=;
	b=DlEznPJesBovI2ExWvhzoF2yS4GeKVeM27IMKe9p50h4rWQEsO0IHOoowIipX0AEqeea
	 5W1o/oRgIdazB8V69LPs40oVRBbYpqbO6/amm6ABix4G6bT3DF60IAeFzquO/LZUggpIt
	 hXua/3HvFbaNVNnw2HyxQikrV+Vqpi3Bd3joOgt1sRPI61oBa8BJAi8r5Ht1QOZJkYfG0
	 zDMqc4PkQn7cAZHOoA+ulJln1Sf0sWu174DeOnrxHXXTfEkio4vo+uvLLsb19VQJKpubE
	 FsYFfWNudFUsm+lRevpf40izzYniCh4rO5RmK3zjiDfpMloYXvTeM1puPk22WejE+1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wWup7qxz;
	arc=none smtp.remote-ip=91.218.175.167
Received: from mta0.migadu.com (out-167.mta0.migadu.com [91.218.175.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB502606A334
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 16:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB502606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wWup7qxz
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=m+tCJSGB353VtoqA+/FBS5XBsCX8J9FTCq3GsE3kvWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267573; v=1; x=1797872373;
 b=wWup7qxzhyLLq4WqyguzYXHg15fQnewK0/fewvBGLFiL0diWjbsJlO59NS4o/uJL2W8R+W5y
 dyHp5YsJBEPIXfW3WnKTt7vN6gF5GMC12EK47mQ7o2iO4T5duuS4lFsyb3T0qor3RXPxVZ0JtrJ
 LQCzLogOT/VnKpgmPSR62S/Q=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 3bd7935c75656fb6;
	Mon, 14 Dec 2026 16:59:33 +0000
X-Mizu-Trace-ID: 3bd7935c75656fb6
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: David Laight <david.laight.linux@gmail.com>
Cc: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer size
Date: Mon, 14 Dec 2026 08:58:50 -0800
Message-ID: <20261214165931.3288986-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209112535.1abd1229@pumpkin>
References: <20261208222408.67218-1-usama.arif@linux.dev> <20261208222408.67218-3-usama.arif@linux.dev> <20261209112535.1abd1229@pumpkin>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 9 Dec 2026 11:25:35 +0000, David Laight wrote:
> On Tue,  8 Dec 2026 14:23:33 -0800
> Usama Arif <usama.arif@linux.dev> wrote:
>
> > Let the opener set the size of the first buffer and have sysfs ask for
> > PAGE_SIZE, so that the default can shrink without every sysfs read on
> > 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> > seq_preallocate(), the buffer is still allocated by the first read or
> > seek, so sysfs files that are opened only for writing, or never read,
> > don't pay for it.
> >
> > [...]
>
> If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
> code can go away for readers.
> That would let a whole lot of 'slightly dubious' duplicated code
> be deleted.

seq_set_initial_size() doesn't allocate, on purpose.  kernfs calls
->open for every open, including O_WRONLY ones, so an "echo foo >" to
most sysfs attributes goes through sysfs_kf_seq_open().  If it
allocated, each of those opens would also allocate a PAGE_SIZE read
buffer it never uses (64K on 64K pages, zeroed with init_on_alloc).
Today those opens allocate no read buffer.  Checking FMODE_READ would
avoid that, but for readers it only moves the same single allocation
from the first read to open, which is what seq_preallocate() does.

seq_preallocate() is in next, from Christian's procfs work.  Moving
kernfs's ->prealloc reads over to seq_file would be a separate cleanup.
->prealloc was added so md's userspace metadata handler can write its
sysfs files without allocating.  Reads share that buffer only for
consistency, so the write side stays either way.

> Once the buffer is allocated (by open for pre-alloc, or the first read
> otherwise) it isn't freed until close - so it doesn't really make much
> difference to the amount of kernel memory a user process can keep allocated.

Right, the series doesn't try to change that bound.  What it changes
is the cost of each open and read: 64K allocated, and zeroed with
init_on_alloc, for files like /proc/<pid>/stat that return a few
hundred bytes. 

Thanks,
Usama
