Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741698;
	b=zbpDw9T7wDnRnWgBYHNw+A9//zccHrIyZY8inmSxsxfObwr5KSyRNkBvja7ABmR/pebq
	 bz3XNX7V8HhTTm0NgClBAq1bB/BVR+1jiRZZ9YwTcwMq6v4y7ZdZhvplamq4Gf4G4FZEO
	 ME14RL1uXFA6uQA7QMDWNf+73FinHwKmcAQIrcFh+pVsuntdVunz5OW15qyblr8IjhFiz
	 7OKfbKjwVnyF5+u1/fdxk6neo7kkf2f7lofgAtKTjpkiZz6Ls9P5nz8Z6fZZWtOBD9jr5
	 Rl9cqw3B3jpvjeH2Tu6r+iAhv9hdP2ZWspai/P/2QV1YLfunXpxMfSAq0rCnctJvBzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=1tUaVKIXfVQ8zZlcGEo2AvlR4vaD9D1qR8HPS0qw0jw=;
	b=cD8vggrGya3IA3tUuG6ImyTlNKLGigDy3uZRliFEWr8rhEz88bl0X3vGMgt7GCxxuHjW
	 ZSkrJvsr6ieNk9tAEkeQrgIvmlWqx4xgBXgaLcAwkq0x+WdXgtmqLZxID6dtItPobSnfa
	 NWi3Nue8EgBZ67d56NGqsCVAWBwwZRPRT2hn6SINQ/6J46ta6L7HtFmUleTAA5xAQ/eUW
	 netrRqECJvnKkz5dQrpmfaaI5lir3w8sDxKwmZXwnEnv1uOOOxPkIfwi+BRbE+wV1k5va
	 zyQRgol0rLYch3zFCuz1//+DOMRU/IyThpApA+KvlvmlRU8aN+qjGtyGEJuG1HqD2AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TSEor7sa;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639A5606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 18:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TSEor7sa
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680956596cbso5455157d50.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 10:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798741697; x=1799346497; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tUaVKIXfVQ8zZlcGEo2AvlR4vaD9D1qR8HPS0qw0jw=;
        b=TSEor7sayw1sASIiE05EDT6RRbfESJks9xiT7Txm6zUEBtguR/uGQ719wRn7oaBeen
         fyorNtplPlxhXU7g8583XKp59gnORsLgU/NiQgJh4cFP+idpcyJCdHz8pLNgsf6dl0bu
         JJ3OtgGAXy9KTrsOchMFYchmW/gh+0HlXftICwQieUI8fGC8i+3ZN9IHQ7enTvqhB3xw
         GUDGzOQQVgTWjN+ypP2qhRZTGfYGCAoCyF6IiphX9OrFrwtZx0X6J89SGTzsdbzY8gpt
         dLgDrFaBFTXNPUONcXIlBJIELiaBHtOWs94Spg2NRTDgrAYTurGaFHI3skdxpIUUp8Bw
         c7gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798741697; x=1799346497;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1tUaVKIXfVQ8zZlcGEo2AvlR4vaD9D1qR8HPS0qw0jw=;
        b=imZivZ+wN+JIt2aPVnI0XumKwq8xPWcazwOWHSCrEDwpFJo+kYs7RO/1t9ovoQRUWe
         AaOaIafDdjn4B4HxG+nZyclKr8ngJlIrjv74B+5LQk3flYfPuNsXVBBCpQprOuVMyZhK
         pqe0O5TqU30C3iykP695akRksQ+wFBQNk7tTdKXmhsPe9TQ8c5UjTueVAAVYGFgAifi+
         sVvOsV5AmyQQkN+fMp9lYM5c8mR95nNOb7mERaz8IPleLPc6kZS8RiWMNx2khbj3WaMB
         3a1yHJT6TjWJuSxVynn3XYt88yYqRQQyarMfCEbTTITxG0zah0bJi7qxs/yoayV3ZgiT
         B1EQ==
X-Forwarded-Encrypted: i=1; AL+hErEupSHn11szzQGym2cOpsIUs0NCGRTAlfJZj/KvCB0LujL7fjI7L01ujtODBNIg6Eokys2CXsDp8a1XTIzR@vger.kernel.org
X-Gm-Message-State: AB4q+uFM2Z9l8MvwgtXO8S6Zm33Uymjne25G1PNB0BFXjLAIpCt4cFs+
	wYtdRC/rcmMe42sa4ddFs3/T8XJlbjotJsQrSDiGSkOolfHwCASCVjoqLgVDq2He5fs=
X-Gm-Gg: AZFdTZey2JTnb4/cVfI1HjvlXBoDOCkQgnfiTG0QXFcboJAl/fU6Qs4xUXHbFLYogIc
	OnHkIinMn7EtTqDqldyEwYoTvFZ6Bx40un+EoG4qZWU6S2H4PkIthRzsyz3aO19UQaSIT9LmKBE
	d5/WF2HsROf2vEBjRxkvmhPH26xcIMJSnMWYAtK2KtX3XvM4RknUPGlJDldPAH+U+ZCO8itBBDd
	INyy99MkLXv79OESSxbFjFho56TFBneL0WV/9TsULniexmYNtV7p64+YL+FTtF2wGNEDQY8wk0T
	31RJ5P8/mae1OY+SRx9QCjTSWAMgcHBa0rX0coBnk158M1NBczoNV7eIr43TIgPvCZMaHJf0SHe
	h/os09KSCikF1KftY5UZXLIcmBE6wzgI8tReqR0zFOq05ag2EpKSobQVH4mCRzBeoYlrTTTEIRX
	MSVKdPPCqi5DFhOWpmY3uzu0ouvldc5rYoqv9K5wbv5AldDcUp8BQPovML5YGUb6l+iuDvo0ISb
	sorC5zAPwZWDw0zyOgFQ/yZ3OA54z+nnAHDz/d4ppe4VjmGsHITPtcIIxdgEozEZsvH94GXEbR0
	L1+wqCdSZEyJbGExBWsMY/BEvwwjG3huy9/5vTWe/ER1eTRe23JOnD3SOjPPuOyKparmL44VSMA
	buLptOWn5/U7h/iKOaDxpQIjGL3MipprBMubIuqQlNWHXqs0l4VTKamEPcTupNxlfFbfGk8zc3Q
	h9lfmXRnaSXqhXH7WURCt+BJ03GQRh1TOKc5wwKw==
X-Received: by 2002:a05:690e:1248:b0:681:fae8:c927 with SMTP id 956f58d0204a3-6820eb91c02mr10402154d50.87.1798741697190;
        Thu, 31 Dec 2026 10:28:17 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:79ea:bdc:4c83:d1c3? ([2600:1700:6476:1430:79ea:bdc:4c83:d1c3])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e9f0865fsm15338009d50.11.2026.12.31.10.28.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:28:16 -0800 (PST)
Message-ID: <de0cfc00da2a9e6f3d51baf533679a1fa9b90d82.camel@dubeyko.com>
Subject: Re: [PATCH] hfs: mount read-only when the next CNID is below the
 first user CNID
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Jay Wang <wanjay@amazon.com>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 10:28:15 -0800
In-Reply-To: <20261230225600.27990-1-wanjay@amazon.com>
References: <20261230225600.27990-1-wanjay@amazon.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-30 at 22:56 +0000, Jay Wang wrote:
> hfs_mdb_get() copies drNxtCNID from the MDB into sbi->next_id, and
> is_hfs_cnid_counts_valid() only checks it against the upper limit.
> A volume whose drNxtCNID is below HFS_FIRSTUSER_CNID (16) is
> therefore
> accepted read-write.

First of all, semantically, the is_hfs_cnid_counts_valid() is
completely wrong place for likewise check.

>=20
> hfs_new_inode() then gives the next created file or directory
> i_ino =3D next_id - 1, which is a CNID in the range reserved for the
> root
> directory, the extents and catalog B-trees and the other special
> files. When that inode is written back, hfs_write_inode() takes the
> reserved-CNID path and hits BUG() in the default case of its switch:

It is not clear from the explanation what is the root case of the
issue? How this issues has happened? I cannot review the fix without
clear understanding of the reason and mechanism of the issue.=20

>=20
> =C2=A0 kernel BUG at fs/hfs/inode.c:638!
> =C2=A0 RIP: 0010:hfs_write_inode+0x92b/0x960
> =C2=A0 Call Trace:
> =C2=A0=C2=A0 __writeback_single_inode
> =C2=A0=C2=A0 writeback_sb_inodes
> =C2=A0=C2=A0 wb_writeback
> =C2=A0=C2=A0 wb_workfn
>=20
> Mounting a volume with such an MDB needs privileges, but the result
> is
> a kernel crash that fsck.hfs would have flagged, not an error for the
> caller.
>=20
> The 16 is not a heuristic. Every CNID below it belongs to a special
> file, and a valid volume never has a next CNID that low. Reject the
> value the same way as the other out-of-range counters: warn, mount
> read-only and mark the volume corrupted. A read-only volume cannot
> create files, and hfs_remove() already refuses to remove files on a
> volume that fails this check.
>=20
> Reported-by: syzbot+f03f7fb4b26088ca7b7c@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Df03f7fb4b26088ca7b7c
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jay Wang <wanjay@amazon.com>
> ---
> =C2=A0fs/hfs/mdb.c | 4 ++++
> =C2=A01 file changed, 4 insertions(+)
>=20
> diff --git a/fs/hfs/mdb.c b/fs/hfs/mdb.c
> index d438b9db7eed..e4b24c28055f 100644
> --- a/fs/hfs/mdb.c
> +++ b/fs/hfs/mdb.c
> @@ -73,6 +73,10 @@ bool is_hfs_cnid_counts_valid(struct super_block
> *sb)
> =C2=A0		pr_warn("next CNID exceeds limit\n");
> =C2=A0		corrupted =3D true;
> =C2=A0	}
> +	if (unlikely(atomic64_read(&sbi->next_id) <
> HFS_FIRSTUSER_CNID)) {
> +		pr_warn("next CNID is below the first user CNID\n");
> +		corrupted =3D true;
> +	}
> =C2=A0	if (unlikely(atomic64_read(&sbi->file_count) > U32_MAX)) {
> =C2=A0		pr_warn("file count exceeds limit\n");
> =C2=A0		corrupted =3D true;
>=20
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

Please, be aware of this ongoing fix [1]. Are you trying to fix the
same issue? I cannot make conclusion from the commit message that it is
the same or different issue.

Thanks,
Slava.

[1]
https://lore.kernel.org/linux-fsdevel/20261224184921.772709-1-hengyul@cs.un=
c.edu/
