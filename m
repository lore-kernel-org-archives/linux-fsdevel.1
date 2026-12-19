Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797723431;
	b=VfFU9XoVjWt0BlygBbb8Tn/BGKfygdAWwWPffmhDrj3YY8mWt3vx+CJNV7uFR1S2Zazy
	 cWRfaw0rVaqAE5LrxdnFVyDX8Pu5YPW853Dv3uWPo1KrxIbmlv0zjwNJ/auPDjSTMRSug
	 lZxibai8O6lietbZXv88VxXg/BC0whqFtgT3uAtAb/FSfnDsm0TxHjJN2ufMMrjYDt2YI
	 OV5YV2l0TtKJJ8RShng7USS/3xR854TxIEf3rZafLhi4LsCo7s+odSAmAkdN20yHhNDSy
	 L1t1iC0HKGCmVOTLS2zb0VEhpBzKKvCqybB0zNnITP4vkYCssWj/4jR/xJa5exaumbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
	b=AyRz1av8e3HwE7wKQ3LVmWv0FQo/0QjVmpDq1ciNnG16Eiq23DG0vk+0uH3eVKGbjcxT
	 4u1ALrkzv0A/dFcNQeAdNPymkTScfCPehI5iJeoAycb9fovKRKMwUUW3JoYMfzMmlKemX
	 B6dqT8Ph72rQccO425oDD+kSCy46P/UNig4Ewu9fnmj6zq89o+Cwfx9eZ7BqM6XJ/ARzC
	 sQmYF/g3fGSXfSUyADh/O7+w3Rjk0O7ZLcSncboNnFSixqeoQejN9Tb1oMWfYPSITSMGL
	 1eJ88JqaUgcZI7I7jrUgQiF6cYru5CTjBkxmVGI1Uxbrc6FGNZWB+f/WwUnP45buUgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lbjZe3X8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A19A606A333
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 23:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A19A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lbjZe3X8
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso569448a12.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 15:37:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797723430; cv=none;
        d=google.com; s=arc-20260327;
        b=cEkTqgzZvxj63b24mZ6teK6CNiQ2P6JE/Fgdf5zkGh00Ahqe+dSM0Cy06cU+c1cTUp
         I4f/TJ9OcwButL119QSSHWaGAwBGnCaqKFaRmX1xw0tPIcGLTCcb/fNMHK/JqgNO4z9P
         pgAA3ctU7MVPxF0UZnDCH1Nr9AWfcbFssWUlbqSJT0cCDYWqB5Ze8UhzOTGz/ZOXXS+7
         KupYQNXUqQ4DQR07gbpB9B+8UU5Q9gl7r9WBNvr0IgnOXnE/M5Gd5b3Y5H4haXIpgnZQ
         EDn0vcjft2BX+Ssn3R1k+gomG4LeCV+OSvznni2f634mmrOrWLNbu5pL9DrO8xKW+eex
         dRAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
        fh=O1wf2Ti1KphrQPY1r9pueR5C6IdRzTtXbp+RHxHWW/0=;
        b=SxneKL0/Cnmb8hhEKErFxPIPdphs230NPZiWAwsAYMuDdtUjGKhltsaCy5cpchsm58
         vU0U8knnmXQx4ItxxNJGyHeaIR6HnwQ83ItTgQrdGgdSRsNtZzupEffbPqaLPGI/XNTt
         3UwEX/opj4tcNxjOhX5d0YyvtNs2SpEZ0W4hjY1pUFUmIu0Q44hN0DMQluVZNg8pYDBb
         gZbs3/JLm+N15hyy3/gDwnk5c90P16/QPCi/7tw/v9wSmWrjMGq+k8EjUDH1c2WXW0mE
         DP4HltmGT0ZkI4vH5KgVTdjT4xMc1AWhUzEQxzAskWlI0NtC5zJVuH7FRVz0zCb/mwOP
         h6HA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797723430; x=1798328230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
        b=lbjZe3X8AaQJ16lyCzzeQjMdIVOqO1h4e7F4lnPtrFVe8aL3kcWCWWxMEYFjrKx8py
         Spht+1yzMBSDjyhLZsyeENF03XZ82si9h+hdm17eImpugsU55GJ9XhGK2Y/0/OM2YGZX
         tgu4HmFDeuTD99xd8vBomScQmBMkAe3TscUEUmxG8zfbgWfAODqnjLsfqTQZOVsaLwbZ
         z569udeEOpd/GnZYyI4ufsyb9bKbKq53reWFiGND30+9EEg8hEBmOhPMXVWJz0gSo0oj
         Z7CRzOXTvlen9sy0I/eaoRoI5Skp9RhKXCm2dXLELfqIW7rVliI/dHwLcTNljpfrW3wq
         B6Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797723430; x=1798328230;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
        b=ivCwpkeOSptGnKeNxinMsfDQ0Xq6DSKh1xMO6dvXdVTlLO/kb0exm9CnSrqkRy35ph
         gzPImIPF1gVJksspz5nS1bH7/wyvNFD+PcKEMCL9GY2bNmeSzqUOcfOry3PNI1jHqkc5
         VPML4SfypEsbogUFUVQCzRfRr6NZO39NzzAyolVzI02zx3P+eD3Ivy4ZMnOBXF4KIFmZ
         AhuYPMR6VNNKNJcuQ92KS+EA0O/ZBGXKuPE7AXImAITQJpBjUUaLFOWWS7CL71Mbc3lM
         IFwURwPEkJEffz7b6npiUJVrWrN816X5+KZ/rNTpszO9oa9BwPVD9QVpf01x0glVbXka
         gyOA==
X-Forwarded-Encrypted: i=1; AL+hErF9OMTW5qRn31DutLRIG1YBfzeNsE3yWARRmSs5Uh26/Zn3l1UdAJtvIg9HbVvPXUAniFx5yB/Vy2hb1O+S@vger.kernel.org
X-Gm-Message-State: AB4q+uE2gP+6bjvKfV7kO9t8lfV5dUw4wwlaRJnkADVtkolJujy9FZAF
	aHT7yubji6tGe9VwTa5jZHwRF5ncRmNSCj7p9RUnkVVJyajE4OkyJT0pVGBVscIc3F23HIg6dD7
	mMfpuPuBTaIemjak+FsS2UuMcg0wAqMw=
X-Gm-Gg: AZFdTZcbLK47nJX4iXKPkp5l8Tx/07DZpZlICzg4dyoLwXOiLLvH0yVDeNI1Yte9iek
	ScWr1sJznXT8kerhUBqFOJA7p7/Zx/ILL6TVDjMFxeQTRzChbrvCljOrLY8lu6B4boUAafkd1gZ
	PZYupUtfbqtQY940OVDcuzqR1HGlJC2YXt/FJdrLXrTPBIh5DsX3YhB1r6QcglMr+j/ywYosfVd
	BayQpgofuTl0+ZCFSW7Z5cZQkgftFOqW6S2WUxLc+7tqYP+pvJNVysTSVI8reR7tZ+pVL27Umqo
	xkSlJ2dw/VhN/vAmv0DzL8t8hYQruAz5RJoQf2viWe2GnLXkpwNJYGBQhhv6s0qDm5P/kWbV/P7
	5UU5Y8EOFKHo8DQOlWRnzLu5PKUOAOiGiBbg6wuIbEozPJwS0PzBGPrsK6A9+Ym6K+N8wBxjQG4
	/mdAKbLK/3THtMA2Q=
X-Received: by 2002:a05:6402:2744:b0:6b4:2960:d38e with SMTP id
 4fb4d7f45d1cf-6ce64987872mr1195625a12.26.1797723429568; Sat, 19 Dec 2026
 15:37:09 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org> <1797586802.7e8df8ff7dcb51c0@bacik.io>
 <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com> <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
In-Reply-To: <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 20 Dec 2026 00:36:58 +0100
X-Gm-Features: Aa3M54rgIsyGtRNIYFzynHVmlcWiwAuaYQFrViMu7BicuhXE8uUe3D-UwCm58xM
Message-ID: <CAOQ4uxg4_b8kNMacEsm4d=KOvViXbw=9JXraOCoQDYtA_psZRw@mail.gmail.com>
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
To: Christian Brauner <brauner@kernel.org>, Josef Bacik <josef@bacik.io>
Cc: Christoph Hellwig <hch@infradead.org>, Miklos Szeredi <miklos@szeredi.hu>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 11:52=E2=80=AFPM Christian Brauner <brauner@kernel.=
org> wrote:
>
> On Fri, Dec 18, 2026 at 09:01:45PM +0100, Amir Goldstein wrote:
> > On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Josef Bacik <josef@bacik.io> wr=
ote:
> > >
> > > On Fri, Dec 18, 2026 at 12:07:51AM -0800, Christoph Hellwig wrote:
> > > > Leaving the knowlede of file system implementation details that can
> > > > change to the users is a horrible interface.  At very least there
> > > > should be a file_system_type flag that the auto behavior could be k=
eyed
> > > > off on.
> > >
> >
> > A file_system_type flag would be wrong for example f2fs with checkpoint=
=3Ddisable,
> > whose ->sync_fs() persists nothing, so it needs to be an SB_I_ flag.
> >
> > > Yeah, we had this conversation a while ago, and sort of ended up with=
 a
> > > "play stupid games, win stupid prizes" thing, since encoding "this
> > > syncfs does this specific thing" felt kinda silly. But I'm happy to w=
ire
> > > that up and we can argue about that first, then come back to this.
> >
> > Josef,
> >
> > Your analysis of why ext4 nojournal is eligible vs. why ubifs
> > is not eligible gives the direction for the name of this sb trait.
> > Something like SB_I_SYNCFS_METADATA.
> >
> > Anyway, if we go that route, which sounds wise, you can
> > have one patch to add the opt-in flag and fs and let this
> > patch use it for auto instead of the RENAME_WHITEOUT
>
> I don't like that part of the series as I mentioned on an earlier
> version.

Good, everyone is in agreement :)

Josef,

Unless I am missing something, if fs declares
SB_I_SYNCFS[_WRITES_ALL]_METADATA, then not only can fsync=3Dauto
safely select relaxed vs. on, but also for those fs, we do not need to trac=
k
inodes for metadata updates at all. right?

If that is the case, then for !SB_I_SYNCFS_WRITES_ALL_METADATA
we have two options - either we do not allow opt-in to fsync=3Drelaxed
or we split marking ovl_track_inode_{data,meta}().
I am leaning toward the former, which removes most of the
ovl_track_inode() calls and leave only the ones that we can reliably
warn about, on umount time if we missed them.
The touch_atime() call site can be conditional to SB_LAZYTIME.

WDYT?

Thanks,
Amir.
